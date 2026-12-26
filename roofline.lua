regSearch("NoClip (Сквозь стены)", togNc); regSearch("Полёт (Fly)", togFl); regSearch("Бесконечный прыжок", togIj); regSearch("Click TP (Ctrl + ЛКМ)", togCtp)
regSearch("Мгновенное [E]", togIn); regSearch("Дальность [E] (Reach)", togRch); regSearch("ESP (Лут и Игроки)", togEs); regSearch("Ночное зрение (FullBright)", togFb)
regSearch("Стамина и Анти-урон", togGd); regSearch("Анти-АФК защита", togAf); regSearch("Сохранить точку", savePt); regSearch("Вернуться на точку", loadPt); regSearch("Сменить тему", function() st.thIdx = (st.thIdx % #themes) + 1; applyTheme() end)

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
    for _,p in ipairs(Plrs:GetPlayers()) do
        if p ~= lp and (string.find(string.lower(p.Name), q) or string.find(string.lower(p.DisplayName), q)) then
            local b = Instance.new("TextButton", pSearch); b.Size = UDim2.new(1,-24,0,38); b.Position = UDim2.new(0,12,0,y); b.BackgroundColor3 = th.btn; b.TextColor3 = th.acc; b.Font = Enum.Font.GothamBold; b.TextSize = 13; b.Text = "   ТП → "..p.DisplayName.." (@"..p.Name..")"; b.TextXAlignment = Enum.TextXAlignment.Left; rnd(b, 9)
            b.MouseButton1Click:Connect(function() local mR = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart"); local tR = p.Character and p.Character:FindFirstChild("HumanoidRootPart"); if mR and tR then mR.CFrame = tR.CFrame + Vector3.new(0,3,0); notify("ТП к "..p.Name) end end); y += 44
        end
    end
    pSearch.CanvasSize = UDim2.new(0,0,0,y)
end)

mouse.Button1Down:Connect(function() if st.ctp and UIS:IsKeyDown(Enum.KeyCode.LeftControl) and mouse.Target then local r = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart"); if r then r.CFrame = CFrame.new(mouse.Hit.Position + Vector3.new(0,3,0)) end end end)
UIS.JumpRequest:Connect(function() if st.infJ and lp.Character and lp.Character:FindFirstChildOfClass("Humanoid") then lp.Character:FindFirstChildOfClass("Humanoid"):ChangeState(Enum.HumanoidStateType.Jumping) end end)
lp.Idled:Connect(function() if st.afk then VU:CaptureController(); VU:ClickButton2(Vector2.new()) end end)
PPS.PromptButtonHoldBegan:Connect(function(p) if st.inst and fireproximityprompt then fireproximityprompt(p) end end)
workspace.DescendantAdded:Connect(function(o) if o:IsA("ProximityPrompt") then if st.inst then o.HoldDuration = 0 end if st.reach then o.MaxActivationDistance = 35 end end end)
UIS.InputBegan:Connect(function(i,gp) if not gp then if i.KeyCode==Enum.KeyCode.N then togNc() elseif i.KeyCode==Enum.KeyCode.F then togFl() elseif i.KeyCode==Enum.KeyCode.G then togMin() end end end)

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
        local d = Vector3.zero
        if UIS:IsKeyDown(Enum.KeyCode.W) then d += cam.CFrame.LookVector end if UIS:IsKeyDown(Enum.KeyCode.S) then d -= cam.CFrame.LookVector end if UIS:IsKeyDown(Enum.KeyCode.A) then d -= cam.CFrame.RightVector end if UIS:IsKeyDown(Enum.KeyCode.D) then d += cam.CFrame.RightVector end
        if UIS:IsKeyDown(Enum.KeyCode.Space) then d += Vector3.yAxis end if UIS:IsKeyDown(Enum.KeyCode.LeftShift) then d -= Vector3.yAxis end
        if d.Magnitude > 0 then d = d.Unit end; r.Velocity = Vector3.zero; r.CFrame = CFrame.new(r.Position + d*st.fSpd*dt, r.Position + d*st.fSpd*dt + cam.CFrame.LookVector)
    elseif st.wSpd > 0 then
        local m = Vector3.zero
        if UIS:IsKeyDown(Enum.KeyCode.W) then m += Vector3.new(cam.CFrame.LookVector.X,0,cam.CFrame.LookVector.Z) end if UIS:IsKeyDown(Enum.KeyCode.S) then m -= Vector3.new(cam.CFrame.LookVector.X,0,cam.CFrame.LookVector.Z) end
        if UIS:IsKeyDown(Enum.KeyCode.A) then m -= Vector3.new(cam.CFrame.RightVector.X,0,cam.CFrame.RightVector.Z) end if UIS:IsKeyDown(Enum.KeyCode.D) then m += Vector3.new(cam.CFrame.RightVector.X,0,cam.CFrame.RightVector.Z) end
        if m.Magnitude > 0 then r.CFrame = r.CFrame + (m.Unit * st.wSpd * dt) end
    end
end)
notify("Apex Hub v3.0 загружен!")
