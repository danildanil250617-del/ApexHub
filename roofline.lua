local RS, UIS, PPS, VU, TS, HS, Plrs, Lgt = game:GetService("RunService"), game:GetService("UserInputService"), game:GetService("ProximityPromptService"), game:GetService("VirtualUser"), game:GetService("TweenService"), game:GetService("HttpService"), game:GetService("Players"), game:GetService("Lighting")
local lp, cam, mouse, cg = Plrs.LocalPlayer, workspace.CurrentCamera, Plrs.LocalPlayer:GetMouse(), game:GetService("CoreGui")
if cg:FindFirstChild("ApexHub") then cg.ApexHub:Destroy() end

local dbFile = "ApexHub_Profiles_v5.json"
local db = {auto="Default", winW=660, winH=500, locs={}, list={Default={st={infJ=false,ctp=false,inst=false,reach=false,esp=false,fb=false,god=true,afk=true,fSpd=60,wSpd=0,jPwr=50,thIdx=1}, binds={nc="N",fl="F",ij="None",ctp="None",inst="None",esp="None",save="None",load="None",min="G"}}}}
if isfile and readfile and isfile(dbFile) then pcall(function() local d = HS:JSONDecode(readfile(dbFile)); if d and d.list then db = d end end) end
db.winW = math.clamp(db.winW or 660, 480, 1100); db.winH = math.clamp(db.winH or 500, 360, 850); db.locs = db.locs or {}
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
    {name="Obsidian Blue", bg=Color3.fromRGB(13,14,19), side=Color3.fromRGB(18,20,27), card=Color3.fromRGB(23,26,35), txt=Color3.fromRGB(238,242,255), sub=Color3.fromRGB(135,145,170), acc=Color3.fromRGB(65,135,255)},
    {name="Crimson Dark", bg=Color3.fromRGB(17,12,14), side=Color3.fromRGB(24,16,19), card=Color3.fromRGB(32,20,24), txt=Color3.fromRGB(255,235,240), sub=Color3.fromRGB(170,130,140), acc=Color3.fromRGB(240,55,85)},
    {name="Emerald Matrix", bg=Color3.fromRGB(12,18,16), side=Color3.fromRGB(16,25,22), card=Color3.fromRGB(21,33,29), txt=Color3.fromRGB(230,255,245), sub=Color3.fromRGB(125,165,150), acc=Color3.fromRGB(40,210,135)},
    {name="Arctic Light", bg=Color3.fromRGB(236,240,248), side=Color3.fromRGB(224,230,242), card=Color3.fromRGB(248,250,255), txt=Color3.fromRGB(22,26,36), sub=Color3.fromRGB(105,115,135), acc=Color3.fromRGB(50,115,240)}
}
local function rnd(o, r) local c = Instance.new("UICorner", o); c.CornerRadius = UDim.new(0, r or 10) end
local function strk(o, col, th) local s = Instance.new("UIStroke", o); s.Color = col; s.Thickness = th or 1.2; s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border; return s end
local curTh = themes[st.thIdx] or themes[1]

local sg = Instance.new("ScreenGui", cg); sg.Name = "ApexHub"; sg.ResetOnSpawn = false
local fr = Instance.new("Frame", sg); fr.Size = UDim2.new(0,db.winW,0,db.winH); fr.Position = UDim2.new(0.5,-db.winW/2,0.5,-db.winH/2); fr.BackgroundColor3 = curTh.bg; fr.ClipsDescendants = true; fr.Active = true; fr.Draggable = true
rnd(fr, 14); local mainStrk = strk(fr, curTh.acc, 2)

local side = Instance.new("Frame", fr); side.Size = UDim2.new(0,165,1,0); side.BackgroundColor3 = curTh.side; side.BorderSizePixel = 0; rnd(side, 14)
local logo = Instance.new("TextLabel", side); logo.Size = UDim2.new(1,-16,0,30); logo.Position = UDim2.new(0,16,0,16); logo.BackgroundTransparency = 1; logo.TextColor3 = curTh.txt; logo.Font = Enum.Font.GothamBlack; logo.TextSize = 18; logo.Text = "▲ APEX HUB"; logo.TextXAlignment = Enum.TextXAlignment.Left
local ver = Instance.new("TextLabel", side); ver.Size = UDim2.new(1,-16,0,16); ver.Position = UDim2.new(0,16,0,44); ver.BackgroundTransparency = 1; ver.TextColor3 = curTh.acc; ver.Font = Enum.Font.GothamBold; ver.TextSize = 12; ver.Text = "v5.0 • ROOFLINE"; ver.TextXAlignment = Enum.TextXAlignment.Left

local topBar = Instance.new("Frame", fr); topBar.Size = UDim2.new(1,-184,0,44); topBar.Position = UDim2.new(0,174,0,12); topBar.BackgroundColor3 = curTh.card; rnd(topBar, 10); strk(topBar, Color3.fromRGB(45,50,68), 1)
local gSearch = Instance.new("TextBox", topBar); gSearch.Size = UDim2.new(1,-50,1,0); gSearch.Position = UDim2.new(0,14,0,0); gSearch.BackgroundTransparency = 1; gSearch.TextColor3 = curTh.txt; gSearch.PlaceholderText = "Быстрый поиск по всем функциям..."; gSearch.PlaceholderColor3 = curTh.sub; gSearch.Font = Enum.Font.GothamSemibold; gSearch.TextSize = 14; gSearch.Text = ""; gSearch.TextXAlignment = Enum.TextXAlignment.Left
local mb = Instance.new("TextButton", topBar); mb.Size = UDim2.new(0,30,0,30); mb.Position = UDim2.new(1,-37,0,7); mb.BackgroundColor3 = curTh.side; mb.TextColor3 = curTh.txt; mb.Font = Enum.Font.GothamBold; mb.TextSize = 18; mb.Text = "–"; rnd(mb, 8)
local resizer = Instance.new("TextButton", fr); resizer.Size = UDim2.new(0,22,0,22); resizer.Position = UDim2.new(1,-22,1,-22); resizer.BackgroundTransparency = 1; resizer.TextColor3 = curTh.acc; resizer.Font = Enum.Font.GothamBold; resizer.TextSize = 16; resizer.Text = "◢"; resizer.ZIndex = 10
local resizing, rStart, sStart = false, nil, nil
resizer.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then resizing = true; rStart = i.Position; sStart = fr.AbsoluteSize end end)
UIS.InputChanged:Connect(function(i)
    if resizing and i.UserInputType == Enum.UserInputType.MouseMovement then
        local nw = math.clamp(sStart.X + (i.Position.X - rStart.X), 480, 1100); local nh = math.clamp(sStart.Y + (i.Position.Y - rStart.Y), 360, 850)
        fr.Size = UDim2.new(0, nw, 0, nh); db.winW = nw; db.winH = nh
    end
end)
UIS.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 and resizing then resizing = false; flushDB() end end)

local pages, navBtns, curTab = {}, {}, 1
local function mkNav(title, icon, idx)
    local p = Instance.new("ScrollingFrame", fr); p.Size = UDim2.new(1,-184,1,-74); p.Position = UDim2.new(0,174,0,64); p.BackgroundTransparency = 1; p.ScrollBarThickness = 4; p.Visible = (idx==1); p.CanvasSize = UDim2.new(0,0,0,0); pages[idx] = p
    local b = Instance.new("TextButton", side); b.Size = UDim2.new(1,-20,0,42); b.Position = UDim2.new(0,10,0,76 + (idx-1)*48); b.BackgroundColor3 = idx==1 and curTh.acc or curTh.side; b.TextColor3 = idx==1 and Color3.new(1,1,1) or curTh.sub; b.Font = Enum.Font.GothamBold; b.TextSize = 13; b.Text = "  "..icon.."  "..title; b.TextXAlignment = Enum.TextXAlignment.Left; rnd(b, 9); navBtns[idx] = b
    b.MouseButton1Click:Connect(function()
        curTab = idx; gSearch.Text = ""; local th = themes[st.thIdx]
        for i,pg in ipairs(pages) do pg.Visible = (i==idx); navBtns[i].BackgroundColor3 = (i==idx) and th.acc or th.side; navBtns[i].TextColor3 = (i==idx) and Color3.new(1,1,1) or th.sub end
    end)
    return p
end

local pMove, pLocs, pWorld, pPlr, pBinds, pCfgs = mkNav("Движение", "⚡", 1), mkNav("Локации", "📍", 2), mkNav("Мир и Темы", "🌍", 3), mkNav("Игроки", "👥", 4), mkNav("Бинды", "⌨", 5), mkNav("Конфиги", "💾", 6)
local pSearch = Instance.new("ScrollingFrame", fr); pSearch.Size = UDim2.new(1,-184,1,-74); pSearch.Position = UDim2.new(0,174,0,64); pSearch.BackgroundTransparency = 1; pSearch.ScrollBarThickness = 4; pSearch.Visible = false
local themedCards, themedInputs, toggleUpdaters, allItems = {}, {}, {}, {}
local function regSearch(title, fn) table.insert(allItems, {name=title, fn=fn}) end
local function mkToggle(parent, id, title, desc, y, acc, initVal)
    local card = Instance.new("TextButton", parent); card.Size = UDim2.new(1,-10,0,52); card.Position = UDim2.new(0,0,0,y); card.BackgroundColor3 = curTh.card; card.Text = ""; rnd(card, 10)
    local s = strk(card, initVal and acc or Color3.fromRGB(45,50,68), 1.2)
    local t1 = Instance.new("TextLabel", card); t1.Size = UDim2.new(1,-75,0,24); t1.Position = UDim2.new(0,16,0,5); t1.BackgroundTransparency = 1; t1.TextColor3 = curTh.txt; t1.Font = Enum.Font.GothamBold; t1.TextSize = 14; t1.Text = title; t1.TextXAlignment = Enum.TextXAlignment.Left
    local t2 = Instance.new("TextLabel", card); t2.Size = UDim2.new(1,-75,0,16); t2.Position = UDim2.new(0,16,0,29); t2.BackgroundTransparency = 1; t2.TextColor3 = curTh.sub; t2.Font = Enum.Font.GothamSemibold; t2.TextSize = 12; t2.Text = desc; t2.TextXAlignment = Enum.TextXAlignment.Left
    local pill = Instance.new("Frame", card); pill.Size = UDim2.new(0,46,0,24); pill.Position = UDim2.new(1,-58,0.5,-12); pill.BackgroundColor3 = initVal and acc or Color3.fromRGB(52,58,76); rnd(pill, 12)
    local knob = Instance.new("Frame", pill); knob.Size = UDim2.new(0,18,0,18); knob.Position = initVal and UDim2.new(1,-21,0.5,-9) or UDim2.new(0,3,0.5,-9); knob.BackgroundColor3 = Color3.new(1,1,1); rnd(knob, 10)
    local state = initVal or false
    local function setFn(on) state = on; TS:Create(pill, TweenInfo.new(0.18), {BackgroundColor3 = on and acc or Color3.fromRGB(52,58,76)}):Play(); TS:Create(knob, TweenInfo.new(0.18), {Position = on and UDim2.new(1,-21,0.5,-9) or UDim2.new(0,3,0.5,-9)}):Play(); s.Color = on and acc or Color3.fromRGB(45,50,68) end
    table.insert(themedCards, {card=card, t1=t1, t2=t2, strk=s, getState=function() return state end, acc=acc})
    if id then toggleUpdaters[id] = setFn end; return setFn, card
end

local function mkInput(parent, title, defVal, y)
    local row = Instance.new("Frame", parent); row.Size = UDim2.new(1,-10,0,46); row.Position = UDim2.new(0,0,0,y); row.BackgroundColor3 = curTh.card; rnd(row, 10); local s = strk(row, Color3.fromRGB(45,50,68), 1.2)
    local l = Instance.new("TextLabel", row); l.Size = UDim2.new(1,-115,1,0); l.Position = UDim2.new(0,16,0,0); l.BackgroundTransparency = 1; l.TextColor3 = curTh.txt; l.Font = Enum.Font.GothamBold; l.TextSize = 14; l.Text = title; l.TextXAlignment = Enum.TextXAlignment.Left
    local box = Instance.new("TextBox", row); box.Size = UDim2.new(0,88,0,30); box.Position = UDim2.new(1,-98,0.5,-15); box.BackgroundColor3 = curTh.bg; box.TextColor3 = curTh.acc; box.Font = Enum.Font.GothamBold; box.TextSize = 14; box.Text = tostring(defVal); box.ClearTextOnFocus = false; rnd(box, 7); strk(box, Color3.fromRGB(58,66,88), 1.2)
    table.insert(themedInputs, {row=row, lbl=l, box=box, strk=s}); return box
end

local setNc, bNc = mkToggle(pMove, "nc", "NoClip (Сквозь стены)", "Отключает коллизию персонажа", 0, Color3.fromRGB(55,215,130), false)
local setFl, bFl = mkToggle(pMove, "fl", "Полёт (Fly)", "Зависание в воздухе без гравитации", 58, Color3.fromRGB(65,165,255), false)
local setIj, bIj = mkToggle(pMove, "ij", "Бесконечный прыжок", "Прыжки в воздухе по нажатию Space", 116, Color3.fromRGB(70,215,205), st.infJ)
local setCtp, bCtp = mkToggle(pMove, "ctp", "Click TP (Ctrl + ЛКМ)", "Мгновенный телепорт в точку клика", 174, Color3.fromRGB(125,135,255), st.ctp)
local boxSpd, boxFly, boxJmp = mkInput(pMove, "Ускорение бега:", st.wSpd, 232), mkInput(pMove, "Скорость полёта:", st.fSpd, 284), mkInput(pMove, "Высота прыжка:", st.jPwr, 336)
pMove.CanvasSize = UDim2.new(0,0,0,390)
local locInput = Instance.new("TextBox", pLocs); locInput.Size = UDim2.new(1,-215,0,40); locInput.Position = UDim2.new(0,0,0,0); locInput.BackgroundColor3 = curTh.card; locInput.TextColor3 = curTh.txt; locInput.PlaceholderText = "Имя точки (напр. Лахта)..."; locInput.PlaceholderColor3 = curTh.sub; locInput.Font = Enum.Font.GothamSemibold; locInput.TextSize = 13; locInput.Text = ""; rnd(locInput, 9); strk(locInput, Color3.fromRGB(55,62,82), 1.2)
local bAddLoc = Instance.new("TextButton", pLocs); bAddLoc.Size = UDim2.new(0,100,0,40); bAddLoc.Position = UDim2.new(1,-208,0,0); bAddLoc.BackgroundColor3 = curTh.acc; bAddLoc.TextColor3 = Color3.new(1,1,1); bAddLoc.Font = Enum.Font.GothamBold; bAddLoc.TextSize = 12; bAddLoc.Text = "+ Точка"; rnd(bAddLoc, 9)
local bScanLoc = Instance.new("TextButton", pLocs); bScanLoc.Size = UDim2.new(0,92,0,40); bScanLoc.Position = UDim2.new(1,-102,0,0); bScanLoc.BackgroundColor3 = Color3.fromRGB(45,145,105); bScanLoc.TextColor3 = Color3.new(1,1,1); bScanLoc.Font = Enum.Font.GothamBold; bScanLoc.TextSize = 12; bScanLoc.Text = "Сканер"; rnd(bScanLoc, 9)
local locScroll = Instance.new("ScrollingFrame", pLocs); locScroll.Size = UDim2.new(1,-10,1,-48); locScroll.Position = UDim2.new(0,0,0,48); locScroll.BackgroundTransparency = 1; locScroll.ScrollBarThickness = 4; locScroll.CanvasSize = UDim2.new(0,0,0,0)

local setIn, bIn = mkToggle(pWorld, "inst", "Мгновенное [E]", "Убирает задержку удержания кнопок", 0, Color3.fromRGB(245,165,65), st.inst)
local setRch, bRch = mkToggle(pWorld, "reach", "Дальность [E] (Reach)", "Открытие дверей и лута издалека", 58, Color3.fromRGB(255,125,85), st.reach)
local setEs, bEs = mkToggle(pWorld, "esp", "ESP (Лут и Игроки)", "Подсветка игроков и ящиков сквозь стены", 116, Color3.fromRGB(250,210,70), st.esp)
local setFb, bFb = mkToggle(pWorld, "fb", "Ночное зрение (FullBright)", "Максимальная яркость в темноте", 174, Color3.fromRGB(115,195,255), st.fb)
local setGd, bGd = mkToggle(pWorld, "god", "Стамина и Анти-урон", "Бесконечный бег и защита от падений", 232, Color3.fromRGB(240,80,105), st.god)
local setAf, bAf = mkToggle(pWorld, "afk", "Анти-АФК защита", "Защита от кика за 20 минут бездействия", 290, Color3.fromRGB(175,110,250), st.afk)

local bSave = Instance.new("TextButton", pWorld); bSave.Size = UDim2.new(0.32,-4,0,38); bSave.Position = UDim2.new(0,0,0,348); bSave.BackgroundColor3 = Color3.fromRGB(35,140,95); bSave.TextColor3 = Color3.new(1,1,1); bSave.Font = Enum.Font.GothamBold; bSave.TextSize = 13; bSave.Text = "Сохр. точку"; rnd(bSave, 9)
local bLoad = Instance.new("TextButton", pWorld); bLoad.Size = UDim2.new(0.32,-4,0,38); bLoad.Position = UDim2.new(0.33,0,0,348); bLoad.BackgroundColor3 = Color3.fromRGB(45,115,220); bLoad.TextColor3 = Color3.new(1,1,1); bLoad.Font = Enum.Font.GothamBold; bLoad.TextSize = 13; bLoad.Text = "Вернуться"; rnd(bLoad, 9)
local bTheme = Instance.new("TextButton", pWorld); bTheme.Size = UDim2.new(0.33,-6,0,38); bTheme.Position = UDim2.new(0.66,0,0,348); bTheme.BackgroundColor3 = curTh.acc; bTheme.TextColor3 = Color3.new(1,1,1); bTheme.Font = Enum.Font.GothamBold; bTheme.TextSize = 12; bTheme.Text = "Сменить тему"; rnd(bTheme, 9)
pWorld.CanvasSize = UDim2.new(0,0,0,395)

local searchBox = Instance.new("TextBox", pPlr); searchBox.Size = UDim2.new(1,-10,0,40); searchBox.Position = UDim2.new(0,0,0,0); searchBox.BackgroundColor3 = curTh.card; searchBox.TextColor3 = curTh.txt; searchBox.PlaceholderText = "Введите ник игрока для телепорта..."; searchBox.PlaceholderColor3 = curTh.sub; searchBox.Font = Enum.Font.GothamSemibold; searchBox.TextSize = 13; searchBox.Text = ""; rnd(searchBox, 9); strk(searchBox, Color3.fromRGB(55,62,82), 1.2)
local plrScroll = Instance.new("ScrollingFrame", pPlr); plrScroll.Size = UDim2.new(1,-10,1,-48); plrScroll.Position = UDim2.new(0,0,0,48); plrScroll.BackgroundTransparency = 1; plrScroll.ScrollBarThickness = 4; plrScroll.CanvasSize = UDim2.new(0,0,0,0)
local bindBtns, listeningBind = {}, nil
local bindRows = {
    {id="nc", name="NoClip (Сквозь стены)"}, {id="fl", name="Полёт (Fly)"}, {id="ij", name="Бесконечный прыжок"},
    {id="ctp", name="Click TP (Ctrl + ЛКМ)"}, {id="inst", name="Мгновенное [E]"}, {id="esp", name="ESP (Лут и Игроки)"},
    {id="save", name="Сохранить точку"}, {id="load", name="Вернуться на точку"}, {id="min", name="Скрыть / Показать меню"}
}
for i,info in ipairs(bindRows) do
    local y = (i-1)*46
    local row = Instance.new("Frame", pBinds); row.Size = UDim2.new(1,-10,0,40); row.Position = UDim2.new(0,0,0,y); row.BackgroundColor3 = curTh.card; rnd(row, 9); local s = strk(row, Color3.fromRGB(45,50,68), 1)
    local l = Instance.new("TextLabel", row); l.Size = UDim2.new(1,-115,1,0); l.Position = UDim2.new(0,14,0,0); l.BackgroundTransparency = 1; l.TextColor3 = curTh.txt; l.Font = Enum.Font.GothamSemibold; l.TextSize = 14; l.Text = info.name; l.TextXAlignment = Enum.TextXAlignment.Left
    local b = Instance.new("TextButton", row); b.Size = UDim2.new(0,95,0,28); b.Position = UDim2.new(1,-103,0.5,-14); b.BackgroundColor3 = curTh.bg; b.TextColor3 = curTh.acc; b.Font = Enum.Font.GothamBold; b.TextSize = 13; b.Text = binds[info.id] and binds[info.id].Name or "Нет"; rnd(b, 7); strk(b, Color3.fromRGB(58,66,88), 1)
    bindBtns[info.id] = {btn=b, row=row, lbl=l, strk=s}
    b.MouseButton1Click:Connect(function() listeningBind = info.id; b.Text = "Нажми..." end)
end
pBinds.CanvasSize = UDim2.new(0,0,0,#bindRows*46)

local cfgInput = Instance.new("TextBox", pCfgs); cfgInput.Size = UDim2.new(1,-120,0,40); cfgInput.Position = UDim2.new(0,0,0,0); cfgInput.BackgroundColor3 = curTh.card; cfgInput.TextColor3 = curTh.txt; cfgInput.PlaceholderText = "Название нового конфига..."; cfgInput.PlaceholderColor3 = curTh.sub; cfgInput.Font = Enum.Font.GothamSemibold; cfgInput.TextSize = 13; cfgInput.Text = ""; rnd(cfgInput, 9); strk(cfgInput, Color3.fromRGB(55,62,82), 1.2)
local bCreateCfg = Instance.new("TextButton", pCfgs); bCreateCfg.Size = UDim2.new(0,104,0,40); bCreateCfg.Position = UDim2.new(1,-112,0,0); bCreateCfg.BackgroundColor3 = curTh.acc; bCreateCfg.TextColor3 = Color3.new(1,1,1); bCreateCfg.Font = Enum.Font.GothamBold; bCreateCfg.TextSize = 13; bCreateCfg.Text = "+ Создать"; rnd(bCreateCfg, 9)
local cfgScroll = Instance.new("ScrollingFrame", pCfgs); cfgScroll.Size = UDim2.new(1,-10,1,-48); cfgScroll.Position = UDim2.new(0,0,0,48); cfgScroll.BackgroundTransparency = 1; cfgScroll.ScrollBarThickness = 4; cfgScroll.CanvasSize = UDim2.new(0,0,0,0)
local function notify(msg)
    local th = themes[st.thIdx]; local n = Instance.new("Frame", sg); n.Size = UDim2.new(0,275,0,48); n.Position = UDim2.new(1,10,1,-62); n.BackgroundColor3 = th.card; rnd(n, 10); strk(n, th.acc, 1.8)
    local l = Instance.new("TextLabel", n); l.Size = UDim2.new(1,-20,1,0); l.Position = UDim2.new(0,10,0,0); l.BackgroundTransparency = 1; l.TextColor3 = th.txt; l.Font = Enum.Font.GothamBold; l.TextSize = 13; l.Text = "▲ "..msg; l.TextXAlignment = Enum.TextXAlignment.Left
    TS:Create(n, TweenInfo.new(0.28, Enum.EasingStyle.Back), {Position = UDim2.new(1,-290,1,-62)}):Play()
    task.delay(2.8, function() TS:Create(n, TweenInfo.new(0.28), {Position = UDim2.new(1,10,1,-62)}):Play(); task.wait(0.3); n:Destroy() end)
end

local mapLocs = {}
local function scanMapLocations()
    mapLocs = {}; local seen = {}
    for _,obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("SpawnLocation") then
            local k = "Спавн ("..math.floor(obj.Position.X)..","..math.floor(obj.Position.Z)..")"
            if not seen[k] then seen[k] = true; table.insert(mapLocs, {name=k, pos={obj.Position.X, obj.Position.Y+4, obj.Position.Z}}) end
        elseif obj:IsA("BasePart") or obj:IsA("Model") then
            local low = string.lower(obj.Name)
            if string.find(low,"roof") or string.find(low,"tower") or string.find(low,"bunker") or string.find(low,"spawn") or string.find(low,"metro") or string.find(low,"krysha") then
                local pos = obj:IsA("Model") and obj:GetPivot().Position or obj.Position
                local k = "Карта: "..obj.Name
                if not seen[k] and #mapLocs < 35 then seen[k] = true; table.insert(mapLocs, {name=k, pos={pos.X, pos.Y+4, pos.Z}}) end
            end
        end
    end
end
scanMapLocations()

local function refreshLocs()
    for _,c in ipairs(locScroll:GetChildren()) do if c:IsA("Frame") then c:Destroy() end end
    local th = themes[st.thIdx]; local y = 0
    for idx,item in ipairs(db.locs) do
        local row = Instance.new("Frame", locScroll); row.Size = UDim2.new(1,-6,0,44); row.Position = UDim2.new(0,0,0,y); row.BackgroundColor3 = th.card; rnd(row, 9); strk(row, th.acc, 1.3)
        local lbl = Instance.new("TextLabel", row); lbl.Size = UDim2.new(1,-125,1,0); lbl.Position = UDim2.new(0,12,0,0); lbl.BackgroundTransparency = 1; lbl.TextColor3 = th.txt; lbl.Font = Enum.Font.GothamBold; lbl.TextSize = 13; lbl.Text = "★ "..item.name; lbl.TextXAlignment = Enum.TextXAlignment.Left
        local bGo = Instance.new("TextButton", row); bGo.Size = UDim2.new(0,68,0,28); bGo.Position = UDim2.new(1,-108,0.5,-14); bGo.BackgroundColor3 = th.acc; bGo.TextColor3 = Color3.new(1,1,1); bGo.Font = Enum.Font.GothamBold; bGo.TextSize = 12; bGo.Text = "ТП"; rnd(bGo, 6)
        local bRm = Instance.new("TextButton", row); bRm.Size = UDim2.new(0,28,0,28); bRm.Position = UDim2.new(1,-34,0.5,-14); bRm.BackgroundColor3 = Color3.fromRGB(200,55,75); bRm.TextColor3 = Color3.new(1,1,1); bRm.Font = Enum.Font.GothamBold; bRm.TextSize = 12; bRm.Text = "✕"; rnd(bRm, 6)
        bGo.MouseButton1Click:Connect(function() local r = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart"); if r then r.CFrame = CFrame.new(item.pos[1], item.pos[2], item.pos[3]); notify("ТП: "..item.name) end end)
        bRm.MouseButton1Click:Connect(function() table.remove(db.locs, idx); flushDB(); refreshLocs() end)
        y += 50
    end
    for _,item in ipairs(mapLocs) do
        local row = Instance.new("Frame", locScroll); row.Size = UDim2.new(1,-6,0,42); row.Position = UDim2.new(0,0,0,y); row.BackgroundColor3 = th.card; rnd(row, 9); strk(row, Color3.fromRGB(45,50,68), 1)
        local lbl = Instance.new("TextLabel", row); lbl.Size = UDim2.new(1,-90,1,0); lbl.Position = UDim2.new(0,12,0,0); lbl.BackgroundTransparency = 1; lbl.TextColor3 = th.txt; lbl.Font = Enum.Font.GothamSemibold; lbl.TextSize = 13; lbl.Text = "📍 "..item.name; lbl.TextXAlignment = Enum.TextXAlignment.Left
        local bGo = Instance.new("TextButton", row); bGo.Size = UDim2.new(0,68,0,28); bGo.Position = UDim2.new(1,-76,0.5,-14); bGo.BackgroundColor3 = Color3.fromRGB(45,120,210); bGo.TextColor3 = Color3.new(1,1,1); bGo.Font = Enum.Font.GothamBold; bGo.TextSize = 12; bGo.Text = "ТП"; rnd(bGo, 6)
        bGo.MouseButton1Click:Connect(function() local r = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart"); if r then r.CFrame = CFrame.new(item.pos[1], item.pos[2], item.pos[3]); notify("ТП: "..item.name) end end)
        y += 48
    end; locScroll.CanvasSize = UDim2.new(0,0,0,y)
end
refreshLocs()
bAddLoc.MouseButton1Click:Connect(function()
    local r = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart"); if not r then return end
    local nm = string.gsub(locInput.Text, "^%s*(.-)%s*$", "%1"); if nm == "" then nm = "Точка #"..(#db.locs+1) end
    table.insert(db.locs, 1, {name=nm, pos={math.floor(r.Position.X), math.floor(r.Position.Y+2), math.floor(r.Position.Z)}})
    locInput.Text = ""; flushDB(); refreshLocs(); notify("Локация добавлена: "..nm)
end)
bScanLoc.MouseButton1Click:Connect(function() scanMapLocations(); refreshLocs(); notify("Найдено точек: "..#mapLocs) end)

local refreshConfigs
local function applyTheme(silent)
    local th = themes[st.thIdx]; fr.BackgroundColor3 = th.bg; mainStrk.Color = th.acc; side.BackgroundColor3 = th.side; logo.TextColor3 = th.txt; ver.TextColor3 = th.acc; resizer.TextColor3 = th.acc
    topBar.BackgroundColor3 = th.card; gSearch.BackgroundColor3 = th.card; gSearch.TextColor3 = th.txt; mb.BackgroundColor3 = th.side; mb.TextColor3 = th.txt
    searchBox.BackgroundColor3 = th.card; searchBox.TextColor3 = th.txt; cfgInput.BackgroundColor3 = th.card; cfgInput.TextColor3 = th.txt; locInput.BackgroundColor3 = th.card; locInput.TextColor3 = th.txt
    bTheme.BackgroundColor3 = th.acc; bCreateCfg.BackgroundColor3 = th.acc; bAddLoc.BackgroundColor3 = th.acc
    for i,nb in ipairs(navBtns) do nb.BackgroundColor3 = (i==curTab) and th.acc or th.side; nb.TextColor3 = (i==curTab) and Color3.new(1,1,1) or th.sub end
    for _,c in ipairs(themedCards) do c.card.BackgroundColor3 = th.card; c.t1.TextColor3 = th.txt; c.t2.TextColor3 = th.sub; c.strk.Color = c.getState() and c.acc or Color3.fromRGB(45,50,68) end
    for _,inp in ipairs(themedInputs) do inp.row.BackgroundColor3 = th.card; inp.lbl.TextColor3 = th.txt; inp.box.BackgroundColor3 = th.bg; inp.box.TextColor3 = th.acc end
    for _,bb in pairs(bindBtns) do bb.row.BackgroundColor3 = th.card; bb.lbl.TextColor3 = th.txt; bb.btn.BackgroundColor3 = th.bg; bb.btn.TextColor3 = th.acc end
    refreshLocs(); if refreshConfigs then refreshConfigs() end; if not silent then notify("Тема: " .. th.name) end
end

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

local function syncUI()
    for id,fn in pairs(toggleUpdaters) do if id~="nc" and id~="fl" then fn(st[id] or false) end end
    boxSpd.Text = tostring(st.wSpd); boxFly.Text = tostring(st.fSpd); boxJmp.Text = tostring(st.jPwr)
    for id,bb in pairs(bindBtns) do bb.btn.Text = binds[id] and binds[id].Name or "Нет" end
    applyTheme(true); applyWorldStates()
end

refreshConfigs = function()
    for _,c in ipairs(cfgScroll:GetChildren()) do if c:IsA("Frame") then c:Destroy() end end
    local th = themes[st.thIdx]; local y = 0; local names = {}; for k in pairs(db.list) do table.insert(names, k) end; table.sort(names)
    for _,name in ipairs(names) do
        local isAuto = (db.auto == name); local isCur = (activeCfg == name)
        local row = Instance.new("Frame", cfgScroll); row.Size = UDim2.new(1,-6,0,48); row.Position = UDim2.new(0,0,0,y); row.BackgroundColor3 = th.card; rnd(row, 9); strk(row, isCur and th.acc or Color3.fromRGB(45,50,68), isCur and 1.6 or 1)
        local lbl = Instance.new("TextLabel", row); lbl.Size = UDim2.new(1,-185,1,0); lbl.Position = UDim2.new(0,14,0,0); lbl.BackgroundTransparency = 1; lbl.TextColor3 = th.txt; lbl.Font = Enum.Font.GothamBold; lbl.TextSize = 13; lbl.TextXAlignment = Enum.TextXAlignment.Left; lbl.Text = name .. (isAuto and "  ★" or "")
        local bLd = Instance.new("TextButton", row); bLd.Size = UDim2.new(0,52,0,30); bLd.Position = UDim2.new(1,-176,0.5,-15); bLd.BackgroundColor3 = Color3.fromRGB(45,120,220); bLd.TextColor3 = Color3.new(1,1,1); bLd.Font = Enum.Font.GothamBold; bLd.TextSize = 11; bLd.Text = "Загр."; rnd(bLd, 6)
        local bSv = Instance.new("TextButton", row); bSv.Size = UDim2.new(0,52,0,30); bSv.Position = UDim2.new(1,-120,0.5,-15); bSv.BackgroundColor3 = Color3.fromRGB(40,155,105); bSv.TextColor3 = Color3.new(1,1,1); bSv.Font = Enum.Font.GothamBold; bSv.TextSize = 11; bSv.Text = "Сохр."; rnd(bSv, 6)
        local bAu = Instance.new("TextButton", row); bAu.Size = UDim2.new(0,30,0,30); bAu.Position = UDim2.new(1,-64,0.5,-15); bAu.BackgroundColor3 = isAuto and Color3.fromRGB(235,175,45) or th.bg; bAu.TextColor3 = Color3.new(1,1,1); bAu.Font = Enum.Font.GothamBold; bAu.TextSize = 13; bAu.Text = "★"; rnd(bAu, 6)
        local bDl = Instance.new("TextButton", row); bDl.Size = UDim2.new(0,28,0,30); bDl.Position = UDim2.new(1,-30,0.5,-15); bDl.BackgroundColor3 = Color3.fromRGB(200,55,75); bDl.TextColor3 = Color3.new(1,1,1); bDl.Font = Enum.Font.GothamBold; bDl.TextSize = 12; bDl.Text = "✕"; rnd(bDl, 6)
        bLd.MouseButton1Click:Connect(function() if unpackProfile(name) then syncUI(); notify("Загружен: "..name) end end)
        bSv.MouseButton1Click:Connect(function() packProfile(name); refreshConfigs(); notify("Перезаписан: "..name) end)
        bAu.MouseButton1Click:Connect(function() db.auto = name; flushDB(); refreshConfigs(); notify("Автозагрузка: "..name) end)
        bDl.MouseButton1Click:Connect(function() if name == "Default" then notify("Default нельзя удалить!"); return end; db.list[name] = nil; if db.auto == name then db.auto = "Default" end; if activeCfg == name then activeCfg = "Default" end; flushDB(); refreshConfigs(); notify("Удалён: "..name) end)
        y += 54
    end; cfgScroll.CanvasSize = UDim2.new(0,0,0,y)
end; refreshConfigs()

bCreateCfg.MouseButton1Click:Connect(function() local nm = string.gsub(cfgInput.Text, "^%s*(.-)%s*$", "%1"); if nm == "" then notify("Введи имя конфига!"); return end; packProfile(nm); cfgInput.Text = ""; refreshConfigs(); notify("Создан конфиг: "..nm) end)
bTheme.MouseButton1Click:Connect(function() st.thIdx = (st.thIdx % #themes) + 1; packProfile(activeCfg); applyTheme() end)

local function refreshPlayers()
    for _,c in ipairs(plrScroll:GetChildren()) do if c:IsA("TextButton") then c:Destroy() end end
    local q = string.lower(searchBox.Text); local y = 0; local th = themes[st.thIdx]
    for _,p in ipairs(Plrs:GetPlayers()) do
        if p ~= lp and (q == "" or string.find(string.lower(p.Name), q) or string.find(string.lower(p.DisplayName), q)) then
            local b = Instance.new("TextButton", plrScroll); b.Size = UDim2.new(1,-6,0,40); b.Position = UDim2.new(0,0,0,y); b.BackgroundColor3 = th.card; b.TextColor3 = th.txt; b.Font = Enum.Font.GothamSemibold; b.TextSize = 13; b.Text = "   ТП → "..p.DisplayName.." (@"..p.Name..")"; b.TextXAlignment = Enum.TextXAlignment.Left; rnd(b, 8)
            b.MouseButton1Click:Connect(function() local mR = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart"); local tR = p.Character and p.Character:FindFirstChild("HumanoidRootPart"); if mR and tR then mR.CFrame = tR.CFrame + Vector3.new(0,3,0); notify("ТП к "..p.Name) end end); y += 46
        end
    end; plrScroll.CanvasSize = UDim2.new(0,0,0,y)
end
searchBox:GetPropertyChangedSignal("Text"):Connect(refreshPlayers); Plrs.PlayerAdded:Connect(refreshPlayers); Plrs.PlayerRemoving:Connect(refreshPlayers); refreshPlayers()

boxSpd.FocusLost:Connect(function() local n = tonumber(boxSpd.Text); if n then st.wSpd = math.max(0,n) end; boxSpd.Text = tostring(st.wSpd); packProfile(activeCfg) end)
boxFly.FocusLost:Connect(function() local n = tonumber(boxFly.Text); if n then st.fSpd = math.max(1,n) end; boxFly.Text = tostring(st.fSpd); packProfile(activeCfg) end)
boxJmp.FocusLost:Connect(function() local n = tonumber(boxJmp.Text); if n then st.jPwr = math.max(10,n) end; boxJmp.Text = tostring(st.jPwr); packProfile(activeCfg) end)

local function togMin() fr.Visible = not fr.Visible end
local function togNc() st.noclip = not st.noclip; setNc(st.noclip); notify("NoClip: "..(st.noclip and "ВКЛ" or "ВЫКЛ")); if not st.noclip and lp.Character then for _,p in ipairs(lp.Character:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide = true end end end end
local function togFl() st.fly = not st.fly; setFl(st.fly); notify("Полёт: "..(st.fly and "ВКЛ" or "ВЫКЛ")); if lp.Character and lp.Character:FindFirstChild("Humanoid") then lp.Character.Humanoid.PlatformStand = st.fly end end
local function togIj() st.infJ = not st.infJ; setIj(st.infJ); packProfile(activeCfg); notify("Беск. прыжок: "..(st.infJ and "ВКЛ" or "ВЫКЛ")) end
local function togCtp() st.ctp = not st.ctp; setCtp(st.ctp); packProfile(activeCfg); notify("Click TP: "..(st.ctp and "ВКЛ" or "ВЫКЛ")) end
local function togIn() st.inst = not st.inst; setIn(st.inst); applyWorldStates(); packProfile(activeCfg); notify("Быстрое E: "..(st.inst and "ВКЛ" or "ВЫКЛ")) end
local function togRch() st.reach = not st.reach; setRch(st.reach); applyWorldStates(); packProfile(activeCfg); notify("Дальность E: "..(st.reach and "ВКЛ" or "ВЫКЛ")) end
local function togFb() st.fb = not st.fb; setFb(st.fb); applyWorldStates(); packProfile(activeCfg); notify("Ночное зрение: "..(st.fb and "ВКЛ" or "ВЫКЛ")) end
local function togGd() st.god = not st.god; setGd(st.god); packProfile(activeCfg); notify("Стамина/Урон: "..(st.god and "ВКЛ" or "ВЫКЛ")) end
local function togAf() st.afk = not st.afk; setAf(st.afk); packProfile(activeCfg); notify("Анти-АФК: "..(st.afk and "ВКЛ" or "ВЫКЛ")) end
local function togEs() st.esp = not st.esp; setEs(st.esp); applyWorldStates(); packProfile(activeCfg); notify("ESP: "..(st.esp and "ВКЛ" or "ВЫКЛ")) end
local function savePt() local r = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart"); if r then st.savedCF = r.CFrame; notify("Точка сохранена!") end end
local function loadPt() local r = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart"); if r and st.savedCF then r.CFrame = st.savedCF; notify("Возврат на точку!") end end
mb.MouseButton1Click:Connect(togMin); bNc.MouseButton1Click:Connect(togNc); bFl.MouseButton1Click:Connect(togFl); bIj.MouseButton1Click:Connect(togIj); bCtp.MouseButton1Click:Connect(togCtp)
bIn.MouseButton1Click:Connect(togIn); bRch.MouseButton1Click:Connect(togRch); bFb.MouseButton1Click:Connect(togFb); bGd.MouseButton1Click:Connect(togGd); bAf.MouseButton1Click:Connect(togAf); bEs.MouseButton1Click:Connect(togEs)
bSave.MouseButton1Click:Connect(savePt); bLoad.MouseButton1Click:Connect(loadPt)

regSearch("NoClip", togNc); regSearch("Полёт", togFl); regSearch("Бесконечный прыжок", togIj); regSearch("Click TP", togCtp)
regSearch("Мгновенное E", togIn); regSearch("Дальность E", togRch); regSearch("ESP", togEs); regSearch("Ночное зрение", togFb)
regSearch("Стамина и Анти-урон", togGd); regSearch("Анти-АФК", togAf); regSearch("Сохранить точку", savePt); regSearch("Вернуться", loadPt)
regSearch("Сменить тему", function() st.thIdx = (st.thIdx % #themes) + 1; packProfile(activeCfg); applyTheme() end)

gSearch:GetPropertyChangedSignal("Text"):Connect(function()
    local q = string.lower(gSearch.Text); local th = themes[st.thIdx]
    for _,c in ipairs(pSearch:GetChildren()) do if c:IsA("TextButton") then c:Destroy() end end
    if q == "" then pSearch.Visible = false; for i,pg in ipairs(pages) do pg.Visible = (i == curTab) end; return end
    for _,pg in ipairs(pages) do pg.Visible = false end; pSearch.Visible = true; local y = 0
    for _,it in ipairs(allItems) do
        if string.find(string.lower(it.name), q) then
            local b = Instance.new("TextButton", pSearch); b.Size = UDim2.new(1,-8,0,40); b.Position = UDim2.new(0,0,0,y); b.BackgroundColor3 = th.card; b.TextColor3 = th.txt; b.Font = Enum.Font.GothamSemibold; b.TextSize = 13; b.Text = "   ⚡ "..it.name; b.TextXAlignment = Enum.TextXAlignment.Left; rnd(b, 9); strk(b, th.acc, 1.2)
            b.MouseButton1Click:Connect(it.fn); y += 46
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
notify("Apex Hub v5.0 • Конфиг: "..activeCfg)


-- === APEX HUB v5.1 ADDON (Freecam, AirWalk, FOV Zoom) ===
local fcOn, awOn, fovMode = false, false, 1
local fcPos, fcYaw, fcPitch = Vector3.zero, 0, 0
local awPart = Instance.new("Part")
awPart.Size = Vector3.new(12, 1, 12); awPart.Anchored = true; awPart.Transparency = 1; awPart.CanCollide = false; awPart.Parent = workspace

local bar = Instance.new("Frame", sg)
bar.Size = UDim2.new(0, 330, 0, 36); bar.Position = UDim2.new(0.5, -165, 0, 10)
bar.BackgroundColor3 = curTh.side; bar.Active = true; bar.Draggable = true; rnd(bar, 10); strk(bar, curTh.acc, 1.5)

local function mkMiniBtn(txt, x, w)
    local b = Instance.new("TextButton", bar); b.Size = UDim2.new(0, w, 0, 26); b.Position = UDim2.new(0, x, 0, 5)
    b.BackgroundColor3 = curTh.card; b.TextColor3 = curTh.txt; b.Font = Enum.Font.GothamBold; b.TextSize = 11; b.Text = txt; rnd(b, 7)
    return b
end

local bFc = mkMiniBtn("Freecam [C]: OFF", 6, 108)
local bAw = mkMiniBtn("AirWalk [V]: OFF", 119, 108)
local bFv = mkMiniBtn("FOV [Z]: 70", 232, 92)

local function togFreecam()
    fcOn = not fcOn
    bFc.Text = fcOn and "Freecam [C]: ON" or "Freecam [C]: OFF"
    bFc.BackgroundColor3 = fcOn and Color3.fromRGB(65, 135, 255) or curTh.card
    local r = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
    if fcOn and r then
        r.Anchored = true; cam.CameraType = Enum.CameraType.Scriptable; fcPos = cam.CFrame.Position
        local _, y, _ = cam.CFrame:ToEulerAnglesYXZ(); fcYaw = y; fcPitch = 0
    else
        if r then r.Anchored = false end
        cam.CameraType = Enum.CameraType.Custom
    end
end

local function togAirWalk()
    awOn = not awOn; awPart.CanCollide = awOn
    bAw.Text = awOn and "AirWalk [V]: ON" or "AirWalk [V]: OFF"
    bAw.BackgroundColor3 = awOn and Color3.fromRGB(45, 195, 125) or curTh.card
end

local function cycleFov()
    fovMode = (fovMode % 3) + 1
    local val = (fovMode == 1 and 70) or (fovMode == 2 and 110) or 25
    cam.FieldOfView = val; bFv.Text = "FOV [Z]: " .. val
end

bFc.MouseButton1Click:Connect(togFreecam); bAw.MouseButton1Click:Connect(togAirWalk); bFv.MouseButton1Click:Connect(cycleFov)

UIS.InputBegan:Connect(function(i, gp)
    if gp then return end
    if i.KeyCode == Enum.KeyCode.C then togFreecam()
    elseif i.KeyCode == Enum.KeyCode.V then togAirWalk()
    elseif i.KeyCode == Enum.KeyCode.Z then cycleFov() end
end)

UIS.InputChanged:Connect(function(i)
    if fcOn and i.UserInputType == Enum.UserInputType.MouseMovement then
        fcYaw = fcYaw - i.Delta.X * 0.004
        fcPitch = math.clamp(fcPitch - i.Delta.Y * 0.004, -1.5, 1.5)
    end
end)

RS.RenderStepped:Connect(function(dt)
    if fcOn then
        UIS.MouseBehavior = Enum.MouseBehavior.LockCurrentPosition
        local rot = CFrame.Angles(0, fcYaw, 0) * CFrame.Angles(fcPitch, 0, 0)
        local dir = Vector3.zero
        if UIS:IsKeyDown(Enum.KeyCode.W) then dir += rot.LookVector end
        if UIS:IsKeyDown(Enum.KeyCode.S) then dir -= rot.LookVector end
        if UIS:IsKeyDown(Enum.KeyCode.A) then dir -= rot.RightVector end
        if UIS:IsKeyDown(Enum.KeyCode.D) then dir += rot.RightVector end
        if UIS:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.yAxis end
        if UIS:IsKeyDown(Enum.KeyCode.LeftShift) then dir -= Vector3.yAxis end
        if dir.Magnitude > 0 then fcPos += dir.Unit * 75 * dt end
        cam.CFrame = CFrame.new(fcPos) * rot
    end
    if awOn then
        local r = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
        if r then
            local yOff = UIS:IsKeyDown(Enum.KeyCode.LeftShift) and -4.5 or -3.5
            awPart.CFrame = CFrame.new(r.Position.X, r.Position.Y + yOff, r.Position.Z)
        end
    end
end)
