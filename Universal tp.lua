-- Universal TP Lite+ v5
-- made by ws7volod
-- сворачивание FIX + выбор одного игрока FIX

local P=game:GetService("Players")
local U=game:GetService("UserInputService")
local R=game:GetService("RunService")
local T=game:GetService("TweenService")
local pl=P.LocalPlayer

local g=Instance.new("ScreenGui",pl.PlayerGui)
g.Name="UniversalTP"

local function C(x)
	local c=Instance.new("UICorner",x)
	c.CornerRadius=UDim.new(0,10)
end

local intro=Instance.new("Frame",g)
intro.Size=UDim2.new(0,220,0,90)
intro.Position=UDim2.new(.5,-110,.5,-45)
intro.BackgroundColor3=Color3.fromRGB(0,0,0)
intro.BackgroundTransparency=0.2
C(intro)
local grad=Instance.new("UIGradient",intro)
grad.Color=ColorSequence.new{
	ColorSequenceKeypoint.new(0,Color3.fromRGB(180,0,0)),
	ColorSequenceKeypoint.new(1,Color3.fromRGB(0,0,0))
}
grad.Rotation=45
local edge=Instance.new("UIStroke",intro)
edge.Color=Color3.fromRGB(255,0,0)
edge.Thickness=2

local it=Instance.new("TextLabel",intro)
it.Size=UDim2.new(1,0,1,0)
it.BackgroundTransparency=1
it.Text="Universal TP\nmade by ws7volod"
it.TextScaled=true
it.TextColor3=Color3.new(1,1,1)

T:Create(intro,TweenInfo.new(.5),{BackgroundTransparency=0}):Play()
task.wait(3)
T:Create(intro,TweenInfo.new(.5),{BackgroundTransparency=1}):Play()
task.wait(.5)
intro:Destroy()

local f=Instance.new("Frame",g)
f.Size=UDim2.new(0,300,0,305)
f.Position=UDim2.new(.5,-150,.5,-130)
f.BackgroundColor3=Color3.fromRGB(30,30,30)
f.Active=true
C(f)
-- ===== Smooth Animation =====

local oldSize = f.Size

f.Size = UDim2.new(0,0,0,0)

T:Create(
	f,
	TweenInfo.new(
		0.5,
		Enum.EasingStyle.Back,
		Enum.EasingDirection.Out
	),
	{
		Size = oldSize
	}
):Play()


local s=Instance.new("UIStroke",f)
s.Color=Color3.fromRGB(255,0,0)

local title=Instance.new("TextLabel",f)
title.Size=UDim2.new(1,-50,0,35)
title.Position=UDim2.new(0,40,0,0)
title.BackgroundTransparency=1
title.Text="Universal TP"
title.TextScaled=true
title.TextColor3=Color3.new(1,1,1)

local mini=Instance.new("TextButton",f)
mini.BackgroundColor3=Color3.fromRGB(0,0,0)
mini.TextColor3=Color3.new(1,1,1)

local stroke=Instance.new("UIStroke",mini)
stroke.Color=Color3.fromRGB(255,0,0)
stroke.Thickness=2
mini.Size=UDim2.new(0,30,0,30)
mini.Position=UDim2.new(0,5,0,3)
mini.Text="-"
mini.BackgroundColor3=Color3.fromRGB(0,0,0)
mini.TextColor3=Color3.new(1,1,1)

local a=Instance.new("UIStroke",mini)
a.Color=Color3.fromRGB(255,0,0)
a.Thickness=2

local close=Instance.new("TextButton",f)
close.Size=UDim2.new(0,30,0,30)
close.Position=UDim2.new(1,-35,0,3)
close.Text="X"
close.BackgroundColor3=Color3.fromRGB(180,0,0)
close.TextColor3=Color3.new(1,1,1)

local list=Instance.new("ScrollingFrame",f)
list.Position=UDim2.new(0,10,0,40)
list.Size=UDim2.new(1,-20,0,110)
Instance.new("UIListLayout",list)

local tp=Instance.new("TextButton",f)
tp.BackgroundColor3=Color3.fromRGB(0,0,0)
tp.TextColor3=Color3.new(1,1,1)

local stroke=Instance.new("UIStroke",tp)
stroke.Color=Color3.fromRGB(255,0,0)
stroke.Thickness=2
tp.Position=UDim2.new(0,50,0,165)
tp.Size=UDim2.new(1,-100,0,35)
tp.Text="Teleport"
tp.BackgroundColor3=Color3.fromRGB(0,0,0)
tp.TextColor3=Color3.new(1,1,1)

local a=Instance.new("UIStroke",tp)
a.Color=Color3.fromRGB(255,0,0)
a.Thickness=2

local nc=Instance.new("TextButton",f)
nc.BackgroundColor3=Color3.fromRGB(0,0,0)
nc.TextColor3=Color3.new(1,1,1)

local stroke=Instance.new("UIStroke",nc)
stroke.Color=Color3.fromRGB(255,0,0)
stroke.Thickness=2
nc.Position=UDim2.new(0,50,0,210)
nc.Size=UDim2.new(1,-100,0,35)
nc.Text="No Clip: OFF"
nc.BackgroundColor3=Color3.fromRGB(0,0,0)
nc.TextColor3=Color3.new(1,1,1)

local a=Instance.new("UIStroke",nc)
a.Color=Color3.fromRGB(255,0,0)
a.Thickness=2
local sp=Instance.new("TextButton",f)
sp.BackgroundColor3=Color3.fromRGB(0,0,0)
sp.TextColor3=Color3.new(1,1,1)

local stroke=Instance.new("UIStroke",sp)
stroke.Color=Color3.fromRGB(255,0,0)
stroke.Thickness=2
sp.Position=UDim2.new(0,50,0,255)
sp.Size=UDim2.new(1,-100,0,35)
sp.Text="Speed: OFF"
sp.BackgroundColor3=Color3.fromRGB(0,0,0)
sp.TextColor3=Color3.new(1,1,1)

local a=Instance.new("UIStroke",sp)
a.Color=Color3.fromRGB(255,0,0)
a.Thickness=2
-- ===== Button Animation =====

local function animateButton(b)

	local normalSize=b.Size

	b.MouseEnter:Connect(function()
		T:Create(
			b,
			TweenInfo.new(
				0.15,
				Enum.EasingStyle.Quad,
				Enum.EasingDirection.Out
			),
			{
				Size=UDim2.new(
					normalSize.X.Scale,
					normalSize.X.Offset+8,
					normalSize.Y.Scale,
					normalSize.Y.Offset
				)
			}
		):Play()
	end)


	b.MouseLeave:Connect(function()
		T:Create(
			b,
			TweenInfo.new(
				0.15,
				Enum.EasingStyle.Quad,
				Enum.EasingDirection.Out
			),
			{
				Size=normalSize
			}
		):Play()
	end)

end


animateButton(tp)
animateButton(nc)
animateButton(mini)
animateButton(close)

local selected=nil
local noclip=false
local small=false
local speed=false
local savedSpeed=nil
local addSpeed=10
local oldCollision={}

local function refresh()
	for _,v in pairs(list:GetChildren())do
		if v:IsA("TextButton")then
			v:Destroy()
		end
	end

	for _,p in pairs(P:GetPlayers())do
		if p~=pl then

			local b=Instance.new("TextButton",list)
			b.Size=UDim2.new(1,0,0,25)
			b.Text=p.Name
b.TextColor3=Color3.new(1,1,1)
b.TextStrokeTransparency=0.8
b.Font=Enum.Font.GothamBold
b.AutoButtonColor=false
			b.BackgroundColor3=Color3.fromRGB(170,0,0)

			b.MouseButton1Click:Connect(function()
				selected=p

				for _,x in pairs(list:GetChildren())do
	if x:IsA("TextButton")then

		T:Create(
			x,
			TweenInfo.new(.2),
			{
				BackgroundColor3=Color3.fromRGB(45,45,45)
			}
		):Play()

		local st=x:FindFirstChild("SelectStroke")

		if st then
			T:Create(
				st,
				TweenInfo.new(.15),
				{
					Transparency=1
				}
			):Play()
		end
	end
end

				T:Create(
	b,
	TweenInfo.new(.2,Enum.EasingStyle.Quad),
	{
		BackgroundColor3=Color3.fromRGB(120,0,0)
	}
):Play()

local st=b:FindFirstChild("SelectStroke")

if not st then
	st=Instance.new("UIStroke")
	st.Name="SelectStroke"
	st.Parent=b
end

st.Color=Color3.fromRGB(255,0,0)
st.Thickness=2

T:Create(
	st,
	TweenInfo.new(.2),
	{
		Transparency=0
	}
):Play()
			end)
		end
	end
end

refresh()
P.PlayerAdded:Connect(refresh)
P.PlayerRemoving:Connect(refresh)

tp.MouseButton1Click:Connect(function()
	if selected and selected.Character and pl.Character then
		local a=pl.Character:FindFirstChild("HumanoidRootPart")
		local b=selected.Character:FindFirstChild("HumanoidRootPart")

		if a and b then
			a.CFrame=b.CFrame*CFrame.new(0,0,3)
		end
	end
end)

nc.MouseButton1Click:Connect(function()

	noclip=not noclip
	nc.Text=noclip and "No Clip: ON" or "No Clip: OFF"

	if noclip and pl.Character then

		oldCollision={}

		for _,v in pairs(pl.Character:GetDescendants())do
			if v:IsA("BasePart")then
				oldCollision[v]=v.CanCollide
				v.CanCollide=false
			end
		end

	else

		for part,state in pairs(oldCollision)do
			if part and part.Parent then
				part.CanCollide=state
			end
		end

	end

end)

mini.MouseButton1Click:Connect(function()
	small=not small

	if small then

		list.Visible=false
		tp.Visible=false
		nc.Visible=false
		close.Visible=false
sp.Visible=false

		title.Position=UDim2.new(0,38,0,5)
		title.Size=UDim2.new(1,-45,0,35)

		mini.Position=UDim2.new(0,5,0,7)
		mini.Text="+"

		T:Create(f,TweenInfo.new(.35,Enum.EasingStyle.Quad),{
			Size=UDim2.new(0,210,0,45)
		}):Play()

	else

		title.Position=UDim2.new(0,40,0,0)mini.Position=UDim2.new(0,5,0,3)
		mini.Text="-"

		T:Create(f,TweenInfo.new(.35,Enum.EasingStyle.Quad),{
			Size=UDim2.new(0,300,0,305)
		}):Play()

		list.Visible=true
		tp.Visible=true
		nc.Visible=true
sp.Visible=true
		close.Visible=true
	end
end)

close.MouseButton1Click:Connect(function()
	g:Destroy()
end)
sp.MouseButton1Click:Connect(function()
sp.MouseButton1Click:Connect(function()

	speed=not speed

	local hum=pl.Character and pl.Character:FindFirstChildOfClass("Humanoid")
	if not hum then return end

	if speed then

		savedSpeed=hum.WalkSpeed
		hum.WalkSpeed=savedSpeed+addSpeed

		sp.Text="Speed: ON"

	else

		if savedSpeed then
			hum.WalkSpeed=savedSpeed
		end

		sp.Text="Speed: OFF"

	end

end)
	

end)

local drag=false
local start,pos

f.InputBegan:Connect(function(i)
	if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
		drag=true
		start=i.Position
		pos=f.Position
	end
end)

U.InputChanged:Connect(function(i)
	if drag then
		local d=i.Position-start
		f.Position=UDim2.new(pos.X.Scale,pos.X.Offset+d.X,pos.Y.Scale,pos.Y.Offset+d.Y)
	end
end)

U.InputEnded:Connect(function()
	drag=false
end)
pl.CharacterAdded:Connect(function(char)

	local hum=char:WaitForChild("Humanoid")

	if speed then
		hum.WalkSpeed=fastSpeed
	else
		hum.WalkSpeed=normalSpeed
	end

end)
