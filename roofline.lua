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
