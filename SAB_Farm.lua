local ev="v45"local uj=game:GetService("Players")local O=uj.LocalPlayer or uj.PlayerAdded:Wait()local function mS(Gg)
pcall(function()game:GetService("StarterGui"):SetCore("SendNotification",{Title="Churn "..ev,Text=Gg,Duration=6})
end)end mS("Starting")local function Gh()local aq=game:GetService("ReplicatedStorage")local aw=game:GetService("Workspace")
local uk=game:GetService("UserInputService")local aB=(type(getgenv)=="function"and getgenv())or _G if type(aB.SAB_KILL)=="function"then pcall(aB.SAB_KILL)end
local H=(type(tick)=="function")and tick or os.clock local mT=(function()local Gi,Gj=pcall(function()return game:GetService("VirtualUser")end)return Gi and Gj or nil end)()
local y={Targets={applepie=true},Collect=true,Every=60,SellJunk=true,NoWax=false,WaxOk=nil,MainAccount="o_oFlame3",
Crates=true,CrateTicks={},Rejoin=true,AutoStart=true,AutoRoll=false,ARrules="",ARstop="",Confirm=0.35,BuyGap=1.2,PlaceTries=3,PadDwell=0.7,
PetBuy=false,PetWish=false,Pets={},AutoFuse=false,AutoBuild=false,Teams=false,TeamNormal="",TeamFull="",TeamGlaze="",TeamWax="",GlazeLead=45,
DreamAllHuge=true,HugeFirst=true,Lite=false,HideHud=false,NoRender=false,FpsCap=0,RenderBlack=true,NcHook=aB.SAB_NCHOOK==true,
FarmSpeed=0.1,Calm=false,HideBases=false,HideMine=false,MemLimit=1250,Help=false,HelpGuild=false,GuildXpBuy=false,
Campfire=true,Ghost=false,GhostHelps=false,Quests=true,AutoIndex=false,Best=0,BestCrate=false,Shower=true,SnapGlaze=true,
}local j={alive=true,running=false,busy=false,busyText="",holding=false,bought=0,placed=0,collected=0,sold=0,rolls=0,gifts=0,
placeFails=0,cashFails=0,sellFails=0,capHit=false,capMsg="",uiErrs=0,lastBuyAt=0,lastCollect=0,noCashUntil=0,
matchSince=nil,boot=H(),plot=nil,reason="starting",level="wait",lastCarryDesc="",padSearchAt=-100,padPart=nil,padCands={},manualPad=nil,
sellSpot=nil,sellSearchAt=-100,noSellSpot=false,catAt=0,crates=0,crateFails=0,tapWay=nil,capAt=0,carrySrc=nil,carryBlind=0,attrStale=0,
config="default",autoload=nil,selfPath=nil,rejoining=false,winPos=nil,togPos=nil,hidden=false,winSize="Normal",
}local am={name=nil,rar=nil,at=H(),seq=0,init=nil,initAt=0,gift=nil,giftAt=0}local M={rec={rules={}},replaying=false,busy=false,msg="",lastCheck=0}
local A={on=false,waiting=false,data=nil,at=0,title="crate",lastFail=0,rolled=nil,rolledAt=0,prompt=nil,summonFails=0,ignoreUntil=0,scanAt=0,
ours=false,byYou=false,openedAt=0,win=nil}local D,J,o,F,N,P,Q={},{},{},{},{},{},{}local E,ac={},{}local mU={}
local mV,f0,f1,f2={},{},{},{}local function aA(ul)mV[#mV+1]=ul return ul end local function ar(Gk)task.wait(Gk)
if not j.alive then error(mU,0)end end local function K(iM)iM=os.date("%H:%M:%S").." "..tostring(iM)table.insert(f0,1,iM)
if#f0>6 then table.remove(f0)end j.logN=(j.logN or 0)+1 f1[#f1+1]=iM if#f1>80 then table.remove(f1,1)end end local function b3(um)
if type(um)~="string"then return""end return(um:lower():gsub("[^%w]",""))end local function aa(Gl)local uo=b3(Gl)
local mW=uo:gsub("butter$","")if mW==""then mW=uo end return mW end local function a0(mX)if type(mX)~="string"then return false end
local mY=aa(mX)if mY==""then return false end if E.isLimited and E.isLimited(mX)then return E.limitedHere()end
if E.want then return E.want(mY)end return y.Targets[mY]==true end local function Gm(f3)f3=f3:lower()return f3:find("squishy",1,true)~=nil or f3:match("butter$")~=nil or f3:match("butter[^%a]")~=nil
end local f4={"","K","M","B","T","Qa","Qi","Sx","Sp","Oc","No","Dc"}local function aR(f5)if type(f5)~="number"then return"?"end
local iN=1 while math.abs(f5)>=1000 and iN<#f4 do f5=f5/1000 iN=iN+1 end local Gn=string.format("%.2f",f5):gsub("%.?0+$","")
return Gn..f4[iN]end local function Go(up)if type(up)~="string"then return nil end local Gp,f6=up:gsub(",",""):match("([%d%.]+)%s*(%a*)")
local mZ=tonumber(Gp)if not mZ then return nil end if f6==""then return mZ end local Gq={qd="qa",qn="qi"}f6=Gq[f6:lower()]or f6
for Gr,Gs in ipairs(f4)do if Gs:lower()==f6:lower()then return mZ*1000^(Gr-1)end end return nil end local function bs()
local m0=O:FindFirstChild("MoneyValue")if m0 and type(m0 .Value)=="number"then return m0 .Value end local uq=O:GetAttribute("BoardValueMoney")
if type(uq)=="number"then return uq end local ur=O:FindFirstChild("leaderstats")if ur then for UA,Gt in ipairs({"Cash","Money","Coins"})do
local m1=ur:FindFirstChild(Gt)if m1 and type(m1 .Value)=="number"then return m1 .Value end end end end local function iO(Gu)
local m2=Gu:GetFullName()if j.plot then local m3=j.plot:GetFullName()if m2:sub(1,#m3)==m3 then return m2:sub(#m3+2)end
end return m2 end local function aG()local iP=O.Character if iP and iP:FindFirstChild("HumanoidRootPart")then
local us=iP:FindFirstChildOfClass("Humanoid")if us and us.Health>0 then return iP end end end local function dn()
local m4=aw:FindFirstChild("Plots")if not m4 then return nil end local function ut(Gv)local uu=Gv:FindFirstChild("Plate")
return uu~=nil and uu:FindFirstChild("EditStackAttachment",true)~=nil end local uv=O:GetAttribute("PlotNumber")
if uv~=nil then local m5=m4:FindFirstChild(tostring(uv))if m5 and ut(m5)then return m5 end end for UB,uw in ipairs(m4:GetChildren())do
if ut(uw)then return uw end end end local function f7(ux)local cB=ux and ux.Parent for UC=1,6 do if not cB then return nil end
if cB:IsA("BasePart")then return cB end if cB:IsA("Model")then return cB.PrimaryPart or cB:FindFirstChildWhichIsA("BasePart",true)end
cB=cB.Parent end end local function uy(uz)local m6=uz.Parent if m6 and m6:IsA("Attachment")then return m6 .WorldPosition end
local uA=f7(uz)return uA and uA.Position end local function uB()local ew=j.plot and j.plot:FindFirstChild("Plate")
if not ew then return nil end if ew:IsA("BasePart")then return ew.Position end if ew:IsA("Model")then return ew:GetPivot().Position end
local uC=ew:FindFirstChildWhichIsA("BasePart",true)return uC and uC.Position end local function uD()local m7={}
local uE=j.plot and j.plot:FindFirstChild("WaxStations")if uE then for UD,Gw in ipairs(uE:GetChildren())do local uF=Gw:FindFirstChild("SquishyPlaceHolder")
local m8=uF and uF:FindFirstChild("PlacePrompt")if m8 and m8:IsA("ProximityPrompt")then m7[#m7+1]=m8 end end end
return m7 end local function f8()local uG,m9=uD(),0 for UE,Gx in ipairs(uG)do if Gx.Enabled then m9=m9+1 end end
local m_=#uG local na=O:GetAttribute("WaxStations")if type(na)=="number"and na>m_ then m_=na end return m9,m_
end local function Gy()local uH=aG()local uI=uH and uH.HumanoidRootPart.Position local nb,uJ for UF,nc in ipairs(uD())do
if nc.Enabled then local uK=uy(nc)local uL=(uK and uI)and(uK-uI).Magnitude or 1e9 if not nb or uL<uJ then nb,uJ=nc,uL end
end end return nb end local function iQ()local iR=j.plot and j.plot:FindFirstChild("RolledSquishyPlaceHolder")
if not iR then return nil end local uM=iR:FindFirstChild("BuyPromptAttachment")local iS=(uM and uM:FindFirstChild("BuyPrompt"))or iR:FindFirstChild("BuyPrompt",true)
if iS and iS:IsA("ProximityPrompt")and iS:IsDescendantOf(iR)then return iS end end local uN={"Common","Rare","Epic","Legendary","Mythic","Celestial","Divine","Dream","Sugar Rush","Picnic"}
local Gz={["Sugar Rush"]={"CherryButter","StrawberryCrepeButter","CreamPuffButter","CheesecakeButter","TiramisuButter"},
["Picnic"]={"CantaloupeButter","CinnamonRollButter","StrawberryShortcakeButter","BreakfastButter","ApplePieButter"},
}local ay={order={},price={},dirty=false}local W={seen={},at=0,boxes={},built=0}local ab={rar={},pretty={},members={},rarOrder={},n=0,at=0}
local nd="SAB_order.txt"local function iT()if not ay.dirty or type(writefile)~="function"then return end local a7={}
for GA,GB in pairs(ay.price)do a7[#a7+1]="P|"..GA.."|"..string.format("%.0f",GB)end for GC,GD in pairs(ay.order)do a7[#a7+1]="O|"..GC.."|"..table.concat(GD,",")end
if A.learned and A.enc then a7[#a7+1]="M|mode|"..tostring(A.learned.mode or"")for GE,iU in ipairs(A.learned.seq)do
local uO={}for uP=1,iU.n do uO[uP]=A.enc(iU.args[uP])end a7[#a7+1]=("A|%d|%s|%d|%s"):format(GE,iU.m,iU.n,table.concat(uO,";"))
end end local function ne(GF,GG,iV)local uQ={}for uR=1,iV.n do uQ[uR]=A.enc(iV.args[uR])end a7[#a7+1]=("R|%d|%s|%s|%d|%s"):format(GG,GF,iV.m,iV.n,table.concat(uQ,";"))
end if A.enc then for GH,GI in ipairs(M.rec.rules)do ne("rules",GH,GI)end if M.rec.on then ne("on",0,M.rec.on)end
if M.rec.off then ne("off",0,M.rec.off)end end for UG,f9 in pairs(W.seen)do a7[#a7+1]=("K|%s|%s|%s|%s"):format(f9 .name,f9 .title or"",f9 .rar or"",f9 .price and string.format("%.0f",f9 .price)or"")
end if pcall(writefile,nd,table.concat(a7,"\n"))then ay.dirty=false end end local function GJ()if type(isfile)~="function"or type(readfile)~="function"then return end
local GK,GL=pcall(isfile,nd)if not(GK and GL)then return end local GM,uS=pcall(readfile,nd)if not(GM and type(uS)=="string")then return end
for GN in uS:gmatch("[^\n]+")do local ex,ey,b4=GN:match("^(%a)|([^|]+)|(.*)$")if ex=="P"then ay.price[ey]=tonumber(b4)
elseif ex=="M"then A.loadMode=(b4~=""and b4~="nil")and b4 or nil elseif ex=="A"and A.dec then local uT=tonumber(ey)
local uU,iW,GO=b4:match("^([^|]+)|(%d+)|(.*)$")if uT and uU then iW=tonumber(iW)local uV,iX={},0 for GP in(GO..";"):gmatch("([^;]*);")do
iX=iX+1 if iX<=iW then uV[iX]=A.dec(GP)end end A.loadSeq=A.loadSeq or{}A.loadSeq[uT]={m=uU,n=iW,args=uV}end elseif ex=="R"and A.dec then
local uW=tonumber(ey)local iY,GQ,iZ,GR=b4:match("^([^|]+)|([^|]+)|(%d+)|(.*)$")if uW and iY then iZ=tonumber(iZ)
local uX,i0={},0 for GS in(GR..";"):gmatch("([^;]*);")do i0=i0+1 if i0<=iZ then uX[i0]=A.dec(GS)end end local nf={m=GQ,n=iZ,args=uX}
if iY=="rules"then M.rec.rules[uW]=nf elseif iY=="on"then M.rec.on=nf elseif iY=="off"then M.rec.off=nf end end
elseif ex=="K"then local uY,uZ,GT=b4:match("^([^|]*)|([^|]*)|(.*)$")W.seen[W.key(ey)]={name=ey,title=uY~=""and uY or nil,
rar=uZ~=""and uZ or nil,price=tonumber(GT)}elseif ex=="O"and b4~=""then local i1={}for GU in b4:gmatch("[^,]+")do i1[#i1+1]=GU end
if#i1>0 then ay.order[ey]=i1 end end end end local function GV(i2)if type(i2)~="table"then return end local dp,u0=i2 .rarity,i2 .contents
if type(dp)~="string"or dp==""or type(u0)~="table"then return end local f_={}for UH,i3 in ipairs(u0)do if type(i3)=="table"and type(i3 .butter)=="string"then
f_[#f_+1]={n=i3 .butter,ch=tonumber(i3 .chance)or 0}end end if#f_==0 then return end table.sort(f_,function(GW,GX)return GW.ch>GX.ch end)
local ga,gb={},false for GY,GZ in ipairs(f_)do ga[GY]=GZ.n end local ng=ay.order[dp]if not ng or#ng~=#ga then gb=true end
if not gb then for u1=1,#ga do if ng[u1]~=ga[u1]then gb=true break end end end ay.order[dp]=ga local nh=tonumber(i2 .price)
if nh and ay.price[dp]~=nh then ay.price[dp]=nh gb=true end if gb then ay.dirty=true ab.at=0 K("learned the "..dp.." order from its crate")
end end local function ez(G0,G1)local G2=G0:FindFirstChild(G1,true)local G3,ni=pcall(function()return G2 .Text end)
return(G3 and type(ni)=="string"and ni~="")and ni or nil end local function ax(u2)return ab.pretty[u2]or u2 end
W.base={{"SnackCrate","Snack Crate","Common"},{"BerryCrate","Berry Crate","Rare"},{"BakeryCrate","Bakery Crate","Epic"},{"GourmetCrate","Gourmet Crate","Legendary"},
{"RoyalCrate","Royal Crate","Mythic"},{"CelestialCrate","Celestial Crate","Celestial"},{"DivineCrate","Divine Crate","Divine"},{"DreamCrate","Dream Crate","Dream"},
{"SugarRushCrate","Sugar Rush Crate","Sugar Rush"},{"PicnicCrate","Picnic Crate","Picnic"}}function W.key(G4)return b3(G4 or"")end
function W.learn(b5)if type(b5)~="table"or type(b5 .name)~="string"then return end local nj=W.key(b5 .name)local b6=W.seen[nj]or{}
local G5=(W.seen[nj]==nil)or(tonumber(b5 .price)and b6 .price~=tonumber(b5 .price))b6 .name,b6 .title=b5 .name,b5 .title or b6 .title
b6 .rar,b6 .price=b5 .rarity or b6 .rar,tonumber(b5 .price)or b6 .price W.seen[nj]=b6 if G5 then W.at,ay.dirty=H(),true end
end function W.wanted(u3)if u3==nil then return false end local nk=W.key(u3)return y.CrateTicks[nk]==true or(y.BestCrate and E.bestCrate~=nil and(nk==E.bestCrate or nk==E.bestCrateTitle))
end function W.list()local eA={}for G6,i4 in ipairs(W.base)do eA[W.key(i4[1])]={name=i4[1],title=i4[2],rar=i4[3],i=G6}end
for UI,gc in ipairs(ab.rarOrder)do local u4=false for UJ,G7 in pairs(eA)do if G7 .rar==gc then u4=true break end end
if not u4 and gc~="?"then local u5=gc:gsub("[^%w]","").."Crate"eA[W.key(u5)]={name=u5,title=gc.." Crate",rar=gc,i=50,guess=true}
end end for u6,i5 in pairs(W.seen)do local bK=eA[u6]or{i=100}bK.name,bK.title,bK.rar=i5 .name or bK.name,i5 .title or bK.title,i5 .rar or bK.rar
bK.price,bK.guess=i5 .price or bK.price,nil eA[u6]=bK end local gd,i6={},{}for G8,G9 in ipairs(uN)do gd[G9]=G8 end
for G_,u7 in ipairs(ab.rarOrder)do gd[u7]=gd[u7]or(20+G_)end for Ha,ge in pairs(eA)do ge.k=Ha ge.price=ge.price or ay.price[ge.rar or""]
i6[#i6+1]=ge end table.sort(i6,function(dq,dr)if dq.price and dr.price and dq.price~=dr.price then return dq.price<dr.price end
local u8,u9=gd[dq.rar or""]or 99,gd[dr.rar or""]or 99 if u8~=u9 then return u8<u9 end if(dq.i or 100)~=(dr.i or 100)then return(dq.i or 100)<(dr.i or 100)end
return dq.k<dr.k end)return i6 end local function Hb()local u_=aq:FindFirstChild("Assets")local va=u_ and u_:FindFirstChild("Squishies")
if not va then return false end local nl,vb,eB={},{},{}local i7=0 for UK,i8 in ipairs(va:GetChildren())do local gf=aa(i8 .Name)
if gf~=""and not nl[gf]then local i9=ez(i8,"RarityText")or"?"nl[gf]=i9 vb[gf]=ez(i8,"NameText")or i8 .Name eB[i9]=eB[i9]or{}
table.insert(eB[i9],gf)i7=i7+1 end end if i7==0 then return false end for vc,Hc in pairs(eB)do local vd=ay.order[vc]or Gz[vc]
local nm={}if vd then for Hd,He in ipairs(vd)do nm[aa(He)]=Hd end end table.sort(Hc,function(ve,vf)local nn,no=nm[ve],nm[vf]
if nn and no then return nn<no end if nn then return true end if no then return false end return ax(ve)<ax(vf)
end)end local np={}for Hf,Hg in ipairs(uN)do np[Hg]=Hf end local i_,ds={},{}for Hh in pairs(eB)do i_[#i_+1]=Hh end
pcall(function()for Hi,Hj in ipairs(require(aq.Modules.SquishyRNG).Keys)do ds[Hj]=Hi end end)table.sort(i_,function(eC,eD)
if ds[eC]and ds[eD]and ds[eC]~=ds[eD]then return ds[eC]<ds[eD]end local nq,nr=ay.price[eC],ay.price[eD]if nq and nr and nq~=nr then return nq<nr end
local ns,nt=np[eC],np[eD]if ns and nt then return ns<nt end if ns then return true end if nt then return false end
return eC<eD end)ab.rar,ab.pretty,ab.members,ab.rarOrder,ab.n,ab.at=nl,vb,eB,i_,i7,H()return true end local function gg()
if ab.at==0 or(H()-ab.at)>120 then pcall(Hb)end return ab.n>0 end local function Hk(Hl)local vg=aa(Hl)return ab.rar[vg]or(am.name and aa(am.name)==vg and am.rar)or"?"
end local function Hm()local ja={}local Hn=((y.Best or 0)>0 and next(E.best or{}))and E.best or y.Targets for Ho,Hp in pairs(Hn)do if Hp then ja[#ja+1]=ax(Ho)end end
table.sort(ja)return ja end local aH={dir="SAB",cfg="SAB/configs",auto="SAB/autoload_"..O.Name..".txt",autoOld="SAB/autoload.txt",
exec="autoexec/SAB_autoload.lua"}local function vi()return type(writefile)=="function"and type(readfile)=="function"and type(isfile)=="function"end
local function jb(vj)if type(makefolder)~="function"then return end local Hq,Hr=pcall(isfolder,vj)if not(Hq and Hr)then pcall(makefolder,vj)end
end local function gh(vk)if type(isfile)~="function"or type(readfile)~="function"then return nil end local Hs,Ht=pcall(isfile,vk)
if not(Hs and Ht)then return nil end local Hu,Hv=pcall(readfile,vk)return Hu and Hv or nil end local function jc(Hw,Hx)
if type(writefile)~="function"then return false end return(pcall(writefile,Hw,Hx))end local function vl(Hy)local gi={}
if type(listfiles)~="function"then return gi end local Hz,vm=pcall(listfiles,Hy)if not Hz or type(vm)~="table"then return gi end
for UL,HA in ipairs(vm)do gi[#gi+1]=tostring(HA)end return gi end local function vn()local jd={}for UM,HB in ipairs(vl(aH.cfg))do
local vo=HB:match("([^/\\]+)%.txt$")if vo then jd[#jd+1]=vo end end table.sort(jd)return jd end local function HC()
local ak={"V|1"}ak[#ak+1]="N|Every|"..tostring(y.Every)ak[#ak+1]="N|GlazeLead|"..tostring(y.GlazeLead)ak[#ak+1]="N|FpsCap|"..tostring(y.FpsCap)
ak[#ak+1]="N|MemLimit|"..tostring(y.MemLimit)ak[#ak+1]="N|Best|"..tostring(y.Best or 0)for UN,vp in ipairs({"TeamNormal","TeamFull","TeamGlaze","TeamWax"})do ak[#ak+1]="S|"..vp.."|"..y[vp]end
do local je={}for HD,jf in pairs(y.Pets)do local vq=(jf.b and"b"or"")..(jf.g and"g"or"")..(jf.w and"w"or"")..(tonumber(jf.f)==-1 and"k"or"")
if vq~=""then je[#je+1]=HD.."|"..vq end end table.sort(je)ak[#ak+1]="P|-"for UO,HE in ipairs(je)do ak[#ak+1]="P|"..HE end
end for UP,vr in ipairs({"Collect","SellJunk","Crates","Rejoin","AutoStart","AutoRoll","PetBuy","PetWish","Teams","Lite","HideHud","NoRender","AutoFuse","AutoBuild","Help","HelpGuild","GuildXpBuy","Campfire","Ghost","GhostHelps","Quests","HideBases","HideMine","AutoIndex","BestCrate","Shower","Calm","SnapGlaze"})do
ak[#ak+1]="B|"..vr.."|"..(y[vr]and"1"or"0")end local nu=O:GetAttribute("AutoRollRules")if type(nu)=="string"and nu~=""then y.ARrules,y.ARstop=nu,tostring(O:GetAttribute("AutoRollStop")or"")end
if y.ARrules~=""then ak[#ak+1]="S|rules|"..y.ARrules ak[#ak+1]="S|stop|"..y.ARstop end ak[#ak+1]="S|WinSize|"..j.winSize
if j.winPos then ak[#ak+1]=("W|%d|%d"):format(j.winPos[1],j.winPos[2])end if j.togPos then ak[#ak+1]=("G|%d|%d"):format(j.togPos[1],j.togPos[2])end
for UQ,nv in ipairs({{"T",y.Targets},{"K",y.CrateTicks}})do local jg={}for HF,HG in pairs(nv[2])do if HG then jg[#jg+1]=HF end end
table.sort(jg)ak[#ak+1]=nv[1].."|-"for UR,HH in ipairs(jg)do ak[#ak+1]=nv[1].."|"..HH end end return table.concat(ak,"\n")
end local function HI(jh)if type(jh)~="string"or jh==""then return false end local vs,vt,vu,vv,gj={},false,{},false,nil
local vx=not jh:find("S|WinSize|",1,true)for HJ in jh:gmatch("[^\n]+")do local a1,ao,aD=HJ:match("^(%a)|([^|]*)|?(.*)$")
if a1=="N"and ao=="Every"then local nw=tonumber(aD)if nw and nw>=1 then y.Every=math.floor(nw)end elseif a1=="N"and(ao=="FpsCap"or ao=="MemLimit")then
local nx=tonumber(aD)if nx and nx>=0 then y[ao]=math.floor(nx)end elseif a1=="N"and ao=="Best"then local ji=tonumber(aD)
if ji and ji>=0 and ji<=4 then y.Best=math.floor(ji)end elseif a1=="N"and ao=="GlazeLead"then local jj=tonumber(aD)
if jj and jj>=5 and jj<=600 then y.GlazeLead=math.floor(jj)end elseif a1=="S"and(ao=="TeamNormal"or ao=="TeamFull"or ao=="TeamGlaze"or ao=="TeamWax")then
y[ao]=aD elseif a1=="P"and ao~=""then if not gj then gj={}end if ao~="-"and aD~=""then gj[ao]={b=aD:find("b",1,true)and true or nil,g=aD:find("g",1,true)and true or nil,
w=aD:find("w",1,true)and true or nil,f=aD:find("k",1,true)and-1 or nil}end elseif a1=="B"then if y[ao]~=nil then y[ao]=(aD=="1")end
elseif a1=="S"and ao=="WinSize"then if aD=="Compact"or aD=="Normal"or aD=="Large"then j.winSize=aD end elseif a1=="S"and ao=="rules"then
y.ARrules=aD elseif a1=="S"and ao=="stop"then y.ARstop=aD elseif a1=="W"and not vx then j.winPos={tonumber(ao)or 10,tonumber(aD)or 44}
elseif a1=="G"and not vx then j.togPos={tonumber(ao)or 10,tonumber(aD)or 300}elseif a1=="T"and ao~=""then if ao~="-"then vs[ao]=true end
vt=true elseif a1=="K"and ao~=""then if ao~="-"then vu[ao]=true end vv=true end end if vt then y.Targets=vs end
if vv then y.CrateTicks=vu end if gj then y.Pets=gj end return true end local function eE(eF)if not vi()then return false,"this executor cannot write files"end
eF=(eF or"default"):gsub("[^%w_%- ]",""):gsub("^%s+",""):gsub("%s+$","")if eF==""then return false,"give the config a name"end
jb(aH.dir)jb(aH.cfg)if not jc(aH.cfg.."/"..eF..".txt",HC())then return false,"could not write the file"end j.config=eF
return true,eF end local function ny(jk)local vy=gh(aH.cfg.."/"..jk..".txt")if not vy then return false,"no config called "..tostring(jk)end
if not HI(vy)then return false,"that config looks empty"end j.config=jk return true,jk end local function nz(vz)
jb(aH.dir)jc(aH.auto,vz or"")j.autoload=vz end local function HK()if j.selfPath then return j.selfPath end local jl
for US,HL in ipairs({"","scripts","Scripts","Delta","Delta/Scripts",aH.dir})do for UT,vA in ipairs(vl(HL))do local nA=vA:lower()
if nA:sub(-4)==".lua"and(nA:find("sab_farm",1,true)or nA:find("sab farm",1,true))then jl=jl or vA end end end
j.selfPath=jl return jl end aH.stub=[[
-- SAB autoloader v2: loads the newest SAB farm from GitHub on every join (a saved copy if GitHub is down).
task.spawn(function()
    task.wait(6)
    local G = (type(getgenv) == "function" and getgenv()) or _G
    if type(G.SAB) == "table" and type(G.SAB.S) == "table" and G.SAB.S.alive then return end -- already running
    local url, cache, src = "https://raw.githubusercontent.com/FlamingClaw/sab-farm/main/SAB_Farm.lua", "SAB/SAB_Farm_cache.lua", nil
    for _ = 1, 3 do
        local ok, s = pcall(function() return game:HttpGet(url .. "?t=" .. tostring(tick())) end)
        if ok and type(s) == "string" and #s > 1000 and s:find("SAB_KILL", 1, true) then src = s break end
        task.wait(3)
    end
    if src then
        pcall(function() if type(makefolder) == "function" then pcall(makefolder, "SAB") end writefile(cache, src) end)
    else
        local ok, s = pcall(readfile, cache)
        if ok and type(s) == "string" and #s > 1000 then src = s end
    end
    if not src and type(listfiles) == "function" then -- an older setup: a copy saved by hand
        for _, d in ipairs({ "", "scripts", "Scripts", "Delta", "Delta/Scripts", "SAB" }) do
            local ok, fs = pcall(listfiles, d)
            if ok and type(fs) == "table" then
                for _, f in ipairs(fs) do
                    local low = tostring(f):lower()
                    if not src and low:sub(-4) == ".lua" and low:find("sab_farm", 1, true) and not low:find("autoload", 1, true) then
                        local okr, s = pcall(readfile, tostring(f))
                        if okr and type(s) == "string" and #s > 1000 then src = s end
                    end
                end
            end
        end
    end
    if src then
        local fn = loadstring(src)
        if fn then pcall(fn) end
    end
end)
]]
local function HM()if not vi()then return false,"this executor cannot write files"end jb("autoexec")if not jc(aH.exec,aH.stub)then return false,"could not write to the autoexec folder"end
return true,"it loads the newest version from GitHub on every join"end local jm=(function()local HN,HO=pcall(function()return game:GetService("TeleportService")end)return HN and HO or nil end)()
local function vB()if type(queueonteleport)~="function"and type(queue_on_teleport)~="function"then return false end
local HP=queueonteleport or queue_on_teleport return(pcall(HP,aH.stub))end local function gk(HQ)if j.rejoining then return end
j.rejoining=true K("REJOIN ("..HQ..")")pcall(iT)if j.autoload then pcall(eE,j.autoload)end local HR=vB()K(HR and"queued the script for the new server"or"this executor cannot queue scripts - set up autoexec for a clean restart")
task.spawn(function()for UU=1,30 do if not jm then break end pcall(function()jm:Teleport(game.PlaceId,O)end)task.wait(10)
end end)end local function HT()local HU,vC=pcall(function()return game:GetService("GuiService")end)if HU and vC then
pcall(function()aA(vC.ErrorMessageChanged:Connect(function()if y.Rejoin then gk("roblox error message")end end))
end)end pcall(function()local vD=game:GetService("CoreGui")local vE=vD and vD:WaitForChild("RobloxPromptGui",15)
local vF=vE and vE:WaitForChild("promptOverlay",15)if vF then aA(vF.ChildAdded:Connect(function(HV)if y.Rejoin and tostring(HV.Name):lower():find("errorprompt",1,true)then gk("disconnect prompt")end
end))end end)if jm then pcall(function()aA(jm.TeleportInitFailed:Connect(function()j.rejoining=false if y.Rejoin then task.delay(5,function()gk("teleport retry")end)end
end))end)end end local function vG(HW)local vH=j.plot and j.plot:FindFirstChild(HW)if not vH then return nil,false end
for UV,nB in ipairs(vH:GetChildren())do if nB:IsA("Model")or nB:IsA("BasePart")then return nB,true end end return nil,true
end local function b7()local cC=vG("RolledSquishy")if not cC then return nil end return{model=cC,name=cC.Name,pretty=ez(cC,"NameText")or ax(aa(cC.Name)),
rar=ez(cC,"RarityText")or Hk(cC.Name),price=ez(cC,"PriceText")}end local function vI(nC)return type(nC)=="string"and(ab.rar[aa(nC)]~=nil or Gm(nC))
end local function al()local nD=vG("SquishyEquipped")if nD then j.carrySrc,A.heldAt="model",H()return nD.Name,nD end
local vJ=O.Character if vJ then for UW,gl in ipairs(vJ:GetDescendants())do if(gl:IsA("Model")or gl:IsA("Tool"))and vI(gl.Name)then
j.carrySrc,A.heldAt="character",H()return gl.Name,gl end end end local jn=O:GetAttribute("SquishyEquipped")if type(jn)=="string"and jn~=""and vI(jn)and H()>=(j.carryBlind or 0)then
j.carrySrc="attribute"return jn,nil end j.carrySrc=nil end local function UX()local UY,HY=al()return HY end local function cD()
local gm=b7()local jo=gm and Go(gm.price)local jp=bs()if jo and jp and jp<jo then return jp,jo end if gm and type(gm.price)=="string"and gm.price:find("%d")and not jo then return jp or 0,math.huge end
end local function dt(HZ)f2[#f2+1]=os.date("%H:%M:%S").." "..HZ if#f2>40 then table.remove(f2,1)end end local function H0(du,jq)
if type(du)~="string"then return end dt(("Roll(%s,%s)"):format(du,tostring(jq)))if du:lower():find("crate",1,true)then
A.rolled,A.rolledAt=du,H()return end am.seq=am.seq+1 am.name,am.at=du,H()am.rar=type(jq)=="string"and jq or nil
j.rolls=j.rolls+1 if a0(du)then K(("ROLL %s [%s] = TARGET"):format(du,tostring(jq)))end end local function H1(dv)
if type(dv)~="table"then return end local jr=dv.butter or dv.itemName if type(jr)~="string"then return end j.gifts=j.gifts+1
am.gift,am.giftAt=jr,H()if type(dv.giftId)=="string"then local vK=aq:FindFirstChild("Remotes")local vL=vK and vK:FindFirstChild("GiftThanks")
if vL then pcall(function()vL:FireServer(dv.giftId)end)end end dt("Gift("..jr.." from "..tostring(dv.fromName)..")")
K(("GIFT from %s: %s - it will not be waxed"):format(tostring(dv.fromName),jr))end local function H2()local vM=aq:WaitForChild("Remotes",30)
if not j.alive then return end if not vM then K("Remotes folder missing - no roll events")return end aA(O:GetAttributeChangedSignal("SquishyEquipped"):Connect(function()
local vN=O:GetAttribute("SquishyEquipped")if type(vN)=="string"and vN~=""then A.heldAt=H()end end))local H8={
SquishyRollAnimation=H0,InitSquishy=function(vO)am.init,am.initAt=tostring(vO),H()dt("Init("..tostring(vO)..")")end,
CrateUpdate=function(eG,vP)pcall(GV,eG)pcall(W.learn,eG)if type(eG)=="table"then local H3=vP==true or(A.rolled~=nil and H()-A.rolledAt<15)or A.waiting
if not H3 then return end local H4=not A.waiting local H5=A.on A.waiting,A.data,A.at=true,eG,H()A.on=(vP==true)
A.title=tostring(eG.title or eG.name or"crate")if A.on and not H5 then A.openedAt,A.byYou=H(),not A.ours if A.onShow then task.spawn(A.onShow)end
end if A.on then dt("CrateWindow open("..A.title..")")elseif H4 then dt("Crate waiting("..A.title..")")K(A.title.." is waiting on your stand")
end else if A.waiting then dt("Crate gone")end A.on,A.waiting,A.data,A.prompt=false,false,nil,nil local H6=A.byYou
A.summonFails,A.ours,A.byYou=0,false,false if A.onGone then task.spawn(A.onGone,H6)end if A.classify then local H7=H()
task.spawn(function()pcall(A.classify,H7)end)end end end,GiftReceived=H1,}for js,H9 in pairs(H8)do local nE=vM:FindFirstChild(js)
if nE and nE:IsA("RemoteEvent")then aA(nE.OnClientEvent:Connect(H9))elseif js~="CrateUpdate"and js~="GiftReceived"then K("remote "..js.." missing")end
end end local function nF()local dw=b7()if dw then if a0(dw.name)then return{state="match",shown=dw.pretty,src="pad",info=dw}
end return{state="skip",info=dw,level="idle",text=("on pad: %s [%s] - not ticked"):format(dw.pretty,tostring(dw.rar))}
end if am.name and(H()-am.at)<4 then if a0(am.name)then return{state="match",shown=ax(aa(am.name)),src="roll event"}
end return{state="skip",level="idle",text=("rolled %s [%s] - not ticked"):format(ax(aa(am.name)),tostring(am.rar))}
end return{state="none",level="wait",text="no result on pad (auto-roll running)"}end local function jt(H_,Ia,Ib,Ic)
local ju=RaycastParams.new()ju.FilterType=Enum.RaycastFilterType.Exclude local nG={O.Character}for UZ,Ie in ipairs(Ic or{})do nG[#nG+1]=Ie end
ju.FilterDescendantsInstances=nG pcall(function()ju.RespectCanCollide=true end)local vQ=aw:Raycast(Vector3 .new(H_,Ia+4,Ib),Vector3 .new(0,-30,0),ju)
return vQ and vQ.Position or nil end local function eH(vR)local vS=vR:FindFirstChildOfClass("Humanoid")return((vS and vS.HipHeight)or 2)+vR.HumanoidRootPart.Size.Y/2+0.2
end local function nH(If,Ig)local nI=If:FindFirstChildOfClass("Humanoid")local Ih=H()while H()-Ih<Ig do if nI and(nI.FloorMaterial~=Enum.Material.Air or nI.SeatPart)then return true end
ar(0.05)end return false end local function a2(Ii,nJ,nK)local vT=Ii.HumanoidRootPart vT.AssemblyLinearVelocity=Vector3 .new(0,0,0)
vT.CFrame=nK and CFrame.new(nJ,Vector3 .new(nK.X,nJ.Y,nK.Z))or CFrame.new(nJ)end local function dx(b8,vU)local dy=aG()
if not dy or not b8 then return false end local cE=b8 .Position local jv=math.clamp(math.max(b8 .Size.X,b8 .Size.Z)/2+2.2,3,7)
local vV=(vU and vU.MaxActivationDistance)or 10 if jv>vV-2 then jv=math.max(2.5,vV-2)end local gn={}local function dz(gp)
gp=Vector3 .new(gp.X,0,gp.Z)if gp.Magnitude>0.05 then gn[#gn+1]=gp.Unit end end local vW=uB()if vW then dz(vW-cE)end
dz(b8 .CFrame.LookVector)dz(-b8 .CFrame.LookVector)dz(b8 .CFrame.RightVector)dz(-b8 .CFrame.RightVector)dz(dy.HumanoidRootPart.Position-cE)
if#gn==0 then dz(Vector3 .new(0,0,1))end local Ij,jw=eH(dy),false for U0,Ik in ipairs(gn)do local jx=cE+Ik*jv
local nL=jt(jx.X,cE.Y,jx.Z,{b8})if nL and math.abs(nL.Y-cE.Y)<14 then a2(dy,Vector3 .new(jx.X,nL.Y+Ij,jx.Z),cE)
if nH(dy,0.7)then jw=true break end end end if not jw then a2(dy,cE+gn[1]*jv+Vector3 .new(0,3,0),cE)jw=nH(dy,1)
end ar(0.12)return jw end local function vX(gq)if not gq.Parent or not gq.Enabled then return false end pcall(function()gq:InputHoldBegin()end)
ar(math.max(gq.HoldDuration,0)+0.08)pcall(function()gq:InputHoldEnd()end)return true end local function aE(vY,Il)
local Im=H()while H()-Im<Il do if vY()then return true end ar(0.05)end return vY()end local function gr(eI,In,vZ,Io)
local Ip=j.zapFirst and{"zap","hold"}or{"hold","zap"}for Iq,nM in ipairs(Ip)do if Iq==2 and(Io or not(eI.Parent and eI.Enabled and(not vZ or vZ())))then break end
local nN if nM=="hold"then nN=vX(eI)else nN=type(fireproximityprompt)=="function"and eI.Parent~=nil and eI.Enabled and pcall(fireproximityprompt,eI)end
if nN and aE(In,1.2)then j.zapFirst=(nM=="zap")return true,nM end end return false end local function v0(nO)local cF=iQ()
if not cF or not cF.Enabled then K("buy: nothing on the pad")return false end do local v1,v2=cD()if v1 then j.cashFails=(j.cashFails or 0)+1
j.noCashUntil=H()+math.min(8*2^(j.cashFails-1),60)K(("not buying: have $%s, price %s"):format(aR(v1),v2==math.huge and"unreadable"or("$"..aR(v2))))
return false end end local nP=f7(cF)if not nP then K("buy: pad part missing")return false end j.lastBuyAt=H()
local Ir,v3=am.seq,bs()local v4=aG()local Is=v4 and(v4 .HumanoidRootPart.Position-nP.Position).Magnitude>12 dx(nP,cF)
if Is then ar(0.4)end if not cF.Enabled then K("buy aborted: pad emptied")return false end local eJ=nF()if not nO and eJ.state~="match"then
K("buy aborted: "..(eJ.text or"pad changed"))j.matchSince=nil return false end local nQ=eJ.info and eJ.info.name or(eJ.state=="match"and am.name)or nil
local function It()return cF.Enabled and al()==nil and(nO or nF().state=="match")end local Iu,Iv=gr(cF,function()
return al()~=nil or((not cF.Enabled)and(nO or am.seq==Ir))end,It,cD()~=nil)if Iu then aE(function()return al()~=nil end,0.8)
local gs=al()local v5=bs()j.holding,j.bought,j.cashFails,j.buyMiss=true,j.bought+1,0,0 j.matchSince=nil am.name,am.rar,am.at=nil,nil,H()
K(("BOUGHT %s%s via %s"):format(gs and ax(aa(gs))or(eJ.shown or"?"),(v3 and v5)and(" for $"..aR(v3-v5))or"",Iv))
if gs and nQ and aa(gs)~=aa(nQ)then K(("note: picked up %s, not %s"):format(gs,nQ))end return true end local jy=b7()
if cD()then j.cashFails=j.cashFails+1 j.noCashUntil=H()+math.min(8*2^(j.cashFails-1),60)K(("BUY REFUSED: cash short - have $%s, price %s"):format(aR(bs()),(jy and jy.price)or"?"))
else j.buyMiss=(j.buyMiss or 0)+1 j.noCashUntil=H()+(j.buyMiss<=3 and 1 or 6)K(("buy did not go through (%s, try %d) - again in %ds"):format(jy and jy.price or"?",j.buyMiss,j.buyMiss<=3 and 1 or 6))
end return false end local function v6()local gt=al()if not gt then j.holding=false K("place: hands are empty")
return false end if not a0(gt)then K(("REFUSED TO WAX %s - it is not ticked"):format(ax(aa(gt))))return false
end for U1=1,y.PlaceTries do local cG=Gy()if not cG then K("place: no free station")break end local v7=f7(cG)
if v7 then dx(v7,cG)local v8=al()if not v8 then j.holding=false K("place: hands emptied on the way")return false end
if not a0(v8)then K("place: what I carry changed, not waxing it")return false end if cG.Enabled then local Iw,Ix=gr(cG,function()return not cG.Enabled end,function()return cG.Enabled end)
if Iw then j.holding,j.placed,j.placeFails=false,j.placed+1,0 j.carryBlind,j.attrStale=H()+2.5,0 am.name,am.rar,am.at=nil,nil,H()
K(("WAXED %s #%d at %s via %s"):format(ax(aa(gt)),j.placed,cG.Parent.Parent.Name,Ix))if E.placed then pcall(E.placed,gt)end
return true end end end ar(0.25)end j.placeFails=j.placeFails+1 if al()==nil then j.holding=false end K("PLACE FAILED ("..j.placeFails..")")
if j.placeFails>=2 then j.capHit,j.running,j.capAt=true,false,H()j.capMsg=("STOPPED: waxing %s failed twice with free stations (plate full at 100?)"):format(
tostring(al()))K(j.capMsg)end return false end function J.place()local Iy=H()while j.alive and J.editing and H()-Iy<25 do ar(0.2)end
if y.Teams and J.placeTeam()~=""then J.placing=true local Iz=H()local IA=J.current(nil,J.placeTeam())==J.placeTeam()
while j.alive and J.current(nil,J.placeTeam())~=J.placeTeam()and H()-Iz<5 do ar(0.1)end if J.current(nil,J.placeTeam())==J.placeTeam()then
if not(IA and aB.SAB_EARLYWAX~=false)then ar(0.3)end else K("wax team did not come on in time - placing anyway")
end end local IB,v9=pcall(v6)J.placing=false if not IB then error(v9,0)end return v9 end local function v_(wa)
return type(wa)=="string"and wa:lower():find("crate",1,true)~=nil end local IC={SABFarmGui=1,SABToggle=1,SABError=1}
local function nR(ID)local cH=ID while cH do if IC[cH.Name]then return false end if cH:IsA("ScreenGui")then local IE,IF=pcall(function()return cH.Enabled end)
return(not IE)or IF~=false end if cH:IsA("GuiObject")and not cH.Visible then return false end cH=cH.Parent end
return false end local function jz(jA)local eK=""pcall(function()if jA:IsA("TextButton")then eK=jA.Text end end)
if not eK:find("%a")then for U2,jB in ipairs(jA:GetDescendants())do if(jB:IsA("TextLabel")or jB:IsA("TextButton"))and jB.Text:find("%a")then eK=jB.Text break end
end end if not eK:find("%a")then eK=jA.Name end return(eK:lower():gsub("[^%a]",""))end local function IG()local gu,gv
local wb=O:FindFirstChildOfClass("PlayerGui")if not wb then return nil,nil end for U3,gw in ipairs(wb:GetDescendants())do
if gw:IsA("GuiButton")and nR(gw)then local nS=jz(gw)if nS:sub(1,4)=="open"and not nS:find("shop",1,true)then gu=gu or gw end
if nS:sub(1,7)=="discard"then gv=gv or gw end end end if gu and gv then return gu,gv end if A.on then return gu,gv end
return nil,nil end local nT=(function()local IH,II=pcall(function()return game:GetService("VirtualInputManager")end)return IH and II or nil end)()
local function wc(b9,nU)local nV={}local function wd(IJ)nV[#nV+1]=IJ end if j.tapWay then wd(j.tapWay)end for U4,we in ipairs({"touch","conn","signal"})do
if we~=j.tapWay then wd(we)end end local function wf(IK,...)local IL,nW=pcall(getconnections,IK)if not(IL and type(nW)=="table"and#nW>0)then return false end
local wg,IM,IN=false,{...},select("#",...)for U5,IO in ipairs(nW)do if pcall(function()IO:Fire(table.unpack(IM,1,IN))end)then wg=true end
end return wg end local function wh()local wi=Vector3 .new(0,0,0)pcall(function()local wj,wk=b9 .AbsolutePosition,b9 .AbsoluteSize
wi=Vector3 .new(wj.X+wk.X/2,wj.Y+wk.Y/2,0)end)local nX={Position=wi,Delta=Vector3 .new(0,0,0),KeyCode=Enum.KeyCode.Unknown}
pcall(function()nX.UserInputType=Enum.UserInputType.Touch end)pcall(function()nX.UserInputState=Enum.UserInputState.End end)
return nX end for U6,b_ in ipairs(nV)do local gx=false if b_=="conn"and type(getconnections)=="function"then if wf(b9 .MouseButton1Click)then
gx=true if aE(nU,1.5)then j.tapWay=b_ return true,b_ end end gx=wf(b9 .Activated,wh(),1)elseif b_=="signal"and type(firesignal)=="function"then
if pcall(firesignal,b9 .MouseButton1Click)then if aE(nU,1.5)then j.tapWay=b_ return true,b_ end end gx=pcall(firesignal,b9 .Activated,wh(),1)
elseif b_=="touch"and nT then gx=pcall(function()local wl,wm=b9 .AbsolutePosition,b9 .AbsoluteSize local wn=0
local wo=b9:FindFirstAncestorWhichIsA("ScreenGui")local IP,IQ=pcall(function()return wo and wo.IgnoreGuiInset end)
if not(IP and IQ)then pcall(function()wn=game:GetService("GuiService"):GetGuiInset().Y end)end local wp,wq=wl.X+wm.X/2,wl.Y+wm.Y/2+wn
nT:SendMouseButtonEvent(wp,wq,0,true,game,1)task.wait(0.06)nT:SendMouseButtonEvent(wp,wq,0,false,game,1)end)end
if gx and aE(nU,1.5)then j.tapWay=b_ return true,b_ end end return false end A.NOT={LimitedSquishyPlaceHolder=1,Lever=1,WaxStations=1,RolledSquishyPlaceHolder=1,SquishyStack=1}
local function nY(wr)local gy=wr.Parent while gy and gy~=j.plot do if A.NOT[gy.Name]then return false end gy=gy.Parent
end local nZ=(wr.ActionText or""):lower()if nZ:find("roll",1,true)or nZ:find("place",1,true)or nZ:find("sell",1,true)then return false end
return true end local function ws()if A.prompt and A.prompt.Parent and A.prompt.Enabled then return A.prompt end
if not j.plot then return nil end local wt=j.plot:FindFirstChild("CrateStand")local gz if wt then for U7,jC in ipairs(wt:GetDescendants())do
if jC:IsA("ProximityPrompt")and jC.Enabled and nY(jC)then gz=jC break end end end if not gz then for U8,cI in ipairs(j.plot:GetDescendants())do
if cI:IsA("ProximityPrompt")and cI.Enabled and nY(cI)then local wu=cI:FindFirstAncestorWhichIsA("Model")local IR=((cI.ActionText or"").." "..(cI.ObjectText or"").." "..cI.Name.." "..(wu and wu.Name or"")):lower()
if IR:find("crate",1,true)then gz=cI break end end end end A.prompt=gz return gz end local function n0()if A.on then return true end
local gA=ws()if not gA then A.summonFails=A.summonFails+1 A.lastFail=H()K("crate: cannot find where to open "..A.title.." - open it once by hand")
return false end local wv=f7(gA)if wv then dx(wv,gA)end A.ours=true gr(gA,function()return A.on end)if aE(function()return A.on end,3)then
A.summonFails=0 return true end A.ours=false A.summonFails=A.summonFails+1 A.lastFail=H()K("crate: pressed "..iO(gA).." but no window came up")
return false end do local function IS(ww)local eL=ww.Parent while eL and eL:IsA("GuiObject")do local wx,wy=false,false
for U9,gB in ipairs(eL:GetDescendants())do if gB~=ww and gB:IsA("GuiButton")and jz(gB):sub(1,7)=="discard"then wx=true end
if gB:IsA("TextLabel")then local n1=gB.Text:lower()if n1:find("crate",1,true)or n1:find("can contain",1,true)or n1:find("cost",1,true)then wy=true end
end if wx and wy then return eL end end eL=eL.Parent end end function A.findWin()if A.win and A.win.Parent then return A.win end
local wz=O:FindFirstChildOfClass("PlayerGui")if not wz then return nil end for U_,jD in ipairs(wz:GetDescendants())do
if jD:IsA("GuiButton")and not jD:FindFirstAncestor("SABFarmGui")and jz(jD):sub(1,4)=="open"then local n2=IS(jD)
if n2 then A.win=n2 return n2 end end end end local function IT(IU)for Va,jE in ipairs(IU:GetDescendants())do
if jE:IsA("GuiButton")then local wA,n3=jz(jE),jE.Name:lower()if wA=="x"or wA=="close"or n3=="x"or n3:find("close",1,true)or n3:find("exit",1,true)then return jE end
end end end A.onShow=function()A.win=nil A.findWin()end A.onGone=function(IV)task.wait(IV and 4 or 1.2)if A.on or A.waiting then return end
local jF=A.findWin()if not jF or not nR(jF)then return end local wB=IT(jF)if wB and wc(wB,function()return not nR(jF)end)then return end
K("the crate window is still open - tap its X")end end local function eM(jG)if not n0()then return false end local wC=H()-(A.openedAt or 0)
if wC<0.6 then ar(0.6-wC)end local n4=A.title local IW,IY=IG()local wD=jG and IW or IY if not wD then A.lastFail=H()
j.crateFails=j.crateFails+1 K(("crate: no %s button found in %s"):format(jG and"Open"or"Discard",n4))return false
end local IZ=al()local I0,Vb=wc(wD,function()return(not A.on)or(al()~=nil and al()~=IZ)end)if not I0 then A.lastFail=H()
j.crateFails=j.crateFails+1 K("crate: could not press "..(jG and"Open"or"Discard").." (no working tap method)")
return false end j.crateFails=0 if jG then j.crates=j.crates+1 aE(function()return al()~=nil end,1.5)local wE=al()
K(("OPENED %s -> %s"):format(n4,wE and ax(aa(wE))or"?"))else K("discarded "..n4 .." (nothing ticked in it)")end
return true end A.calls={}function A.saw(I1,...)local I2=select("#",...)A.calls[#A.calls+1]={t=H(),m=I1,n=I2,args={...},data=A.data,
crate=A.data and A.data.name,title=A.title,rar=A.data and A.data.rarity}if#A.calls>12 then table.remove(A.calls,1)end
end function A.slot(a8,ca)local cJ=type(a8)if(cJ=="string"or cJ=="number")and type(ca.data)=="table"then for wF,n5 in pairs(ca.data)do
if n5==a8 and type(wF)=="string"and(type(n5)=="string"or type(n5)=="number")then return{__slot="f:"..wF}end end
end if cJ=="string"then if ca.crate and a8==ca.crate then return{__slot="crate"}end if ca.title and a8==ca.title then return{__slot="title"}end
if ca.rar and a8==ca.rar then return{__slot="rarity"}end return a8 end if cJ=="number"or cJ=="boolean"or cJ=="nil"then return a8 end
if cJ=="table"then local wG={}for I3,wH in pairs(a8)do if type(wH)=="table"then return nil,"nested table"end local I4,wI=A.slot(wH,ca)
if wI then return nil,wI end wG[I3]=I4 end return wG end local I5,I6=pcall(function()return a8:IsA("Instance")end)
if I5 and I6 then if a8==O then return{__slot="player"}end if j.plot and a8==j.plot then return{__slot="plot"}end
local jH=j.plot and j.plot:FindFirstChild("CrateStand")if jH and a8==jH then return{__slot="stand"}end if jH and a8 .Parent==jH then return{__slot="model"}end
end return nil,"a value it cannot rebuild ("..cJ..")"end function A.resolve(jI)if type(jI)~="table"then return jI end
local bt=jI.__slot if bt and bt:sub(1,2)=="f:"then return A.data and A.data[bt:sub(3)]end if bt=="crate"then return A.data and A.data.name end
if bt=="title"then return(A.data and A.data.title)or A.title end if bt=="rarity"then return A.data and A.data.rarity end
if bt=="player"then return O end if bt=="plot"then return j.plot end if bt=="stand"or bt=="model"then local n6=j.plot and j.plot:FindFirstChild("CrateStand")
if bt=="stand"or not n6 then return n6 end for Vc,wJ in ipairs(n6:GetChildren())do if v_(wJ.Name)then return wJ end end
return nil end local wK={}for I7,I8 in pairs(jI)do wK[I7]=A.resolve(I8)end return wK end function A.classify(n7)
if A.directOff then return end local jJ={}for Vd,n8 in ipairs(A.calls)do if n8 .t<=n7+0.05 and n7-n8 .t<=6 then jJ[#jJ+1]=n8 end
end if#jJ==0 then return end if not aE(function()return(A.heldAt or 0)>=n7-1 end,2.5)then return end local gC={}
for Ve,gD in ipairs(jJ)do local wL={}for wM=1,gD.n do local I9,wN=A.slot(gD.args[wM],gD)if wN then K("crate call has "..wN.." - keeping the button method")
return end wL[wM]=I9 end gC[#gC+1]={m=gD.m,n=gD.n,args=wL}end local n9=A.learned A.learned={seq=gC,mode=n9 and n9 .mode or nil}
ay.dirty=true if not n9 then K(("learned how to open crates directly (%d call%s)"):format(#gC,#gC==1 and""or"s"))end
end function A.replay()local wO=A.learned local wP=aq:FindFirstChild("Remotes")local n_=wP and wP:FindFirstChild("CrateAction")
if not(wO and n_)then return false end local wQ=table.unpack or unpack A.replaying=true for Vf,gE in ipairs(wO.seq)do
local oa={}for wR=1,gE.n do oa[wR]=A.resolve(gE.args[wR])end task.spawn(function()pcall(function()if gE.m=="InvokeServer"then n_:InvokeServer(wQ(oa,1,gE.n))
else n_:FireServer(wQ(oa,1,gE.n))end end)end)task.wait(0.2)end A.replaying=false return true end function A.esc(I_)return(I_:gsub("[%%|;=,\n]",function(Ja)return("%%%02X"):format(Ja:byte())end))end
function A.enc(dA)local jK=type(dA)if jK=="string"then return"s"..A.esc(dA)end if jK=="number"then return"n"..tostring(dA)end
if jK=="boolean"then return dA and"b1"or"b0"end if jK=="nil"then return"z"end if dA.__slot then return"k"..dA.__slot end
local ob={}for Jb,Jc in pairs(dA)do ob[#ob+1]=A.enc(Jb).."="..A.enc(Jc)end return"t"..table.concat(ob,",")end
function A.dec(wS)local gF,gG=wS:sub(1,1),wS:sub(2)local function Jd(Je)return(Je:gsub("%%(%x%x)",function(Jf)return string.char(tonumber(Jf,16))end))end
if gF=="s"then return Jd(gG)end if gF=="n"then return tonumber(gG)end if gF=="b"then return gG=="1"end if gF=="k"then return{__slot=gG}end
if gF=="t"then local wT={}for Jg in gG:gmatch("[^,]+")do local wU,Jh=Jg:match("^(.-)=(.*)$")if wU then local wV=A.dec(wU)
if wV~=nil then wT[wV]=A.dec(Jh)end end end return wT end return nil end function A.goneOrNew(Ji)return function()
if not A.waiting then return true end local wW=al()return wW~=nil and wW~=Ji end end function A.near()local wX=aq:FindFirstChild("Remotes")
local oc=wX and wX:FindFirstChild("CrateAction")local jL=aG()local od=j.plot and j.plot:FindFirstChild("CrateStand")
local oe=od and od:FindFirstChild("Spot")if not(oc and jL and oe)then K(("crate: cannot open %s right now (%s)"):format(tostring(A.title),
not oc and"no CrateAction remote"or not jL and"no character (respawning?)"or"no crate stand"))return false,"no crate stand or remote"
end local of=jL.HumanoidRootPart local jM=of.CFrame local wY,og=A.title,"no answer"local Jj=al()local wZ=od:FindFirstChild("Holder")
local function w0()if not wZ then return A.waiting or A.on end for Vg,Jk in ipairs(wZ:GetChildren())do if Jk:IsA("Model")then return true end end
return false end for Jl=1,3 do if not(A.waiting or A.on)or not w0()then A.waiting,A.on,A.quietUntil=false,false,H()+4
return true,"already gone"end if(of.Position-oe.Position).Magnitude>8 then dx(oe,A.prompt)end ar(0.12+0.15*Jl)
local bL={}A.replaying=true task.spawn(function()bL.ok,bL.v=pcall(function()return oc:InvokeServer("open")end)
bL.done=true end)aE(function()return bL.done end,6)A.replaying=false local dB=bL.v if bL.done and bL.ok and type(dB)=="table"and dB.ok then
j.crates,A.fails,A.nearFails=j.crates+1,0,0 A.waiting,A.on,A.quietUntil=false,false,H()+4 K(("OPENED %s -> %s (no window)"):format(wY,dB.prize and ax(aa(tostring(dB.prize)))or"?"))
aE(function()local w1=al()return w1~=nil and w1~=Jj end,1.5)if(of.Position-jM.Position).Magnitude>8 then pcall(function()a2(jL,jM.Position,jM.Position+jM.LookVector)end)end
return true,"opened"end og=(bL.done and bL.ok and type(dB)=="table")and tostring(dB.reason or"refused, no reason given")
or(bL.done and("error: "..tostring(dB))or"no answer in 6s")ar(0.3)if not w0()then A.waiting,A.on,A.quietUntil=false,false,H()+4
return true,"already gone"end end A.nearFails=(A.nearFails or 0)+1 K(("crate: the server would not open %s next to the stand (%s)"):format(wY,og))
return false,og end A.GIVEUP=600 function A.drop()local w2=aq:FindFirstChild("Remotes")local w3=w2 and w2:FindFirstChild("CrateAction")
local w4=j.plot and j.plot:FindFirstChild("CrateStand")local oh=w4 and w4:FindFirstChild("Spot")local w5=aG()
if oh and w5 and(w5 .HumanoidRootPart.Position-oh.Position).Magnitude>8 then dx(oh,A.prompt)ar(0.3)end local oi,cb=false,nil
if w3 then oi,cb=pcall(function()return w3:InvokeServer("discard")end)end K(("DISCARDED %s after %d min of failed opens (%s)"):format(tostring(A.title),math.floor(A.GIVEUP/60),(oi and type(cb)=="table"and cb.ok)and"done"or("answer: "..tostring(type(cb)=="table"and(cb.reason or cb.ok)or cb))))
A.waiting,A.on,A.quietUntil=false,false,H()+4 A.summonFails,A.nearFails,A.lastFail,A.at,A.prompt=0,0,0,nil,nil
if not(oi and type(cb)=="table"and cb.ok)then eM(false)end end function A.smart()local oj=A.title if(A.nearFails or 0)<3 then
local Jm=A.near()if Jm then return true end if A.nearFails>=3 then K("opening next to the stand failed 3 times - trying the older ways")end
end local dC=A.learned if dC then local ol=al()if A.on then A.replay()if aE(A.goneOrNew(ol),3.5)then j.crates=j.crates+1
K("OPENED "..oj.." (direct)")return true end else if dC.mode~="window"then A.replay()if aE(A.goneOrNew(ol),3.5)then
j.crates,A.fails=j.crates+1,0 if dC.mode~="direct"then dC.mode,ay.dirty="direct",true K("crates now open directly - the window never comes up")
end K("OPENED "..oj.." (direct, no window)")return true end end if n0()then A.replay()if aE(A.goneOrNew(ol),3.5)then
j.crates,A.fails=j.crates+1,0 if dC.mode~="window"then dC.mode,ay.dirty="window",true K("crates need their window up first - it shows briefly")
end K("OPENED "..oj.." (direct, window up)")return true end end end A.fails=(A.fails or 0)+1 A.lastBad,A.learned,ay.dirty=dC,nil,true
if A.fails>=3 then A.directOff=true K("direct crate opening failed 3 times - using the button for now")else K("the learned crate call did not work - back to pressing Open")
end end return eM(true)end function M.snap()return{rules=O:GetAttribute("AutoRollRules"),stop=O:GetAttribute("AutoRollStop"),
on=O:GetAttribute("AutoRollOn"),main=O:GetAttribute("AutoRoll")}end M.cache={}function M.watchCache()M.cache=M.snap()
for Jn,w6 in pairs({rules="AutoRollRules",stop="AutoRollStop",on="AutoRollOn",main="AutoRoll"})do aA(O:GetAttributeChangedSignal(w6):Connect(function()M.cache[Jn]=O:GetAttribute(w6)end))
end end function M.isOn()return O:GetAttribute("AutoRollOn")==true end function M.saw(Jo,...)local jN=M.cache
local Jp={m=Jo,n=select("#",...),args={...},before={rules=jN.rules,stop=jN.stop,on=jN.on,main=jN.main}}task.delay(1.5,function()
if j.alive then pcall(M.learnOne,Jp)end end)end function M.learnOne(gH)local aU,gI=M.snap(),gH.before local jO=(aU.rules~=gI.rules)or(aU.stop~=gI.stop)
local w7=(aU.on~=gI.on)or(aU.main~=gI.main)if not jO and not w7 then return end local w8={}for w9=1,gH.n do local bd=gH.args[w9]
local dD=type(bd)if dD=="string"and bd~=""and bd==aU.rules then bd={__slot="rules"}elseif dD=="string"and bd~=""and jO and bd==aU.stop and aU.stop~=gI.stop then bd={__slot="stop"}
elseif dD=="table"then local w_={}for Jq,eN in pairs(bd)do if type(eN)=="table"or(type(eN)=="userdata")then M.msg="Auto Roll sends something I cannot repeat"return
end w_[Jq]=(type(eN)=="string"and eN~=""and eN==aU.rules)and{__slot="rules"}or eN end bd=w_ elseif dD~="string"and dD~="number"and dD~="boolean"and dD~="nil"then
if bd==O then bd={__slot="player"}else M.msg="Auto Roll sends something I cannot repeat"return end end w8[w9]=bd
end local eO={m=gH.m,n=gH.n,args=w8}if jO then local om=false for Jr=1,eO.n do local gJ=eO.args[Jr]if type(gJ)=="table"and gJ.__slot=="rules"then om=true end
if type(gJ)=="table"and not gJ.__slot then for Vh,xa in pairs(gJ)do if type(xa)=="table"and xa.__slot=="rules"then om=true end end
end end if om then M.rec.rules={eO}else table.insert(M.rec.rules,eO)if#M.rec.rules>60 then table.remove(M.rec.rules,1)end
end end if w7 then if aU.on==true then M.rec.on=eO else M.rec.off=eO end y.AutoRoll=(aU.on==true)end if aU.rules and aU.rules~=""then y.ARrules,y.ARstop=aU.rules,aU.stop or""end
ay.dirty=true M.msg=""K(("learned an Auto Roll %s message"):format(jO and"choices"or(aU.on and"on"or"off")))end
function M.resolve(eP)if type(eP)~="table"then return eP end if eP.__slot=="rules"then return y.ARrules~=""and y.ARrules or O:GetAttribute("AutoRollRules")end
if eP.__slot=="stop"then return y.ARstop~=""and y.ARstop or O:GetAttribute("AutoRollStop")end if eP.__slot=="player"then return O end
local xb={}for Js,Jt in pairs(eP)do xb[Js]=M.resolve(Jt)end return xb end function M.replay(xc,Ju)local xd=table.unpack or unpack
for Vi,gK in ipairs(Ju)do local oo={}for xe=1,gK.n do oo[xe]=M.resolve(gK.args[xe])end M.replaying=true pcall(function()
if gK.m=="InvokeServer"then task.spawn(function()pcall(function()xc:InvokeServer(xd(oo,1,gK.n))end)end)else xc:FireServer(xd(oo,1,gK.n))end
end)M.replaying=false task.wait(0.25)end end function M.apply(xf,Jv)if M.busy or not j.alive then return end M.busy=true
pcall(function()local xg=aq:FindFirstChild("Remotes")local op=xg and xg:FindFirstChild("AutoRollAction")if not op then M.msg="this game has no AutoRollAction"return end
local cK=y.AutoRoll if cK and y.ARrules~=""and O:GetAttribute("AutoRollRules")~=y.ARrules then if#M.rec.rules==0 then
M.msg="pick your Auto Roll choices once in the game's menu so I can learn them"K(M.msg)else M.replay(op,M.rec.rules)
if aE(function()return O:GetAttribute("AutoRollRules")==y.ARrules end,4)then K("Auto Roll choices put back")else
M.msg="Auto Roll choices did not come out the same - set them in the game, then SAVE"K(M.msg)end end end if cK==M.isOn()or(not cK and not Jv)then return end
local jP=cK and M.rec.on or M.rec.off if not jP then local gL=cK and M.rec.off or M.rec.on local xh=gL~=nil for Jw=1,gL and gL.n or 0 do
if type(gL.args[Jw])=="boolean"then xh=false end end if xh then jP=gL end end if not jP then M.msg=("switch Auto Roll %s once in the game's menu so I can learn it"):format(cK and"on"or"off")
K(M.msg)return end M.replay(op,{jP})if aE(function()return M.isOn()==cK end,4)then M.msg=""K(("Auto Roll switched %s%s"):format(cK and"ON"or"OFF",xf and(" ("..xf..")")or""))
else M.msg="Auto Roll did not switch - do it once in the game so I can relearn it"K(M.msg)end end)M.busy=false
end D.HS=game:GetService("HttpService")D.uid=(function()local Jx,Jy=pcall(function()return O.UserId end)return Jx and Jy or 0 end)()
D.buyMsg,D.wishMsg,D.wishN="","",0 function D.info()if D.I then return D.I end local Jz,oq=pcall(function()return require(aq:WaitForChild("Modules",5):WaitForChild("PetInfo",5))end)
if Jz and type(oq)=="table"and type(oq.Pets)=="table"then D.I=oq end return D.I end function D.order()if D.list then return D.list end
local cL=D.info()if not cL then return{}end local dE={}if type(cL.Order)=="table"and#cL.Order>0 then for Vj,xi in ipairs(cL.Order)do if cL.Pets[xi]then dE[#dE+1]=xi end end
else for JA in pairs(cL.Pets)do dE[#dE+1]=JA end table.sort(dE,function(JB,JC)return(cL.Pets[JB].price or 0)<(cL.Pets[JC].price or 0)end)
end D.list=dE return dE end function D.nice(xj,ot)local xk=D.info()local xl=xk and xk.Pets[xj]return((ot and ot~="")and(ot.." ")or"")..(xl and xl.displayName or tostring(xj))
end function D.data()local jQ=O:GetAttribute("PetsData")if type(jQ)~="string"then return nil end if jQ==D.rawD then return D.lastD end
local JD,gM=pcall(function()return D.HS:JSONDecode(jQ)end)gM=(JD and type(gM)=="table")and gM or nil D.rawD,D.lastD=jQ,gM
return gM end function D.pen()return aq:FindFirstChild("PetMeadowSpawns")end function D.srv()return aw:GetServerTimeNow()end
function D.money()local ou=O:FindFirstChild("MoneyValue")if ou and type(ou.Value)=="number"then return ou.Value end
return bs()or 0 end function D.wishes()local xm=D.pen()local xn=xm and xm:GetAttribute("Wishes")local ov,xo={},D.srv()
if type(xn)~="string"then return ov end local JE,xp=pcall(function()return D.HS:JSONDecode(xn)end)if JE and type(xp)=="table"then
for JF,ow in pairs(xp)do if type(ow)=="number"and ow>xo then ov[JF]=ow-xo end end end return ov end function D.call(...)
local xq=aq:FindFirstChild("Remotes")local xr=xq and xq:FindFirstChild("PetRequest")if not xr then return nil end
local xs=table.pack(...)local dF={}task.spawn(function()dF.ok,dF.v=pcall(function()return xr:InvokeServer(table.unpack(xs,1,xs.n))end)
dF.done=true end)local JG=H()while not dF.done and H()-JG<6 do task.wait(0.05)end if dF.done and dF.ok then return dF.v end
return nil end function D.want(JH)return y.Pets[JH]end function D.closeNaming(ox)local xu=pcall(function()local xt=O:FindFirstChild("PlayerScripts")
local JI=xt and xt:FindFirstChild("Naming",true)require(JI).close()end)ar(0.5)if ox.Visible then pcall(function()local xv=ox:FindFirstChild("NameBox",true)if xv then xv:ReleaseFocus()end end)
ox.Visible=false xu=false end return xu end function D.skipNaming()D.namingUntil=H()+10 if D.namingOn then return end
D.namingOn=true task.spawn(function()while j.alive and H()<D.namingUntil do local xw=O:FindFirstChildOfClass("PlayerGui")
local xx=xw and xw:FindFirstChild("MainGui")local jR=xx and xx:FindFirstChild("PetNameGui")if jR and jR.Visible then
ar(0.4)if jR.Visible then D.namingShut=(D.namingShut or 0)+1 pcall(D.closeNaming,jR)break end end ar(0.25)end
D.namingOn=false end)end function D.buyTick()if not y.PetBuy then D.buyMsg="auto adopt is off"return end local oy,xy,jS=D.info(),D.pen(),D.data()
if not(oy and xy and jS)then D.buyMsg="pet data not loaded yet"return end D.tryAt=D.tryAt or{}local gN,oz=#(jS.pets or{}),tonumber(jS.maxOwned)or 60
local JJ,xz,gO=D.srv(),{},nil for Vk,bu in ipairs(xy:GetChildren())do xz[bu.Name]=true local dG,jT=bu:GetAttribute("Pet"),bu:GetAttribute("Variant")or""
local oA=dG and D.want(dG)if oA and oA.b and oy.Pets[dG]and(not oA.g or jT=="Big")and F.wantMore(dG,jT,jS)and not bu:GetAttribute("A_"..D.uid)
and(tonumber(bu:GetAttribute("ExpiresAt"))or 0)>JJ+1 and H()>=(D.tryAt[bu.Name]or 0)then local gP,xA=D.nice(dG,jT),oy.Pets[dG].price or 0
if gN>=oz then gO=("%s is in the pen, but you have %d/%d pets"):format(gP,gN,oz)D.tryAt[bu.Name]=H()+15 elseif D.money()<xA then
gO=("%s is in the pen - need $%s"):format(gP,aR(xA))D.tryAt[bu.Name]=H()+5 else D.tryAt[bu.Name]=H()+8 local cM=D.call("adopt",bu.Name)
if type(cM)=="table"and cM.ok then gN=gN+1 D.buys=(D.buys or 0)+1 D.recent=D.recent or{}local JK=type(cM.pet)=="table"and cM.pet or{}
table.insert(D.recent,{id=tostring(JK.id or("?"..H())),name=dG,variant=jT,at=H()})if#D.recent>30 then table.remove(D.recent,1)end
K("ADOPTED "..gP)D.skipNaming()gO="adopted "..gP else local xC=type(cM)=="table"and tostring(cM.reason or"no reason given")or"no answer"
K(("adopt %s failed: %s"):format(gP,xC))gO="adopt failed: "..xC if type(cM)=="table"and cM.bagFull then D.tryAt[bu.Name]=H()+60 end
end end end end for xD in pairs(D.tryAt)do if not xz[xD]then D.tryAt[xD]=nil end end D.buyMsg=gO or("watching the pen (%d/%d pets)"):format(gN,oz)
end function D.stacks()local xE=D.pen()local JL=xE and xE:GetAttribute("WishStacks")local JM,xF=pcall(function()return D.HS:JSONDecode(JL)end)
return(JM and type(xF)=="table")and xF or{}end function D.stackTick(JN,JO)local jU=D.info()local xG=(type(jU.Wish)=="table"and tonumber(jU.Wish.maxStacks))or 1
if xG<=1 then return end local JP=D.stacks()D.stackTry=D.stackTry or{}for Vl,bv in ipairs(D.order())do local xH=D.want(bv)
local jV=tonumber(JP[bv])or 1 if xH and xH.w and JN[bv]and jV<xG and F.wantMore(bv,"",JO)and H()>=(D.stackTry[bv]or 0)then
local JQ,jW=pcall(jU.wishPrice,bv,jV+1)jW=JQ and tonumber(jW)or((jU.Pets[bv].price or 0)*2*3^jV)D.stackTry[bv]=H()+5
if jW<=D.money()*0.01 then local xI=D.call("wish",bv)if type(xI)=="table"and xI.ok then D.wishN=D.wishN+1 K(("WISH x%d on %s ($%s)"):format(jV+1,D.nice(bv),aR(jW)))
else D.stackTry[bv]=H()+60 end return end end end end function D.wishTick()if not y.PetWish then D.wishMsg="auto wish is off"return end
local jX=D.info()if not(jX and D.pen())then D.wishMsg="pet data not loaded yet"return end D.wishTry,D.wishWhy=D.wishTry or{},D.wishWhy or{}
local cN,oB,cO=D.wishes(),0,nil local JR=(type(jX.Wish)=="table"and jX.Wish.cashShare)or 2 local xJ=D.data()for Vm,a3 in ipairs(D.order())do
local xK=D.want(a3)if xK and xK.w and F.wantMore(a3,"",xJ)then oB=oB+1 if not cN[a3]and H()>=(D.wishTry[a3]or 0)then
local oC=tonumber(O:GetAttribute("PetWishCredits"))or 0 local oD=math.floor((jX.Pets[a3].price or 0)*JR)if oC<=0 and D.money()<oD then
D.wishTry[a3]=H()+10 cO=("need $%s to wish for %s"):format(aR(oD),D.nice(a3))D.wishWhy[a3]=cO else D.wishTry[a3]=H()+3
local JS=oC>0 and"wishCredit"or"wish"local jY=D.call(JS,a3)if type(jY)=="table"and jY.ok then D.wishN,D.wishWhy[a3]=D.wishN+1,nil
K(("WISHED for %s (%s)"):format(D.nice(a3),oC>0 and"free wish"or("$"..aR(oD))))else local oE=type(jY)=="table"and tostring(jY.reason or"no reason given")or"no answer"
if oE:lower():find("already",1,true)then D.wishTry[a3]=H()+2 else K(("wish %s failed: %s"):format(D.nice(a3),oE))cO="wish failed: "..oE end
end end end end end pcall(D.stackTick,cN,xJ)if not cO then for Vn,jZ in ipairs(D.order())do local xL=D.want(jZ)
if xL and xL.w and not cN[jZ]and D.wishWhy[jZ]then cO=D.wishWhy[jZ]break end end end if not cO then local eQ={}
for Vo,gQ in ipairs(D.order())do local xM=D.want(gQ)local xN=tonumber(D.stacks()[gQ])or 1 if xM and xM.w and cN[gQ]then eQ[#eQ+1]=("%s%s %dm"):format(D.nice(gQ),xN>1 and(" x"..xN)or"",math.ceil(cN[gQ]/60))end
end local j0 for Vp,j1 in ipairs(D.order())do local xO=D.want(j1)if xO and xO.w and cN[j1]and(not j0 or cN[j1]<j0)then j0=cN[j1]end
end cO=oB==0 and"no pet has WISH ticked"or(#eQ==0 and"running: none yet")or(#eQ<=3 and("running: "..table.concat(eQ,", ")))
or("%d running, the next one ends in %dm"):format(#eQ,math.ceil((j0 or 0)/60))end D.wishMsg=cO end J.switches,J.glazed,J.finished=0,0,0
J.done,J.doneN,J.later={},0,{}function J.teams()local oF=D.data()return(oF and oF.teams)or{},oF end function J.current(eR,xP)
eR=eR or D.data()if not eR then return""end local oG local xQ={}for Vq,JT in ipairs(eR.equipped or{})do xQ[tostring(JT)]=true end
for Vr,j2 in ipairs(eR.teams or{})do local xR=j2 .pets or{}local oH=#xR==#(eR.equipped or{})if oH then for Vs,JU in ipairs(xR)do if not xQ[tostring(JU)]then oH=false break end end end
if oH then if xP==nil or j2 .name==xP then return j2 .name end oG=oG or j2 .name end end return oG or""end function J.equip(j3)
local JV,JW=J.teams()local oI for JX,JY in ipairs(JV)do if JY.name==j3 then oI=JX break end end if not oI then J.msg="no saved team called "..tostring(j3)return false end
if J.current(JW,j3)==j3 then return true end for Vt=1,4 do local xS=D.call("teamEquip",oI)if type(xS)=="table"and xS.ok then
J.switches=J.switches+1 return true end task.wait(0.4)end return false end function J.left(JZ)local xT=JZ:FindFirstChild("SquishyPlaceHolder")
local xU=xT and xT:FindFirstChild("TimerGui")local xV=xU and xU:FindFirstChildWhichIsA("TextLabel",true)local oJ=xV and xV.Text
if type(oJ)~="string"or oJ:find("-",1,true)then return nil end local oK,xW,xX=oJ:match("^%s*(%d+):(%d+):?(%d*)%s*$")
if not oK then return nil end local xY=xX~=""and(tonumber(oK)*3600+tonumber(xW)*60+tonumber(xX))or(tonumber(oK)*60+tonumber(xW))
return xY>0 and xY or nil end function J.waxes()local gR={}local xZ=j.plot and j.plot:FindFirstChild("WaxStations")
if not xZ then return gR end local x0=D.srv()for Vu,bM in ipairs(xZ:GetChildren())do local oL=tonumber(bM:GetAttribute("PourEnd"))
local x1=bM:GetAttribute("PourOwner")if bM:GetAttribute("HasSquishy")and bM:GetAttribute("PourId")and(x1==nil or x1==D.uid)then
local oM=J.left(bM)local x2=oM and(x0+oM)or((oL and oL>x0)and oL or nil)if x2 then local x3,x4=bM:FindFirstChild("SquishyPlaceHolder"),"?"
if x3 then for Vv,x5 in ipairs(x3:GetChildren())do if x5:IsA("Model")then x4=x5 .Name break end end end local J0=tostring(bM:GetAttribute("Helpers")or"")
local oN=0 for Vw in J0:gmatch("%d+")do oN=oN+1 end gR[#gR+1]={st=bM,ends=x2,sure=oM~=nil,id=bM:GetAttribute("PourId"),name=x4,helps=oN,
long=bM:GetAttribute("PourLong")==true}end end end table.sort(gR,function(J1,J2)return J1 .ends<J2 .ends end)
return gR end function J.glazeCount()local x6=aq:FindFirstChild("Remotes")local x7=x6 and x6:FindFirstChild("EditStack")
if not x7 then return nil end local J3,gS=pcall(function()return x7:InvokeServer("State",nil)end)if not(J3 and type(gS)=="table"and type(gS.state)=="table")then return nil end
local oO,oP=0,{}for Vx,j4 in ipairs(gS.state.entries or{})do if j4 .glaze and j4 .glaze~=""then oO=oO+1 oP[j4 .glaze]=(oP[j4 .glaze]or 0)+1 end
end return oO,oP,#(gS.state.entries or{}),gS.state.capacity end function J.finishedOne(j5,gT)J.finished=J.finished+1
task.wait(6)local gU,J4,x8,J5=J.glazeCount()if gT and J.gSeen and J.gSeen>gT then gT=J.gSeen end if gU then J.gSeen=gU end
if gU and gT and gU>gT then J.glazed=J.glazed+1 local oQ={}for J6,J7 in pairs(J4)do oQ[#oQ+1]=J6 .." "..J7 end
K(("GLAZED! %s on station %s finished glazed (%s glazed now: %s)"):format(ax(aa(j5 .name)),j5 .st.Name,gU,table.concat(oQ,", ")))
else K(("wax done on station %s: %s, no glaze%s"):format(j5 .st.Name,ax(aa(j5 .name)),x8 and(" (stack "..x8 .."/"..tostring(J5)..")")or""))
end end function J.tail()return tonumber(aB.SAB_GLAZETAIL)or 7 end function J.placeTeam()if aB.SAB_GLAZEPLACE==true and y.TeamGlaze~=""then return y.TeamGlaze end
return y.TeamWax end function J.lead()local x9=aB.SAB_GLAZELEAD if x9==false then return y.GlazeLead end return math.min(y.GlazeLead,tonumber(x9)or 4)
end function J.tick()J.list=J.waxes()if J.editing and H()-(J.editingSince or H())>120 then J.editing=false end
if J.editing then J.msg="rebuilding teams..."return end if not y.Teams then J.want,J.msg="","auto teams is off"return end
local dH=D.srv()local a9=J.glazeFor if a9 then local gV=a9 .st local x_=gV.Parent and gV:GetAttribute("HasSquishy")and gV:GetAttribute("PourId")==a9 .id
local ya=x_ and J.left(gV)if ya then a9 .ends=dH+ya end if not x_ then J.glazeFor,J.afterUntil=nil,H()+J.tail()
if not J.done[a9 .id or"?"]then J.done[a9 .id or"?"],J.doneN=true,J.doneN+1 if J.doneN>400 then J.done,J.doneN={[a9 .id or"?"]=true},1 end
local J8=a9 .before task.spawn(function()pcall(J.finishedOne,a9,J8)end)end elseif a9 .ends-dH>J.lead()*3+60 or dH>a9 .ends+90 then
J.glazeFor,J.afterUntil=nil,H()+1.5 J.later[a9 .id or"?"]=H()+120 K(("station %s is not finishing yet (%s left) - glaze team off again"):format(gV.Name,J.clock(a9 .ends-dH)))
end end if y.TeamGlaze~=""and aB.SAB_GLAZEANY~=false then local gW={}for Vy,yb in ipairs(J.list)do gW[yb.id or"?"]=yb.st end
for j6,j7 in pairs(J.running or{})do if not gW[j6]and j7 .Parent and j7:GetAttribute("PourId")==j6 then gW[j6]=j7
elseif not gW[j6]and j7 .Parent then J.afterUntil=math.max(J.afterUntil or 0,H()+J.tail())end end J.running=gW
end if y.TeamGlaze~=""and not J.glazeFor then local J9=J.speedRatio(y.TeamGlaze)for Vz,dI in ipairs(J.list)do
if dI.sure and(dI.ends-dH)*J9[dI.long and 2 or 1]<=J.lead()and H()>=(J.later[dI.id or"?"]or 0)and not J.done[dI.id or"?"]then
J.glazeFor=dI task.spawn(function()dI.before=J.glazeCount()end)break end end end local aV,gX="",""local eS=y.SnapGlaze~=false and E.snapAt and(E.snapAt-dH)
if eS and eS<-8 then E.snapAt,eS=nil,nil end if y.TeamGlaze~=""and eS and eS<=20 then aV,gX=y.TeamGlaze,(" - the admin snap finishes every wax in %ds"):format(math.max(0,math.floor(eS)))
elseif y.TeamGlaze~=""and(J.glazeFor or H()<(J.afterUntil or 0))then aV,gX=y.TeamGlaze,J.glazeFor and(" - station "..J.glazeFor.st.Name.." finishes soon")or""
elseif J.placeTeam()~=""and(J.placing or J.aboutToPlace())then aV,gX=J.placeTeam()," - placing a butter"elseif y.TeamFull~=""and J.allBusy()then
aV,gX=y.TeamFull," - every station is busy"else aV=y.TeamNormal end J.want=aV local gY=J.current(nil,aV~=""and aV or nil)
J.cur=gY if aV~=""and gY~=aV and H()>=(J.nextTry or 0)then J.nextTry=H()+1.1 if J.equip(aV)then K("team: "..aV..gX)
else J.nextTry=H()+3 end end local oR=J.list[1]J.msg=("on: %s%s | next wax done %s"):format(gY~=""and gY or"(not a saved team)",(aV~=""and aV~=gY)and(" -> "..aV)or"",
oR and("in "..J.clock(oR.ends-dH).." (st "..oR.st.Name..")")or"- none running")end function J.clock(cP)cP=math.max(0,math.floor(cP))
if cP>=3600 then return("%d:%02d:%02d"):format(math.floor(cP/3600),math.floor((cP%3600)/60),cP%60)end return("%d:%02d"):format(math.floor(cP/60),cP%60)
end function J.allBusy()local J_,Ka=f8()return Ka>0 and J_==0 end function J.aboutToPlace()if not j.running then return false end
local dJ=al()if not dJ and j.matchSince and aB.SAB_EARLYWAX~=false then local yc=b7()dJ=yc and yc.name or nil
end if not(dJ and a0(dJ))then return false end if(y.NoWax and not E.isLimited(dJ)and not(type(y.WaxOk)=="table"and y.WaxOk[aa(dJ)]))or(E.isLimited(dJ)and not E.limitedHere())then return false end
local Kb=f8()return Kb>0 end function J.mult(yd,Kc,ye)return{(1+yd)*(1+ye),(1+yd+Kc)*(1+ye)}end function J.speedNow()
local function oS(Kd)return tonumber(O:GetAttribute(Kd))or 0 end return J.mult(oS("PetWaxSpeed"),oS("PetLongWax"),oS("PetSocialWax"))
end function J.speedOf(Ke)local Kf,yf=J.teams()if not yf then return nil end for VA,yg in ipairs(Kf)do if yg.name==Ke then
local oT={}for VB,Kg in ipairs(yg.pets or{})do for VC,yh in ipairs(yf.pets or{})do if tostring(yh.id)==tostring(Kg)then oT[#oT+1]=yh break end end
end local yi=F.caps()local yj,Kh=F.stats(oT)return J.mult(math.min(yj.waxSpeed or 0,yi.waxSpeed or 0.25),math.min(yj.longWax or 0,yi.longWax or 0.3),Kh.socialWax or 0)
end end return nil end function J.speedRatio(Ki)local yk,oU=J.speedNow(),J.speedOf(Ki)if not oU then return{1,1}end
return{yk[1]/oU[1],yk[2]/oU[2]}end function J.glazeSoon()return y.Teams and y.TeamGlaze~=""and(J.glazeFor~=nil or H()<(J.afterUntil or 0))
end F.CAPS={income=0.5,price=0.25,waxSpeed=0.25,offline=1,luck=3,waxStirPerMinute=30,cratePulls=4,glaze=0.25,glazeUp=0.5,headStart=0.4,cashGiftPerMinute=9,newFind=2,longWax=0.3}
F.ROUND={luck=true,luckyPull=true,crate=true,waxStir=true,socialLuck=true,cashGift=true}F.buildMsg,F.fuseMsg,F.fused,F.builds="","",0,0
function F.needFor(Kj)local oV=D.info()if oV and type(oV.fuseNeed)=="function"then local Kk,oW=pcall(oV.fuseNeed,O,Kj or"")
if Kk and tonumber(oW)and tonumber(oW)>=2 then return tonumber(oW)end end if O:GetAttribute("FusePass")==true or O:GetAttribute("FusePass4")==true then return 3 end
if O:GetAttribute("FusePass5")==true then return 5 end return 7 end function F.need()return F.needFor("")end function F.unit(yl)
if yl=="Huge"then return F.needFor("")*F.needFor("Big")end if yl=="Big"then return F.needFor("")end return 1 end
function F.nextOf(ym)return(ym==""and"Big")or(ym=="Big"and"Huge")or nil end F.HCAPS={income=0.6,price=0.3,waxSpeed=0.3,offline=1.25,luck=4,waxStirPerMinute=36,cratePulls=3,glaze=0.3,
glazeUp=0.6,headStart=0.5,cashGiftPerMinute=11,newFind=2.5,longWax=0.4,rollSpeed=0.5}F.CAPKEY={luckyPull="luck",waxStir="waxStirPerMinute",cashGift="cashGiftPerMinute",crate="cratePulls"}
function F.hcaps()local oX=D.info()return(oX and type(oX.HugeCaps)=="table")and oX.HugeCaps or F.HCAPS end function F.cosmic()local oY=D.info()return(oY and type(oY.CosmicCaps)=="table")and oY.CosmicCaps or{StarWhale=0.1}end
function F.slots()local yn=D.data()return tonumber(yn and yn.slots)or(3+(tonumber(O:GetAttribute("PetEquipBought"))or 0))
end function F.caps()local oZ=D.info()return(oZ and type(oZ.Caps)=="table")and oZ.Caps or F.CAPS end function F.value(yo,dK)
local j8=D.info()local dL=j8 and j8 .Pets[yo]if not(dL and type(dL.boost)=="table")then return nil end local dM
if type(j8 .boostValue)=="function"then local Kl,Km=pcall(j8 .boostValue,yo,(dK~=""and dK)or nil)dM=Kl and tonumber(Km)or nil
end if not dM then local gZ=dL.boost.value or 0 dM=gZ if dK=="Big"or dK=="Huge"then local yp=gZ*(dK=="Huge"and 1.75 or 1.5)
dM=F.ROUND[dL.boost.kind]and math.max(gZ+(dK=="Huge"and 2 or 1),math.floor(yp+0.5))or yp if dK=="Huge"and F.ROUND[dL.boost.kind]then dM=math.max(dM,math.max(gZ+1,math.floor(gZ*1.5+0.5))+1)end
end end return dL.boost.kind,dM,dL.boost.every end function F.stats(Kn)local dN,o0,yq,g0={},{},{},{}local Ko=F.cosmic()
for VD,eT in ipairs(Kn)do local aL,g1,yr=F.value(eT.name,eT.variant or"")if aL then if eT.variant=="Huge"then yq[F.CAPKEY[aL]or aL]=true end
if aL:sub(1,6)=="social"then o0[aL]=math.max(o0[aL]or 0,g1)elseif aL=="waxStir"or aL=="cashGift"then dN[aL]=(dN[aL]or 0)+g1*60/(yr or 60)
elseif aL=="luckyPull"then dN.luckyPull=(dN.luckyPull or 0)+g1/(yr or 10)else dN[aL]=(dN[aL]or 0)+g1 if Ko[eT.name]then g0[aL]=g0[aL]or{}g0[aL][eT.name]=(g0[aL][eT.name]or 0)+g1 end
end end end return dN,o0,yq,g0 end function F.glazeGain(Kp,j9)local g2,o1,VE={0.003,0.0005,0.0002},{1.5,2,2.5},nil
local Kq=g2[1]+g2[2]+g2[3]local Kr=tonumber(O:GetAttribute("GuildUpGlaze"))or 0 local eU={}for j_=1,3 do eU[j_]=g2[j_]+Kp*g2[j_]/Kq+(j_==1 and Kr or 0)end
local o2={eU[1]*(1-j9),eU[2]*(1-j9)+eU[1]*j9,eU[3]+eU[2]*j9}return o2[1]*(o1[1]-1)+o2[2]*(o1[2]-1)+o2[3]*(o1[3]-1)
end function F.score(ka,Ks)local Kt,Ku,Kv=F.caps(),F.hcaps(),F.cosmic()local kb,kc,Kw,ys=F.stats(Ks)local function o3(o4)return(Kw[o4]and Ku[o4])or Kt[o4]or math.huge end
local function cc(kd)local o5,o6=kb[kd]or 0,o3(kd)local o7=math.min(o5,o6)if ys[kd]and o5>o6 then local o8=0 for Kx,Ky in pairs(ys[kd])do o8=o8+math.min(Ky,Kv[Kx]or 0)end
o7=o7+math.min(o5-o6,o8)end return o7 end local Kz=(1+cc("income"))*(1+(kc.socialIncome or 0))*(1+math.min(kb.cashGift or 0,o3("cashGiftPerMinute"))/60)
local KA=1+cc("luck")+(kb.luckyPull or 0)+(kc.socialLuck or 0)local yt=KA*(1+cc("newFind"))*(1+cc("rollSpeed"))
local g3=math.log(Kz)local KB=math.max(tonumber(O:GetAttribute("WaxStations"))or 18,1)local o9=(1+cc("waxSpeed")+cc("longWax"))*(1+(kc.socialWax or 0))
+math.min(kb.waxStir or 0,o3("waxStirPerMinute"))/60/KB local KC=1-(1-cc("headStart"))*(1-(kc.socialHeadStart or 0))
if ka=="farm"then return g3+0.7*math.log(yt)+(tonumber(y.FarmSpeed)or 0.1)*math.log(o9)end if ka=="full"then return g3+0.4*math.log(o9)+0.02*math.log(yt)end
if ka=="glaze"then return F.glazeGain(cc("glaze"),cc("glazeUp"))+0.001*g3 end if ka=="wax"then return-math.log(1-0.5*KC)+0.001*g3+0.001*math.log(o9)end
return g3 end function F.kinds(KD)local yu,o_={},{}for VF,g4 in ipairs(KD)do local yv=g4 .name.."|"..(g4 .variant or"")
local cQ=yu[yv]if not cQ then cQ={name=g4 .name,variant=g4 .variant or"",n=0,ids={}}yu[yv]=cQ o_[#o_+1]=cQ end
cQ.n=cQ.n+1 cQ.ids[#cQ.ids+1]=g4 .id end return o_ end F.SIZE={[""]=0,Big=1,Huge=2}function F.sizeSum(KE)local pa=0 for VG,KF in ipairs(KE)do pa=pa+(F.SIZE[KF.variant or""]or 0)end return pa end
function F.bestKinds(yw,cd,KG,yx,pb)local aW,cR={},{}local KH=not pb and y.HugeFirst~=false local function pc(KI)
local yy,g5={},{}for KJ,pd in ipairs(KI)do yy[KJ]=cd[pd]g5[pd]=(g5[pd]or 0)+1 end local dO=F.score(yw,yy)if yx then for KK,KL in pairs(g5)do dO=dO+1e-7*math.min(KL,yx[KK]or 0)end end
if KH then for KM,KN in pairs(g5)do dO=dO+3e-7*KN*(F.SIZE[cd[KM].variant]or 0)end end if pb then for KO,KP in pairs(g5)do dO=dO-1e-8*KP*pb[cd[KO].variant]end end
return dO end for VH=1,KG do local g6,pe for ke=1,#cd do if(cR[ke]or 0)<cd[ke].n then aW[#aW+1]=ke local yz=pc(aW)
aW[#aW]=nil if not pe or yz>pe+1e-12 then g6,pe=ke,yz end end end if not g6 then break end cR[g6]=(cR[g6]or 0)+1
aW[#aW+1]=g6 if#cd>40 then task.wait()end end for VI=1,6 do task.wait()local yA,yB=false,pc(aW)for pf=1,#aW do
for eV=1,#cd do local kf=aW[pf]if eV~=kf and(cR[eV]or 0)<cd[eV].n then aW[pf]=eV local yC=pc(aW)if yC>yB+1e-9 then cR[kf],cR[eV],yB,yA=cR[kf]-1,(cR[eV]or 0)+1,yC,true
else aW[pf]=kf end end end end if not yA then break end end local yD={}for KQ,KR in ipairs(aW)do yD[KQ]=cd[KR]end
return aW,F.score(yw,yD)end function F.best(KS,KT,KU,kg)kg=kg or{}local pg=F.kinds(KT)local ph={}for yE,KV in ipairs(pg)do for VJ,KW in ipairs(KV.ids)do if kg[tostring(KW)]then ph[yE]=(ph[yE]or 0)+1 end end end
local KX,KY=F.bestKinds(KS,pg,KU,ph)local pj,pk={},{}for VK,KZ in ipairs(KX)do local yF,g7=pg[KZ],nil for VL,pl in ipairs(yF.ids)do if kg[tostring(pl)]and not pj[pl]then g7=pl break end end
if not g7 then for VM,yG in ipairs(yF.ids)do if not pj[yG]then g7=yG break end end end pj[g7]=true pk[#pk+1]=tostring(g7)
end return pk,KY end function F.dream()local yH=D.info()if not(yH and type(yH.Pets)=="table")then return nil end
local pm=F.slots()local yI=F.needFor("").."|"..F.needFor("Big").."|"..pm.."|"..y.TeamNormal..y.TeamFull..y.TeamGlaze..y.TeamWax..tostring(y.DreamAllHuge).."|"..tostring(y.FarmSpeed)
if F.dreamSig==yI and F.dreamT then return F.dreamT end if F.dreaming then return F.dreamT end F.dreaming=true
local K5=pcall(function()local kh={}for VN,K0 in ipairs(D.order())do for VO,K1 in ipairs(y.DreamAllHuge~=false and{"Huge"}or{"","Big","Huge"})do kh[#kh+1]={name=K0,variant=K1,n=pm,ids={}}end
end local g8,pn={},{}for VP,ki in ipairs(F.ROLES)do if y[ki[1]]~=""then local K2,K3=F.bestKinds(ki[2],kh,pm,nil,{[""]=1,Big=F.unit("Big"),Huge=F.unit("Huge")})
local po,kj={},{}for VQ,yJ in ipairs(K2)do po[yJ]=(po[yJ]or 0)+1 end for K4,pp in pairs(po)do local cS=kh[K4]
g8[cS.name]=g8[cS.name]or{[""]=0,Big=0,Huge=0}g8[cS.name][cS.variant]=math.max(g8[cS.name][cS.variant],pp)kj[#kj+1]=(pp>1 and(pp.."x ")or"")..D.nice(cS.name,cS.variant)
end table.sort(kj)pn[#pn+1]={role=ki[2],team=y[ki[1]],names=kj,score=K3}end end F.dreamT,F.dreamTeams,F.dreamSig=g8,pn,yI
end)F.dreaming=false if not K5 then F.dreamSig=nil end return F.dreamT end function F.owned(kk)local yK,pq={},{}
for VR,K6 in ipairs(kk and kk.arriving or{})do yK[tostring(K6)]=true end for VS,cT in ipairs(kk and kk.pets or{})do
if not yK[tostring(cT.id)]then pq[#pq+1]={id=tostring(cT.id),name=cT.name,variant=cT.variant or"",named=cT.named or cT.locked or(cT.nickname and cT.nickname~="")}
end end return pq end function F.have(yL,K7,K8)local bN={[""]=0,Big=0,Huge=0}local yM={}for VT,g9 in ipairs(F.owned(K7))do
yM[g9 .id]=true if g9 .name==yL and bN[g9 .variant]then bN[g9 .variant]=bN[g9 .variant]+1 end end if K8 then for VU,eW in ipairs(D.recent or{})do
if eW.name==yL and not yM[eW.id]and H()-eW.at<20 and bN[eW.variant or""]then bN[eW.variant or""]=bN[eW.variant or""]+1 end
end end return bN,bN[""]+bN.Big*F.unit("Big")+bN.Huge*F.unit("Huge")end function F.goal(yN)local yO=y.Pets[yN]
if yO and tonumber(yO.f)==-1 then return nil,0 end local yP=F.dream()local g_=yP and yP[yN]if not g_ then return nil,0 end
return g_,g_[""]+g_.Big*F.unit("Big")+g_.Huge*F.unit("Huge")end function F.wantMore(ps,VV,yQ)if not yQ then return true end
local pt=y.Pets[ps]if pt and(tonumber(pt.f)==-1 or pt.s)then return true end local K9,K_=F.goal(ps)if not K9 then return true end
local VW,La=F.have(ps,yQ,true)return La<K_+F.need()end function F.status(ha,yR)if not yR then return nil end local yS=y.Pets[ha]
if yS and tonumber(yS.f)==-1 then return"KEEP: never fused"end local dP,yT=F.goal(ha)if not dP then return F.dream()and"in no best team: bought as ticked"or nil end
local pu,Lb=F.have(ha,yR)local dQ={}if dP.Huge>0 then dQ[#dQ+1]=("Huge %d/%d"):format(pu.Huge,dP.Huge)end if dP.Big>0 then dQ[#dQ+1]=("Big %d/%d"):format(pu.Big,dP.Big)end
if dP[""]>0 then dQ[#dQ+1]=("plain %d/%d"):format(pu[""],dP[""])end local Lc=F.blocked and F.blocked[ha]and(" | "..F.blocked[ha])or""
return("%s | %d/%d copies%s"):format(table.concat(dQ," "),math.min(Lb,yT),yT,Lc)end function F.wear(pv)local pw={}
for VX,Ld in ipairs(pv)do pw[tostring(Ld)]=true end for VY=1,3 do local eX=D.data()if not eX then return false end
for VZ,yU in ipairs(eX.equipped or{})do if not pw[tostring(yU)]then D.call("unequip",yU)task.wait(0.3)end end
eX=D.data()local yV={}for V0,Le in ipairs(eX.equipped or{})do yV[tostring(Le)]=true end for V1,yW in ipairs(pv)do
if not yV[tostring(yW)]then D.call("equip",yW)task.wait(0.3)end end task.wait(0.4)eX=D.data()local px,yX=0,true
for V2,Lf in ipairs(eX.equipped or{})do px=px+1 if not pw[tostring(Lf)]then yX=false end end if yX and px==#pv then return true end
end return false end function F.saveTeam(yY,yZ)if not F.wear(yZ)then return false,"could not put the pets on"end
local Lg=J.teams()local dR for Lh,Li in ipairs(Lg)do if Li.name==yY then dR=Lh break end end local eY if dR then
eY=D.call("teamSave",dR)else eY=D.call("teamNew")if type(eY)=="table"and eY.ok and eY.index then dR=eY.index task.wait(0.3)
D.call("teamRename",{index=dR,name=yY})end end task.wait(0.4)local py=D.data()local y0=py and py.teams and dR and py.teams[dR]
if not y0 then return false,"the game did not save it"end local y1={}for V3,Lj in ipairs(y0 .pets or{})do y1[tostring(Lj)]=true end
for V4,Lk in ipairs(yZ)do if not y1[tostring(Lk)]then return false,"saved, but not with these pets"end end return true
end F.ROLES={{"TeamNormal","farm"},{"TeamFull","full"},{"TeamGlaze","glaze"},{"TeamWax","wax"}}function F.quiet()
if J.placing or J.glazeSoon()then return false end local Ll=D.srv()for V5,Lm in ipairs(J.list or{})do if Lm.ends-Ll<(y.GlazeLead or 45)+90 then return false end end
return true end function F.plan()local hb=D.data()if not hb then return{}end local y2={}for V6,Ln in ipairs(hb.arriving or{})do y2[tostring(Ln)]=true end
local hc={}for V7,kl in ipairs(hb.pets or{})do if not y2[tostring(kl.id)]then hc[#hc+1]={id=tostring(kl.id),name=kl.name,variant=kl.variant or""}end
end local pz={}for V8,y3 in ipairs(hc)do pz[y3 .id]=y3 end local y4=tonumber(hb.slots)or 3 local pA,y5={},{}for V9,km in ipairs(F.ROLES)do
local hd=y[km[1]]if hd~=""and not y5[hd]then y5[hd]=true local pB,eZ,y6={},{},false for V_,y7 in ipairs(hb.teams or{})do
if y7 .name==hd then for Wa,Lo in ipairs(y7 .pets or{})do local pC=pz[tostring(Lo)]if pC then pB[pC.id]=true eZ[#eZ+1]=pC else y6=true end
end end end local kn,pD=F.best(km[2],hc,y4,pB)local pE=F.score(km[2],eZ)local y8=#kn==#eZ for Wb,Lp in ipairs(kn)do if not pB[Lp]then y8=false end end
local pF={}for Wc,Lq in ipairs(kn)do pF[#pF+1]=pz[tostring(Lq)]end local Lr=y.HugeFirst~=false and F.sizeSum(pF)>F.sizeSum(eZ)and pD>=pE-1e-6
if not y8 and(y6 or#eZ<math.min(y4,#hc)or pD>pE+1e-4 or Lr)then pA[#pA+1]={team=hd,role=km[2],ids=kn,gain=pD-pE}
end end end return pA end function F.rebuild(Ls)local y9=F.plan()if#y9==0 then F.buildMsg="teams are already the best your pets allow"return true end
if not F.quiet()then F.buildMsg="a wax finishes soon - rebuilding the teams after it"return false end J.editing,J.editingSince=true,H()
local ko=true local Lw,Lx=pcall(function()for Wd,he in ipairs(y9)do local Lt,Lu=F.saveTeam(he.team,he.ids)local y_=D.data()
local pG={}for We,Lv in ipairs(he.ids)do for Wf,pH in ipairs(y_ and y_.pets or{})do if tostring(pH.id)==Lv then pG[#pG+1]=D.nice(pH.name,pH.variant)end
end end if Lt then K(("TEAM %s rebuilt (%s): %s"):format(he.team,Ls or"pets changed",table.concat(pG,", ")))else ko=false K(("TEAM %s: %s"):format(he.team,tostring(Lu)))end
end end)J.editing,J.nextTry=false,0 if not Lw then ko=false K("TEAM BUILD ERR "..tostring(Lx))end F.builds=F.builds+1
F.buildMsg=ko and("teams rebuilt "..os.date("%H:%M"))or"a team could not be saved - see the log"return ko end
function F.roleScores(za)local cU={}for Wg,zb in ipairs(za)do cU[#cU+1]=zb.name..zb.variant end table.sort(cU)
cU=table.concat(cU,",")F.rsCache=F.rsCache or{}if F.rsCache[cU]then return F.rsCache[cU]end local Ly,Lz,pI=F.kinds(za),F.slots(),{}
for Wh,pJ in ipairs(F.ROLES)do if y[pJ[1]]~=""then local Wi,LA=F.bestKinds(pJ[2],Ly,Lz)pI[pJ[2]]=LA end end F.rsN=(F.rsN or 0)+1
if F.rsN>40 then F.rsCache,F.rsN={},0 end F.rsCache[cU]=pI return pI end function F.noLoss(zc,LB,LC,LD)local zd,hf={},{}
for Wj,LE in ipairs(LB)do zd[LE]=true end for Wk,ze in ipairs(zc)do if not zd[ze.id]then hf[#hf+1]=ze end end
hf[#hf+1]={id="new",name=LC,variant=LD}local LF,zf=F.roleScores(zc),F.roleScores(hf)local zg=false for pK,zh in pairs(LF)do
if(zf[pK]or-math.huge)<zh-1e-6 then return false,pK end if(zf[pK]or 0)>zh+1e-6 then zg=true end end return true,zg
end F.ROLENAME={farm="farm",full="full",glaze="glaze",wax="wax"}function F.fuseTick()if not y.AutoFuse or J.editing then return end
local hg=D.data()if not hg then return end local zi=F.owned(hg)local kp,hh={},{}for Wl,LG in ipairs(hg.teams or{})do for Wm,LH in ipairs(LG.pets or{})do kp[tostring(LH)]=true end end
for Wn,LI in ipairs(hg.equipped or{})do hh[tostring(LI)]=true end F.failUntil,F.blocked=F.failUntil or{},{}for Wo,a_ in ipairs(D.order())do
local kq=F.goal(a_)if kq then local pL=F.have(a_,hg)for Wp,ce in ipairs({"Big",""})do local e0,pM=F.nextOf(ce),F.needFor(ce)
local LJ=(ce=="Big"and pL.Huge<kq.Huge)or(ce==""and pL.Big<kq.Big+F.needFor("Big")*math.max(0,kq.Huge-pL.Huge))
local hi={}for Wq,pN in ipairs(zi)do if pN.name==a_ and pN.variant==ce then hi[#hi+1]=pN end end if LJ and#hi>=pM and H()>=(F.failUntil[a_..ce]or 0)then
table.sort(hi,function(kr,kt)local zj=(hh[kr.id]and 4 or 0)+(kp[kr.id]and 2 or 0)+(kr.named and 1 or 0)local zk=(hh[kt.id]and 4 or 0)+(kp[kt.id]and 2 or 0)+(kt.named and 1 or 0)
if zj~=zk then return zj<zk end return kr.id<kt.id end)local dS,pO,zl={},{},false for e1=1,pM do dS[e1]=hi[e1].id
if hh[dS[e1]]then pO[#pO+1]=dS[e1]end if hh[dS[e1]]or kp[dS[e1]]then zl=true end end local LK,zm=F.noLoss(zi,dS,a_,e0)
if not LK then F.blocked[a_]=("%s waits: it would weaken the %s team now"):format(e0,F.ROLENAME[zm]or tostring(zm))
elseif zl and not F.quiet()then F.blocked[a_]=e0 .." fuse waits for a quiet moment"F.fuseMsg=("%s %s waits: a wax finishes soon"):format(e0,D.nice(a_))
return else J.editing,J.editingSince=true,H()for Wr,LL in ipairs(pO)do D.call("unequip",LL)task.wait(0.3)end local ku=D.call("fuse",{ids=dS})
J.editing,J.nextTry=false,0 if type(ku)=="table"and ku.ok then F.fused=F.fused+1 F.dirtyAt=H()K(("FUSED %d %s -> %s"):format(pM,D.nice(a_,ce),D.nice(a_,e0)))
F.fuseMsg=("fused a %s %s"):format(D.nice(a_,e0),os.date("%H:%M"))else F.failUntil[a_..ce]=H()+120 K(("fuse %s failed: %s"):format(D.nice(a_,ce),type(ku)=="table"and tostring(ku.reason or"no reason given")or"no answer"))
end return end end end end end end function F.tick()pcall(F.fuseTick)if not y.AutoBuild or not y.Teams then return end
local zn=D.data()if not zn then return end local dT={}for Ws,LM in ipairs(zn.pets or{})do dT[#dT+1]=tostring(LM.id)end
table.sort(dT)dT=table.concat(dT,",")if dT~=F.sig then F.sig,F.dirtyAt=dT,H()end local LN=(F.dirtyAt and H()-F.dirtyAt>8)or H()-(F.lastBuild or 0)>900
if LN and not J.editing then local LO=F.rebuild(F.dirtyAt and"pets changed"or"check")if LO then F.dirtyAt,F.lastBuild=nil,H()end
end end o.bb,o.fx,o.post,o.hud=setmetatable({},{__mode="k"}),setmetatable({},{__mode="k"}),{},{}o.watch=setmetatable({},{__mode="k"})
o.mem,o.memPeak,o.fps=0,0,0 function o.isFx(dU)return dU:IsA("ParticleEmitter")or dU:IsA("Trail")or dU:IsA("Beam")or dU:IsA("Fire")or dU:IsA("Smoke")
or dU:IsA("Sparkles")or dU:IsA("Light")end function o.muteOne(cf)if not y.Lite or not cf.Parent then return end
local kv=(cf:IsA("BillboardGui")and o.bb)or(o.isFx(cf)and o.fx)or nil if not kv or kv[cf]~=nil then return end
if kv==o.fx and o.gameLow and not cf:IsA("Beam")then return end kv[cf]=cf.Enabled if cf.Enabled then cf.Enabled=false end
end function o.sweep()if o.sweeping then return end o.sweeping=true pcall(o.sweepRun)o.sweeping=false end function o.sweepRun()
local pP={}for Wt,LP in ipairs({o.bb,o.fx})do for LQ in pairs(LP)do pP[#pP+1]=LQ end end local zo=os.clock()for LR,hj in ipairs(pP)do
if y.Lite and hj.Parent and hj.Enabled then local LS=o.bb[hj]~=nil and o.bb or o.fx LS[hj]=true hj.Enabled=false
end if LR%200==0 and os.clock()-zo>0.002 then task.wait()zo=os.clock()end end end function o.lite(zp)y.Lite=zp
if zp then task.spawn(function()for LT,LU in ipairs(aw:GetDescendants())do if not y.Lite then return end pcall(o.muteOne,LU)
if LT%600==0 then task.wait()end end end)if not o.addConn then o.queue,o.muteI={},1 o.addConn=aA(aw.DescendantAdded:Connect(function(pQ)
if y.Lite and(pQ:IsA("BillboardGui")or o.isFx(pQ))then o.queue[#o.queue+1]=pQ end end))end local pR=game:GetService("Lighting")
for Wu,hl in ipairs(pR:GetChildren())do if hl:IsA("PostEffect")and hl.Enabled and o.post[hl]==nil then o.post[hl]=true hl.Enabled=false end
end pcall(function()o.oldShadows=o.oldShadows==nil and pR.GlobalShadows or o.oldShadows pR.GlobalShadows=false end)
pcall(function()o.oldDeco=o.oldDeco==nil and aw.Terrain.Decoration or o.oldDeco aw.Terrain.Decoration=false end)
task.spawn(o.extras,true)else o.extras(false)for Wv,LV in pairs(o.watch)do pcall(function()LV:Disconnect()end)end
for zq,LW in pairs(o.bb)do pcall(function()if zq.Parent then zq.Enabled=LW end end)end for zr,LX in pairs(o.fx)do pcall(function()if zr.Parent then zr.Enabled=LX end end)end
for zs in pairs(o.post)do pcall(function()if zs.Parent then zs.Enabled=true end end)end o.bb,o.fx=setmetatable({},{__mode="k"}),setmetatable({},{__mode="k"})
o.watch,o.post,o.queue,o.muteI=setmetatable({},{__mode="k"}),{},{},1 local LY=game:GetService("Lighting")if o.oldShadows~=nil then pcall(function()LY.GlobalShadows=o.oldShadows end)o.oldShadows=nil end
if o.oldDeco~=nil then pcall(function()aw.Terrain.Decoration=o.oldDeco end)o.oldDeco=nil end end end function o.fxPatch(zt)
local LZ,pS=pcall(function()return require(aq:FindFirstChild("Packages"):FindFirstChild("ClientEffects"))end)
if not LZ or type(pS)~="table"then return end if zt and not o.ceOld then o.ceOld={}for Ww,zu in ipairs({"Fireworks","Confetti"})do
local kw=pS[zu]if type(kw)=="table"and type(kw.Play)=="function"then o.ceOld[zu]=kw.Play pcall(function()kw.Play=function()return{Pieces={},Destroyed=true,Destroy=function()end}end end)
end end elseif not zt and o.ceOld then for L0,L1 in pairs(o.ceOld)do pcall(function()pS[L0].Play=L1 end)end o.ceOld=nil
end end function o.topsFind()if o.tc then return o.tc end if type(getgc)~="function"or type(hookfunction)~="function"then return nil end
local pT,kx for Wx,hm in ipairs(getgc(false))do if type(hm)=="function"and(type(islclosure)~="function"or islclosure(hm))then
local L2,zv,zw=pcall(debug.info,hm,"sn")if L2 and type(zv)=="string"and zv:find("ToppingCullHandler",1,true)then
if zw=="poll"then pT=hm elseif zw=="retarget"then kx=hm end end end end if not(pT and kx)then return nil end local L3,ky=pcall(debug.getupvalues,kx)
local zx=L3 and type(ky)=="table"and ky[3]if type(zx)~="function"or debug.info(zx,"n")~="targetFor"or(ky[1]~=nil and type(ky[1])~="number")then return nil end
o.tc={poll=pT,re=kx}return o.tc end function o.tops(zy)local be=o.topsFind()if not be then return false end if zy and not be.old then
local L4,L5=pcall(hookfunction,be.poll,function()end)if not L4 then return false end be.old=L5 pcall(debug.setupvalue,be.re,1,-1000)
pcall(be.re)elseif not zy and be.old then local L6=type(restorefunction)=="function"and pcall(restorefunction,be.poll)
if not L6 then pcall(hookfunction,be.poll,be.old)end be.old=nil pcall(be.poll)end return true end o.lit,o.boardsOff={},{}
function o.lights(L7)local zz=aw:FindFirstChild("Plots")local zA=os.clock()if L7 then for Wy,L8 in ipairs(zz and zz:GetChildren()or{})do
local zB=L8:FindFirstChild("SkinProps")local zC=zB and zB:FindFirstChild("FairyLights")for Wz,zD in ipairs(zC and zC:GetChildren()or{})do
for WA,hn in ipairs(zD:GetChildren())do if hn:IsA("BasePart")and(hn.Name=="Bulb"or hn.Name=="Wire")then o.lit[hn]=zD hn.Parent=nil end
end if os.clock()-zA>0.002 then task.wait()zA=os.clock()end end end for WB,L9 in ipairs({"Leaderboards","ClanBoard"})do
local pU=aw:FindFirstChild(L9)if pU then o.boardsOff[pU]=true pU.Parent=nil end end else for L_,zE in pairs(o.lit)do pcall(function()if zE.Parent then L_.Parent=zE end end)end
for zF in pairs(o.boardsOff)do pcall(function()if not zF.Parent then zF.Parent=aw end end)end o.lit,o.boardsOff={},{}
end end o.reel={}function o.rollFx(Ma)if Ma then local zG=aq:FindFirstChild("Remotes")if not zG or type(getconnections)~="function"then return end
for WC,Mb in ipairs({"SquishyRollAnimation","CountSquishyStack"})do local zH=zG:FindFirstChild(Mb)local zI,zJ=false,nil
if zH then zI,zJ=pcall(getconnections,zH.OnClientEvent)end for WD,kz in ipairs(zI and zJ or{})do local pV=""pcall(function()pV=debug.info(kz.Function,"s")end)
if type(pV)=="string"and pV:find("SquishyHandler",1,true)and not o.reel[kz]then if pcall(function()kz:Disable()end)then o.reel[kz]=true end
end end end else for Mc in pairs(o.reel)do pcall(function()Mc:Enable()end)end o.reel={}end end o.quiet={}function o.quietPlots(Md)
if not Md then for WE,Me in pairs(o.quiet)do pcall(function()Me:Enable()end)end o.quiet={}return end if type(getconnections)~="function"then return end
local function pW(Mf,Mg)local Mh,Mi=pcall(getconnections,Mf)for WF,kA in ipairs(Mh and Mi or{})do local pX=""
pcall(function()pX=debug.info(kA.Function,"s")end)local pY=kA.Function if pY and type(pX)=="string"and pX:find(Mg,1,true)and not o.quiet[pY]then
if pcall(function()kA:Disable()end)then o.quiet[pY]=kA end end end end local zK=aw:FindFirstChild("Plots")for WG,kB in ipairs(zK and zK:GetChildren()or{})do
if kB~=j.plot then pW(kB:GetAttributeChangedSignal("StackBandScale"),"ToppingCullHandler")local zL,zM=kB:FindFirstChild("WaxStations"),kB:FindFirstChild("SquishyStack")
if zL then pW(zL.DescendantAdded,"LocalToppingsHandler")end if zM then pW(zM.ChildAdded,"LocalToppingsHandler")end
end end end function o.litPrune()for zN,Mj in pairs(o.lit)do if not Mj:IsDescendantOf(game)then o.lit[zN]=nil pcall(function()zN:Destroy()end)end
end end function o.passText()local aM=function(Mk)return O:GetAttribute(Mk)end local pZ={}local function cV(Ml,Mm)pZ[#pZ+1]=(Ml and"[x] "or"[  ] ")..Mm end
cV(aM("VIP")==true,"VIP: money x1.5, offline +50%")cV(aM("AutoRoll")==true,"Auto Roll: the farm sets what it stops on"..(aM("AutoRoll")==true and""or" (without it nothing rolls: the farm never pulls)"))
local Mn=aM("SuperFastWax")==true and"Super Fast Wax: waxes take half the time"or(aM("FastWax")==true and"Fast Wax: waxes take 2/3 of the time")or"Fast Wax / Super Fast Wax: no"
cV(aM("FastWax")==true or aM("SuperFastWax")==true,Mn.." (the farm times by the game's own timers)")local zO=(aM("FusePass")==true and"Fuse Pass")or(aM("FusePass4")==true and"Fuse Pass 4")or(aM("FusePass5")==true and"Fuse Pass 5")or nil
cV(zO~=nil,("%s: %d per fuse, %d Bigs -> Huge"):format(zO or"Fuse pass",F.needFor(""),F.needFor("Big")))local kC=D.data()
local Mo=tonumber(kC and kC.maxOwned)or 60 cV(aM("PetInventory50")==true or aM("PetInventory100")==true,("Pet bag: %d / %d pets%s"):format(kC and#(kC.pets or{})or 0,Mo,(aM("PetInventory50")==true and aM("PetInventory100")==true)and" (both bag passes)"or""))
local zP=tonumber(aM("PetEquipBought"))or 0 cV(zP>0,("Pet slots: %d worn (%d of 3 extra slots bought)"):format(F.slots(),zP))
local zQ=tonumber(aM("PetWishCredits"))or 0 if zQ>0 then cV(true,("%d free wishes: used before cash"):format(zQ))end
local zR=tonumber(aM("FinishAllCredits"))or 0 if zR>0 then cV(true,("%d finish-all credits (yours to use)"):format(zR))end
return table.concat(pZ,"\n")end function o.extras(kD)pcall(o.quietPlots,kD and j.plot~=nil)pcall(o.fxPatch,kD)
pcall(o.tops,kD)pcall(o.lights,kD)end o.MINE={SABFarmGui=true,SABToggle=true,SABError=true,SAB_Bridge=true,SABBlack=true}
function o.hideHud(zS)y.HideHud=zS local p0=O:FindFirstChildOfClass("PlayerGui")if not p0 then return end if zS then
for WH,ho in ipairs(p0:GetChildren())do if ho:IsA("ScreenGui")and not o.MINE[ho.Name]and ho.Enabled then o.hud[ho]=true ho.Enabled=false end
end if not o.hudConn then o.hudConn=aA(p0 .ChildAdded:Connect(function(hp)if y.HideHud and hp:IsA("ScreenGui")and not o.MINE[hp.Name]then
task.defer(function()if y.HideHud and hp.Enabled then o.hud[hp]=true hp.Enabled=false end end)end end))end else
for zT in pairs(o.hud)do pcall(function()if zT.Parent then zT.Enabled=true end end)end o.hud={}end end o.CAPS={0,30,15,10}
function o.cap(p1)y.FpsCap=p1 local zU=(type(setfpscap)=="function"and setfpscap)or(type(set_fps_cap)=="function"and set_fps_cap)
if not zU then return false end return pcall(zU,p1==0 and 60 or p1)end o.unseen=setmetatable({},{__mode="k"})
function o.hideOne(aF)if aF:IsA("BasePart")or aF:IsA("Decal")or aF:IsA("Texture")then if aF.Transparency<1 then o.unseen[aF]=aF.Transparency aF.Transparency=1 end
elseif aF:IsA("BillboardGui")or aF:IsA("SurfaceGui")or aF:IsA("ParticleEmitter")or aF:IsA("Beam")or aF:IsA("Trail")or aF:IsA("Light")or aF:IsA("Fire")or aF:IsA("Smoke")or aF:IsA("Sparkles")then
if aF.Enabled then o.unseen[aF]=true aF.Enabled=false end end end function o.notMine(Mp)return y.HideMine or(j.plot and not Mp:IsDescendantOf(j.plot))end
o.hideQ,o.hideI={},1 o.dropQ,o.dropI,o.dropped,o.dropSeen={},1,0,setmetatable({},{__mode="k"})function o.dropIt(kE)
local p2=kE.Parent local p3=p2 and p2 .Name=="SquishyStack"and p2 .Parent if p3 and p3~=j.plot and j.plot and p3 .Parent==j.plot.Parent and not o.dropSeen[kE]then
o.dropSeen[kE]=true o.dropQ[#o.dropQ+1]={kE,H()+3}end end function o.dropScan()local zV=j.plot and j.plot.Parent
if not(y.HideBases and zV)then return end for WI,zW in ipairs(zV:GetChildren())do local zX=zW~=j.plot and zW:FindFirstChild("SquishyStack")
for WJ,Mq in ipairs(zX and zX:GetChildren()or{})do o.dropIt(Mq)end end end function o.dropStep(Mr)local p4=o.dropQ
while o.dropI<=#p4 and os.clock()-Mr<0.003 do local p5=p4[o.dropI]if p5[2]>H()then break end o.dropI=o.dropI+1
if y.HideBases and p5[1].Parent then pcall(function()p5[1]:Destroy()end)o.dropped=o.dropped+1 end end if o.dropI>#p4 then o.dropQ,o.dropI={},1 end
end function o.hideStep()local p6=os.clock()local hq=o.queue if y.Lite and hq and#hq>0 then o.muteI=o.muteI or 1
while o.muteI<=#hq and os.clock()-p6<0.0015 do pcall(o.muteOne,hq[o.muteI])o.muteI=o.muteI+1 end if o.muteI>#hq then o.queue,o.muteI={},1 end
end if o.dropI<=#o.dropQ then pcall(o.dropStep,p6)end local kF=o.hideQ if o.hideI>#kF then return end while o.hideI<=#kF and os.clock()-p6<0.004 do
local p7=kF[o.hideI]o.hideI=o.hideI+1 if y.HideBases and p7 .Parent and o.notMine(p7)then pcall(o.hideOne,p7)end
end if o.hideI>#kF then o.hideQ,o.hideI={},1 end end o.BASES={[0]="BASES: ALL DRAWN","BASES: OTHERS HIDDEN","BASES: ALL HIDDEN"}
function o.basesMode()return y.HideBases and(y.HideMine and 2 or 1)or 0 end function o.setBases(zY)if y.HideBases then o.bases(false)end
y.HideMine=zY==2 if zY>0 then o.bases(true)end end function o.bases(zZ)y.HideBases=zZ local p8=aw:FindFirstChild("Plots")
if not p8 then return end if zZ then task.spawn(function()local p9=0 for WK,kG in ipairs(p8:GetChildren())do local z0=kG~=j.plot and j.plot and kG:FindFirstChild("SquishyStack")
for WL,Ms in ipairs(z0 and z0:GetChildren()or{})do o.dropIt(Ms)end if kG~=j.plot or y.HideMine then for WM,Mt in ipairs(kG:GetDescendants())do
if not y.HideBases then return end pcall(o.hideOne,Mt)p9=p9+1 if p9%600==0 then task.wait()end end end end end)
if not o.basesConn then o.basesConn=aA(p8 .DescendantAdded:Connect(function(e2)if y.HideBases and o.notMine(e2)then
pcall(o.hideOne,e2)o.hideQ[#o.hideQ+1]=e2 if e2 .Parent and e2 .Parent.Name=="SquishyStack"then o.dropIt(e2)end
end end))end else for p_,z1 in pairs(o.unseen)do pcall(function()if not p_.Parent then return end if type(z1)=="number"then p_.Transparency=z1 else p_.Enabled=true end
end)end o.unseen=setmetatable({},{__mode="k"})end end function o.blackOn(Mu)local qa=O:FindFirstChildOfClass("PlayerGui")
local bO=qa and qa:FindFirstChild("SABBlack")if not Mu then if bO then bO:Destroy()end return end if bO then return end
bO=Instance.new("ScreenGui")bO.Name,bO.ResetOnSpawn,bO.IgnoreGuiInset,bO.DisplayOrder="SABBlack",false,true,-1000
local e3=Instance.new("Frame")e3 .Name,e3 .Size,e3 .BorderSizePixel="Black",UDim2 .fromScale(1,1),0 e3 .BackgroundColor3,e3 .BackgroundTransparency=Color3 .new(0,0,0),0
e3 .Parent=bO bO.Parent=qa end function o.render(qb)y.NoRender=qb pcall(function()game:GetService("RunService"):Set3dRenderingEnabled(not qb)end)
pcall(o.blackOn,qb and y.RenderBlack~=false)end o.CALM={"LocalScript.SquishyHandler","LocalScript.GlazeHandler","LocalScript.ConveyorHandler","LocalScript.DeckHandler",
"PetHandler.Walker","PetHandler.Animator","PetHandler.Meadow","FloorTeleportHandler.SignDodge","BaseSkinHandler.Cannon","BaseSkinHandler.TeleportPads"}
o.calmed,o.calmedF={},setmetatable({},{__mode="k"})function o.calmScan()if not y.Calm or type(getconnections)~="function"then return 0 end
local Mv=game:GetService("RunService")local qc=0 for WN,Mw in ipairs({"RenderStepped","PreRender","Heartbeat","Stepped"})do
local Mx,z2=pcall(function()return Mv[Mw]end)local z3,qe=false,nil if Mx and z2 then z3,qe=pcall(getconnections,z2)end
if z3 and type(qe)=="table"then for WO,kH in ipairs(qe)do local qf=""pcall(function()local z4=getfenv(kH.Function).script qf=z4 and z4:GetFullName()or""end)
if qf~=""then for WP,My in ipairs(o.CALM)do if qf:find(My,1,true)then local qg=kH.Function if qg and not o.calmedF[qg]and pcall(function()kH:Disable()end)then
o.calmedF[qg]=true o.calmed[#o.calmed+1]=kH qc=qc+1 end break end end end end end end if#o.calmed>200 then local qh={}for Mz=#o.calmed-49,#o.calmed do qh[#qh+1]=o.calmed[Mz]end o.calmed=qh
end return qc end function o.walker()local MA,qi=pcall(function()return require(O.PlayerScripts.LocalScript.PetHandler.Walker)end)
return(MA and type(qi)=="table"and type(qi.walkTo)=="function")and qi or nil end function o.walkers(MB)local z5={}
local MC,MD=pcall(debug.getupvalues,MB.destroy)for WQ,z6 in ipairs(MC and MD or{})do if type(z6)=="table"then
for kI in pairs(z6)do if type(kI)=="table"and rawget(kI,"model")~=nil and rawget(kI,"position")~=nil then z5[kI]=true end end
end end return z5 end function o.walkPatch(z7)local hr=o.walker()if not hr then return 0 end if z7 and not o.wkOld then
local z8=hr.walkTo o.wkOld=z8 hr.walkTo=function(hs,ht,ME,qj)local MF=ht~=nil and pcall(function()return ht.X+ht.Z end)
if not y.Calm or not MF then return z8(hs,ht,ME,qj)end hs.target,hs.onArrive=nil,nil pcall(function()hs:teleport(ht)hs:render(0)end)
if qj then task.spawn(qj)end end elseif not z7 then if o.wkOld then hr.walkTo,o.wkOld=o.wkOld,nil end return 0
end local qk=0 for ba in pairs(o.walkers(hr))do if ba.target and not ba.destroyed then local z9=ba.model and ba.model:FindFirstChild("Body")and ba.model.Body:FindFirstChild("PetBillboard")
local z_=z9 and z9:FindFirstChild("TimerLabel",true)if z_ and tostring(z_.Text):find("'s plot!",1,true)then pcall(function()ba:destroy()end)
pcall(function()ba.model:Destroy()end)else local MG,Aa=ba.target,ba.onArrive ba.target,ba.onArrive=nil,nil pcall(function()ba:teleport(MG)ba:render(0)end)
if Aa then task.spawn(Aa)end end qk=qk+1 end end return qk end function o.calm(Ab)y.Calm=Ab if Ab then local MH=o.calmScan()
local ql=0 pcall(function()ql=o.walkPatch(true)end)K(("NO ANIMATIONS: %d of the game's animation loops switched off%s"):format(MH,ql>0 and(", "..ql.." stuck pet walks cleared")or""))
else for WR,MI in ipairs(o.calmed)do pcall(function()MI:Enable()end)end o.calmed,o.calmedF={},setmetatable({},{__mode="k"})
pcall(o.walkPatch,false)end end function o.restoreAll()pcall(o.unpin)pcall(o.calm,false)if y.HideBases then pcall(o.bases,false)end
if Q.arPaused then pcall(Q.resume,"script stopped")end pcall(o.lite,false)pcall(o.hideHud,false)pcall(function()game:GetService("RunService"):Set3dRenderingEnabled(true)end)
pcall(o.blackOn,false)if(y.FpsCap or 0)~=0 then pcall(o.cap,0)end end function o.rejoinSame(Ac)if j.rejoining then return end
K("REJOIN this server ("..Ac..")")pcall(iT)if j.autoload then pcall(eE,j.autoload)end vB()local MJ=pcall(function()
game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId,game.JobId,O)end)task.delay(25,function()if j.alive then gk(Ac..", same server failed")end end)
return MJ end function o.tick()if y.Lite then task.spawn(o.sweep)end if y.HideBases and H()-(o.dropAt or 0)>5 then o.dropAt=H()pcall(o.dropScan)end
if y.Lite and H()-(o.extraAt or 0)>5 then o.extraAt=H()o.gameLow=O:GetAttribute("GraphicsLow")==true pcall(o.litPrune)
pcall(o.lights,true)pcall(o.fxPatch,true)if j.plot then pcall(o.quietPlots,true)end if not next(o.reel)then pcall(o.rollFx,true)end
if not(o.tc and o.tc.old)and H()-(o.topsTry or-100)>60 then o.topsTry=H()pcall(o.tops,true)end end local Ad=y.Lite and j.plot and j.plot:FindFirstChild("WaxStations")
if Ad then for WS,MK in ipairs(Ad:GetChildren())do local Ae=MK:FindFirstChild("SquishyPlaceHolder")local dV=Ae and Ae:FindFirstChild("TimerGui")
if dV and dV:IsA("BillboardGui")then if o.bb[dV]==nil then pcall(o.muteOne,dV)elseif dV.Enabled then o.bb[dV]=true dV.Enabled=false end
end end end local ML,e4=pcall(function()return game:GetService("Stats"):GetTotalMemoryUsageMb()end)if ML and type(e4)=="number"then
o.mem=e4 o.memPeak=math.max(o.memPeak,e4)if H()-(o.memRealAt or-100)>=30 then o.memRealAt=H()pcall(function()
local MM,kJ=game:GetService("Stats"),0 for WT,MN in ipairs(Enum.DeveloperMemoryTag:GetEnumItems())do kJ=kJ+MM:GetMemoryUsageMbForTag(MN)end
if kJ>0 then o.memReal=kJ end end)end if(y.MemLimit or 0)>0 and e4>y.MemLimit then o.over=(o.over or 0)+((e4>y.MemLimit+250)and 20 or 1)
if o.over>=20 and not j.busy then o.over=-600 o.rejoinSame(("memory %d MB > %d MB"):format(e4,y.MemLimit))end
elseif(o.over or 0)>0 then o.over=0 end end if H()-(o.noteAt or 0)>1800 then o.noteAt=H()K(("health: %d fps, %d MB (peak %d)%s"):format(math.floor(o.fps+0.5),o.mem,o.memPeak,o.memReal and(", really %.1f GB"):format(o.memReal/1024)or""))
end end j.sellWords={"sell","trash","discard","dispose","bin"}local function qm(kK)if type(kK)~="string"then return false end
kK=kK:lower()for WU,MO in ipairs(j.sellWords)do if kK:find(MO,1,true)then return true end end return false end
local function MP()local Af=aq:FindFirstChild("Remotes")local qo=Af and Af:FindFirstChild("SellSquishy")if not(qo and qo:IsA("RemoteEvent"))then return false end
if not pcall(function()qo:FireServer()end)then return false end return aE(function()return al()==nil end,1.5)
end local function MQ()if j.sellSpot and j.sellSpot.Parent then return j.sellSpot end if H()-j.sellSearchAt<20 then return nil end
j.sellSearchAt=H()local Ag=aG()local Ah=Ag and Ag.HumanoidRootPart.Position local hu,Ai for WV,e5 in ipairs((j.plot or aw):GetDescendants())do
if e5:IsA("ProximityPrompt")and(qm(e5 .ActionText)or qm(e5 .ObjectText)or qm(e5 .Name))then local Aj=uy(e5)local qp=(Aj and Ah)and(Aj-Ah).Magnitude or 1e9
if qp<=400 and(not hu or qp<Ai)then hu,Ai=e5,qp end end end j.sellSpot=hu j.noSellSpot=(hu==nil)return hu end
local function qq()local kL=al()if not kL then j.holding=false return false end if a0(kL)then return false end
if E.isLimited(kL)then return false end local qr=ax(aa(kL))if MP()then j.sold,j.holding,j.sellFails=j.sold+1,false,0
j.carryBlind,j.attrStale=H()+2.5,0 K("SOLD "..qr)return true end local e6=MQ()if e6 then local Ak=f7(e6)if Ak then
dx(Ak,e6)local Al=al()if Al and not a0(Al)then local MR,MS=gr(e6,function()return al()==nil end,function()return e6 .Enabled end)
if MR then j.sold,j.holding,j.sellFails=j.sold+1,false,0 K(("SOLD %s at %s via %s"):format(qr,iO(e6),MS))return true
end end end end j.sellFails=j.sellFails+1 K("could not sell "..qr.." ("..j.sellFails..")")return false end local MT={"bounce","lift","lever","wheel","holder","waxstation","squishystack","shadow","crate","skin"}
local function MU(e7)local kM=iO(e7):lower()for WW,MV in ipairs(MT)do if kM:find(MV,1,true)then return 0 end end
local bP,aI=e7 .Name:lower(),0 local function bw(MW,MX)return MW:find(MX,1,true)~=nil end if bw(bP,"collect")then aI=aI+60 end
if bw(bP,"cash")or bw(bP,"money")then aI=aI+45 end if bw(bP,"income")or bw(bP,"claim")then aI=aI+35 end if bw(bP,"coin")or bw(bP,"earn")or bw(bP,"green")then aI=aI+20 end
if bP=="pad"or bP=="touch"then aI=aI+25 end if aI==0 and(bw(kM,"collect")or bw(kM,"cash")or bw(kM,"money"))then aI=25 end
if aI==0 then return 0 end local hv=e7 .Color if hv.G>0.5 and hv.G>hv.R*1.4 and hv.G>hv.B*1.4 then aI=aI+15 end
if math.min(e7 .Size.X,e7 .Size.Y,e7 .Size.Z)<2 then aI=aI+5 end return aI end local function MY()if j.padPart and j.padPart.Parent then return j.padPart end
if not j.plot or H()-j.padSearchAt<20 then return nil end j.padSearchAt=H()local kN,hw,qs={},nil,29 for WX,kO in ipairs(j.plot:GetDescendants())do
if kO:IsA("BasePart")then local kP=MU(kO)if kP>0 then kN[#kN+1]={s=kP,p=kO}if kP>qs then hw,qs=kO,kP end end end
end table.sort(kN,function(MZ,M0)return MZ.s>M0 .s end)j.padCands,j.padPart=kN,hw if hw then K("collect pad: "..iO(hw).." (score "..qs..")")end
return hw end local qt="SAB_pad_v1.txt"local function M1(M2)if type(writefile)=="function"then pcall(writefile,qt,table.concat({M2:GetComponents()},","))end
end local function M3()if type(isfile)~="function"or type(readfile)~="function"then return nil end local M4,Am=pcall(function()if isfile(qt)then return readfile(qt)end end)
if not M4 or type(Am)~="string"then return nil end local kQ={}for M5 in Am:gmatch("[^,]+")do kQ[#kQ+1]=tonumber(M5)end
if#kQ==12 then return CFrame.new(unpack(kQ))end end local function M6(qu,kR,M7)local M8=eH(qu)local qv=j.plot and j.plot:FindFirstChild("RolledSquishyPlaceHolder")
local bx=(qv and qv:IsA("BasePart"))and(qv.Position-kR)or Vector3 .new(1,0,0)bx=Vector3 .new(bx.X,0,bx.Z)if bx.Magnitude<0.05 then bx=Vector3 .new(1,0,0)end
bx=bx.Unit for M9=0,7 do local kS=M9*math.pi/4 local M_=Vector3 .new(bx.X*math.cos(kS)-bx.Z*math.sin(kS),0,bx.X*math.sin(kS)+bx.Z*math.cos(kS))
local kT=kR+M_*(M7+5)local qw=jt(kT.X,kR.Y,kT.Z)if qw and math.abs(qw.Y-kR.Y)<8 then a2(qu,Vector3 .new(kT.X,qw.Y+M8,kT.Z))
if nH(qu,0.7)then return true end end end return false end local function Na()j.lastCollect=H()local hx=aG()if not hx then return end
local An,Nb=hx.HumanoidRootPart,eH(hx)local hy,Ao,hz,qx=nil,4,nil,"?"local qy=j.plot and j.plot:FindFirstChild("RolledSquishyPlaceHolder")
if j.manualPad and qy and qy:IsA("BasePart")then hy,qx=(qy.CFrame*j.manualPad).Position,"manual pad"else local cg=MY()
if cg then hy=Vector3 .new(cg.Position.X,cg.Position.Y+cg.Size.Y/2+Nb,cg.Position.Z)Ao,hz,qx=math.max(cg.Size.X,cg.Size.Z)/2,cg,cg.Name
end end if not hy then K("COLLECT: pad not found - stand on it and tap SET PAD")return end local qz=bs()a2(hx,hy)
if hz and type(firetouchinterest)=="function"then pcall(firetouchinterest,An,hz,0)end ar(y.PadDwell)if hz and type(firetouchinterest)=="function"then pcall(firetouchinterest,An,hz,1)end
ar(0.5)j.collected=j.collected+1 local qA=bs()K(("COLLECTED (%s) %s"):format(qx,(qz and qA and qA>qz)and("+$"..aR(qA-qz))or"no cash change seen"))
M6(hx,hy,Ao)end E.disc,E.need,E.best,E.waxing,E.order,E.placedAt=nil,{},{},{},{},{}E.discAt,E.modAt,E.sentAt,E.msg,E.nNeed,E.nWax,E.fails=-100,-100,-100,"",0,0,0
function E.on()return y.AutoIndex or(y.Best or 0)>0 or y.BestCrate end E.limNames={pecanpie=true,turkey=true}
function E.isLimited(Ap)if type(Ap)~="string"then return false end local qB=aa(Ap)if E.limNames[qB]or ab.rar[qB]=="Limited"then return true end
pcall(E.mods)for Nc,Aq in pairs(E.si or{})do if type(Aq)=="table"and Aq.rarity=="Limited"and aa(Nc)==qB then return true end
end return false end function E.limitedHere()local qC=y.MainAccount return type(qC)~="string"or qC==""or qC:lower()==O.Name:lower()
end function E.mods()if E.si and H()-E.modAt<120 then return true end local qD=aq:FindFirstChild("Modules")if not qD then return false end
local function kU(Nd)local Ar=qD:FindFirstChild(Nd)if not Ar then return nil end local Ne,As=pcall(require,Ar)
return(Ne and type(As)=="table")and As or nil end E.si,E.arm,E.ci=kU("SquishyInfo"),kU("AutoRollRules"),kU("CrateInfo")
E.modAt=H()pcall(function()for WY,qE in ipairs(qD:GetChildren())do if qE:IsA("ModuleScript")and qE.Name:match("^%u%a+Config$")then
local kV=kU(qE.Name)for WZ,qF in ipairs({"freeButter","paidButter"})do if kV and type(kV[qF])=="string"and kV[qF]~=""then E.limNames[aa(kV[qF])]=true end
end end end end)if not E.si then return false end local qG={}if E.arm and type(E.arm.tierOf)=="table"then for qH in pairs(E.arm.tierOf)do
local kW=E.si[qH]if type(kW)=="table"and kW.rarity~="Limited"and not kW.incomeType and not kW.hiddenAfter then qG[aa(qH)]=qH end
end end E.roll=qG local kX={}for Nf,Ng in pairs(qG)do local hA=E.si[Ng]if type(hA)=="table"and type(hA.income)=="number"and not hA.incomeType then
kX[#kX+1]={k=Nf,inc=hA.income,pr=tonumber(hA.price)or 0}end end table.sort(kX,function(qI,qJ)if qI.inc~=qJ.inc then return qI.inc>qJ.inc end return qI.pr>qJ.pr end)
E.order=kX local kY,qK,qL local Nh=(E.ci and type(E.ci.crates)=="table")and E.ci.crates or{}for Ni,qM in pairs(Nh)do
local qN=type(qM)=="table"and tonumber(qM.price)if qN and(not qK or qN>qK)then kY,qK,qL=Ni,qN,qM.title end end
E.bestCrate,E.bestCrateName=kY and W.key(kY),kY E.bestCrateTitle=qL and W.key(qL)or nil return true end function E.rank(Nj)
local Nk,Nl=pcall(function()return E.arm.rankOf(Nj)end)return(Nk and tonumber(Nl))or 0 end function E.loadDisc(At)
if type(At)~="table"then return end local Au={}for Nm,Nn in pairs(At)do if Nn then Au[aa(tostring(Nm))]=true end end
E.disc,E.discAt=Au,H()end function E.fetch()E.discAt=H()local Av=aq:FindFirstChild("Remotes")local Aw=Av and Av:FindFirstChild("GetSquishiesDiscovered")
if not Aw then return end local No,Np=pcall(function()return Aw:InvokeServer()end)if No then E.loadDisc(Np)end
end function E.scanWax()local qO={}local Ax=j.plot and j.plot:FindFirstChild("WaxStations")if Ax then for W0,Ay in ipairs(Ax:GetChildren())do
local Az=Ay:FindFirstChild("SquishyPlaceHolder")if Az and Ay:GetAttribute("HasSquishy")then for W1,AA in ipairs(Az:GetChildren())do if AA:IsA("Model")then qO[aa(AA.Name)]=true end end
end end end for AB,Nq in pairs(E.placedAt)do if H()-Nq<20 then qO[AB]=true else E.placedAt[AB]=nil end end E.waxing=qO
end function E.compute()local AC,qP,qQ={},0,0 if E.disc then for qR in pairs(E.roll or{})do if not E.disc[qR]then
if E.waxing[qR]then qQ=qQ+1 else AC[qR],qP=true,qP+1 end end end end E.need,E.nNeed,E.nWax=AC,qP,qQ local AD,qS={},y.Best or 0
local qT=(qS==4)and E.stackMin or nil for Nr,AE in ipairs(E.order)do if(qT and AE.inc>qT)or(not qT and Nr<=(qS==4 and 1 or qS))then AD[AE.k]=true end
end E.best=AD end function E.readStack()E.stackAt=H()local AF=aq:FindFirstChild("Remotes")local AG=AF and AF:FindFirstChild("EditStack")
if not AG then return end local Ns,e8=pcall(function()return AG:InvokeServer("State",nil)end)if not(Ns and type(e8)=="table"and type(e8 .state)=="table"and type(e8 .state.entries)=="table")then return end
local kZ for W2,AH in ipairs(e8 .state.entries)do local hB=type(AH)=="table"and E.si and E.si[tostring(AH.name)]
if type(hB)=="table"and type(hB.income)=="number"and not hB.incomeType and(not kZ or hB.income<kZ)then kZ=hB.income end
end E.stackMin=kZ E.stackFull=#e8 .state.entries>=(tonumber(e8 .state.capacity)or 100)end function E.want(qU)
if(y.Best or 0)>0 and(next(E.best)or(y.Best==4 and E.stackMin))then if E.best[qU]then return true end elseif y.Targets[qU]then
return true end return y.AutoIndex==true and E.need[qU]==true end function E.any()return next(y.Targets)~=nil or((y.Best or 0)>0 and next(E.best)~=nil)or(y.AutoIndex and next(E.need)~=nil)
or y.Best==4 end function E.placed(Nt)local hC=aa(Nt)E.placedAt[hC],E.waxing[hC]=H(),true if E.need[hC]then E.need[hC],E.nNeed,E.nWax=nil,math.max(0,E.nNeed-1),E.nWax+1
K(("INDEX: %s is waxing - it counts once it finishes, not buying it again"):format(ax(hC)))if E.on()then task.spawn(pcall,E.sync,true)end
end end function E.rulesNow()local e9,hD={},{}for Nu,Nv in pairs(E.roll or{})do if E.want(Nu)then e9[Nv]=true end end
local Nw=type(getgenv)=="function"and getgenv()or _G local Nx=y.Campfire and next(e9)~=nil and Nw.SAB_CAMP_CRATES~=true and P.seat()~=nil
for AI,qV in pairs((not Nx and E.ci and type(E.ci.crates)=="table")and E.ci.crates or{})do if W.wanted(AI)or(type(qV)=="table"and type(qV.title)=="string"and W.wanted(qV.title))then hD[AI]=true end
end if not next(e9)and not next(hD)then return nil end if E.arm and type(E.arm.encode)=="function"then local Ny,AJ=pcall(E.arm.encode,{rarities={},butters=e9,crates=hD,index=false})
if Ny and type(AJ)=="string"then return AJ end end local function AK(Nz)local k0={}for NA in pairs(Nz)do k0[#k0+1]=NA end table.sort(k0)return table.concat(k0,",")end
local hE="adv:"if next(e9)then hE=hE..";butters:"..AK(e9)end if next(hD)then hE=hE..";crates:"..AK(hD)end return hE
end function E.canon(NB)local k1={}for AL in tostring(NB or""):gmatch("[^;]+")do local qW,AM=AL:match("^(%a+):(.*)$")
if not qW then qW,AM="r",AL:gsub("^adv:","")end for NC in AM:gmatch("[^,]+")do k1[#k1+1]=qW.."="..NC end end table.sort(k1)
return table.concat(k1,"|")end function E.sync(ND)if O:GetAttribute("AutoRoll")~=true then return end if H()<(E.pauseUntil or 0)then return end
local dW=E.rulesNow()if not dW or#dW>1900 then return end if E.canon(O:GetAttribute("AutoRollRules"))==E.canon(dW)then E.fails=0 return end
if not ND and H()-E.sentAt<4 then return end local AN=aq:FindFirstChild("Remotes")local AO=AN and AN:FindFirstChild("AutoRollAction")
if not AO then return end E.fails=E.fails+1 if E.fails>4 then E.fails,E.pauseUntil=0,H()+300 K("the game did not take the Auto Roll choices - trying again in 5 min")
return end E.sentAt=H()M.replaying=true pcall(function()AO:FireServer("Rules",dW)end)M.replaying=false y.ARrules=dW
local k2,k3=0,0 for W3 in(dW:match("butters:([^;]*)")or""):gmatch("[^,]+")do k2=k2+1 end for W4 in(dW:match("crates:([^;]*)")or""):gmatch("[^,]+")do k3=k3+1 end
local AP=k2 .."/"..k3 if E.told~=AP then E.told=AP K(("auto roll now stops on %d butters and %d crates"):format(k2,k3))end
end function E.tick()if not E.mods()then E.msg="index: the game's butter list cannot be read"return end if H()-E.discAt>30 then E.fetch()end
E.scanWax()if y.Best==4 and H()-(E.stackAt or-100)>60 then E.readStack()end E.compute()if E.on()then E.sync(false)end
local bf={}if y.AutoIndex then bf[#bf+1]=not E.disc and"index: reading..."or(E.nNeed+E.nWax==0 and"index: complete"
or("index: %d to get, %d waxing"):format(E.nNeed,E.nWax))end if y.Best==4 then local hF=0 for W5 in pairs(E.best)do hF=hF+1 end
bf[#bf+1]=hF==0 and"upgrades: none better than your stack - stations kept free"or("upgrades: %d butter%s"):format(hF,hF==1 and""or"s")
elseif(y.Best or 0)>0 and E.order[1]then bf[#bf+1]="best: "..ax(E.order[1].k)end if y.BestCrate and E.bestCrateName then bf[#bf+1]="crate: "..E.bestCrateName:gsub("(%l)(%u)","%1 %2")end
if ac.got>0 then bf[#bf+1]="shower: "..ac.got end E.msg=#bf>0 and table.concat(bf," | ")or"index / best: off"
end E.heard={}E.feed={}function E.feedAdd(NE)E.feed[#E.feed+1]=os.date("%H:%M ")..NE if#E.feed>40 then table.remove(E.feed,1)end
end function E.admin(AQ,aS,k4)if AQ~="Effect"then E.feedAdd(tostring(AQ)..(aS~=nil and(": "..tostring(aS):sub(1,80))or""))
return end if aS~="ShowerTaken"and aS~="GoalPoint"then E.feedAdd(tostring(aS))end if aS=="Shower"then ac.add(k4)return end
if aS=="ShowerTaken"then ac.gone(k4)return end if aS=="ShowerClear"then ac.drops={}return end if aS=="WaxGlow"then
local qX=type(k4)=="table"and tonumber(k4 .SnapAt)if qX then E.snapAt=qX K(("ADMIN: every wax finishes in %ds%s"):format(math.floor(qX-D.srv()),(y.SnapGlaze~=false and y.Teams and y.TeamGlaze~="")and" - glaze team on for it"or""))
end return end aS=tostring(aS)dt("Admin "..aS)if aS~="GoalPoint"and H()-(E.heard[aS]or-100)>30 then E.heard[aS]=H()
K("ADMIN: "..aS)end end ac.drops,ac.tried,ac.got,ac.miss={},{},0,0 function ac.add(qY)if type(qY)~="table"or type(qY.Pieces)~="table"then return end
for W6,by in pairs(qY.Pieces)do if type(by)=="table"and by.Id~=nil and by.Position~=nil then ac.drops[by.Id]={id=by.Id,butter=tostring(by.Butter or"?"),rar=tostring(by.Rarity or"?"),star=by.Star==true,
pos=by.Position,opens=tonumber(by.OpensAt)or 0,ends=tonumber(by.ExpiresAt)or 0}end end end function ac.gone(hG)
if type(hG)~="table"or hG.Id==nil then return end ac.drops[hG.Id]=nil if tonumber(hG.UserId)==D.uid then ac.mine=hG.Id end
end function ac.pick()local qZ=D.srv()local q0,AS for AT,dX in pairs(ac.drops)do if qZ>=dX.ends-0.3 then ac.drops[AT]=nil
elseif qZ>=dX.opens-0.2 and(ac.tried[AT]or 0)<3 then local AU=(a0(dX.butter)and 1e6 or 0)+(dX.star and 1e5 or 0)+E.rank(dX.rar)*100-(dX.ends-qZ)
if not q0 or AU>AS then q0,AS=dX,AU end end end return q0 end function ac.due()return y.Shower and j.running and next(ac.drops)~=nil and not al()and ac.pick()~=nil
end function ac.grab()local bh,q1=ac.pick(),aG()if not(bh and q1)then return end ac.tried[bh.id]=(ac.tried[bh.id]or 0)+1
if o.hold then pcall(o.unpin,true)end a2(q1,bh.pos+Vector3 .new(0,eH(q1)+0.5,0))aE(function()return ac.mine==bh.id or al()~=nil or not ac.drops[bh.id]end,1.5)
if ac.mine==bh.id or al()then ac.got,ac.drops[bh.id]=ac.got+1,nil K(("GRABBED %s [%s]%s from the admin shower"):format(ax(aa(bh.butter)),bh.rar,bh.star and" (star)"or""))
elseif not ac.drops[bh.id]then ac.miss=ac.miss+1 end end local e_ local function AV()if j.capHit then if y.AutoStart and H()-(j.capAt or 0)>300 then
j.capHit,j.placeFails=false,0 K("trying again after being stopped for 5 minutes")e_(true,true)else return nil,j.capMsg,"bad"
end end if j.busy then return nil,j.busyText,"ok"end if not aG()then return nil,"waiting for character","wait"end
if not j.plot or not j.plot.Parent then j.plot,j.padPart,j.sellSpot=dn(),nil,nil if not j.plot then return nil,"own plot not found yet","wait"end
end if not E.any()then return nil,"nothing ticked - pick a butter in the BUTTERS tab","bad"end local q2,AW=f8()
local dY=al()if dY then local cW=ax(aa(dY))if E.isLimited(dY)and not E.limitedHere()then return nil,("holding %s - Limited butters go to %s, never waxed or sold here"):format(cW,y.MainAccount),"wait"
end if not a0(dY)and not E.isLimited(dY)then local q3=(am.gift and aa(am.gift)==aa(dY)and H()-am.giftAt<600)and"gift"or"not ticked"
if not y.SellJunk then return nil,("holding %s (%s) - selling is off"):format(cW,q3),"bad"end if j.sellFails>=3 then
return nil,("holding %s (%s) - selling is not working, tap SELL"):format(cW,q3),"bad"end return"sell",("selling %s (%s)"):format(cW,q3),"warn"
end if y.NoWax and not(type(y.WaxOk)=="table"and y.WaxOk[aa(dY)])then return nil,("holding %s - no waxing on this account (it is given away)"):format(cW),"wait"end
if q2<1 then return nil,("holding %s - 0 free stations"):format(cW),"wait"end if J.glazeSoon()then return nil,("holding %s - glaze team is on for a wax that is finishing, placing right after"):format(cW),"wait"end
return"place",("waxing %s (%d free)"):format(cW,q2),"ok"end j.holding=false if y.Crates and not A.waiting and H()-(A.scanAt or 0)>1 and H()>(A.quietUntil or 0)then
A.scanAt=H()local q4=j.plot:FindFirstChild("CrateStand")if q4 then for W7,hH in ipairs(q4:GetDescendants())do
if hH:IsA("ProximityPrompt")and hH.Enabled and nY(hH)then local cj=hH.ObjectText if cj==""then cj=ez(q4,"TitleLabel")or""end
if cj~=""and W.wanted(cj)then local NF=b3(cj):gsub("crate$","")local AX for AY in pairs(ab.members)do if b3(AY)==NF then AX=AY end end
A.waiting,A.at,A.title,A.prompt=true,H(),cj,hH A.data={name=(cj:gsub("%s","")),rarity=AX,title=cj}K(cj.." found waiting on your stand")
end break end end end end local AZ=W.wanted(A.data and A.data.name)or W.wanted(A.title)if y.Crates and(A.on or A.waiting)and AZ then
local bz=A.title if H()<(A.ignoreUntil or 0)then return nil,("%s - its buttons do not respond to me, press Open yourself"):format(bz),"bad"
end if A.on then if j.crateFails>=3 then A.ignoreUntil,j.crateFails=H()+120,0 K("could not press the "..bz.." buttons 3 times - leaving it to you for 2 min")
return nil,("%s window open - press Open yourself"):format(bz),"bad"end if H()-A.lastFail<8 then return nil,("%s window open - could not press its buttons"):format(bz),"bad"
end if A.byYou and H()-A.openedAt<60 then return nil,("%s window is yours - tap Open or Discard (I step in after %ds)"):format(
bz,math.ceil(60-(H()-A.openedAt))),"idle"end return"cratesmart",("opening %s"):format(bz),"ok"end if A.at and H()-A.at>A.GIVEUP then
return"cratedrop",("%s could not be opened for %d min - discarding it so rolling goes on"):format(bz,math.floor(A.GIVEUP/60)),"bad"
end if A.summonFails>=3 then if H()-A.lastFail<45 then return nil,("%s waiting - could not open it (trying again in %ds)"):format(bz,
math.ceil(45-(H()-A.lastFail))),"bad"end A.summonFails,A.nearFails,A.prompt=0,0,nil K("trying the "..bz.." again")
end if H()-A.lastFail<8 then return nil,("%s waiting - retrying shortly"):format(bz),"wait"end return"cratesmart",("%s waiting - opening it%s"):format(bz,(A.learned and A.learned.mode~="window")and" directly"or""),"ok"
end if(A.on or A.waiting)and not AZ then local A0=A.title..tostring(A.rolledAt)if A.told~=A0 then A.told=A0 K(A.title.." is not ticked - leaving it to the game")
end end if A.rolled and not A.waiting and H()-A.rolledAt<6 and W.wanted(A.rolled)then return nil,A.rolled.." rolled - waiting for it to land","wait"
end if q2<1 then j.matchSince=nil return nil,("0 free stations (%d/%d busy) - waiting for wax"):format(AW,AW),"wait"
end local q5=iQ()if not q5 then return nil,"BuyPrompt of RolledSquishyPlaceHolder missing","bad"end local fa=b7()
if fa and v_(fa.name)then j.matchSince=nil if not y.Crates then return nil,("%s on the pad - crate opening is off"):format(fa.name),"idle"end
if H()-A.lastFail<8 then return nil,("%s on the pad - could not open it"):format(fa.name),"bad"end if not ws()then return nil,("%s rolled - waiting for it to land on the stand"):format(fa.name),"wait"end
return"cratewin",("%s on the pad - opening its window"):format(fa.name),"ok"end local cX=nF()if cX.state~="match"then
j.matchSince=nil if cX.state=="skip"and not q5 .Enabled then return nil,cX.text.." (sold out)","idle"end return nil,cX.text,cX.level
end if not q5 .Enabled then j.matchSince=nil return nil,"target on pad but Buy is off","wait"end local fb=H()
if fb<j.noCashUntil then local A1,NG=cD()if A1 then return nil,("cash short: have $%s, price ~$%s"):format(aR(A1),aR(NG)),"bad"end
return nil,(cD()and"cash short - have $%s, retry in %ds"or"buy did not go through - have $%s, again in %ds"):format(
aR(bs()),math.ceil(j.noCashUntil-fb)),cD()and"bad"or"wait"end if fb-j.lastBuyAt<y.BuyGap then return nil,"cooldown after last buy","wait"end
do local A2,A3=cD()if A2 then j.noCashUntil=fb+8 return nil,("cash short: have $%s, price %s - not buying"):format(aR(A2),A3==math.huge and"unreadable"or("~$"..aR(A3))),"bad"
end end j.matchSince=j.matchSince or fb local A4=fb-j.matchSince if A4<y.Confirm then return nil,("confirming %s (%.2fs)"):format(cX.shown,A4),"ok"end
return"buy",("buying %s via %s"):format(cX.shown,cX.src),"ok"end o.DEPTH=11 function o.pinTick()local A5=o.hold
if not A5 then return end local q6=O.Character local q7=q6 and q6:FindFirstChild("HumanoidRootPart")if not q7 then return end
q7 .CFrame=A5 q7 .AssemblyLinearVelocity=Vector3 .new(0,0,0)for W8,k5 in ipairs(q6:GetChildren())do if k5:IsA("BasePart")and k5 .CanCollide then o.noclip[k5]=true k5 .CanCollide=false end
end end o.noclip=setmetatable({},{__mode="k"})function o.pin(NH,A6)o.hold=NH if A6 then o.surface=A6 end end function o.unpin(NI)
if not o.hold then return end o.hold=nil for A7 in pairs(o.noclip)do pcall(function()if A7 .Parent then A7 .CanCollide=true end end)end
o.noclip=setmetatable({},{__mode="k"})local A8=aG()if A8 and o.surface and not NI then a2(A8,o.surface.Position,o.surface.Position+o.surface.LookVector)
ar(0.1)end end function o.home()local ck,A9=j.plot and j.plot:FindFirstChild("RolledSquishyPlaceHolder"),aG()
if not(ck and ck:IsA("BasePart")and A9)then return nil end local A_=uB()or ck.Position local k6=Vector3 .new(A_.X-ck.Position.X,0,A_.Z-ck.Position.Z)
k6=k6 .Magnitude>0.1 and k6 .Unit or Vector3 .new(0,0,1)local k7=ck.Position+k6*6 local Ba=jt(k7 .X,ck.Position.Y,k7 .Z,{ck})
return CFrame.new(k7 .X,(Ba and Ba.Y or ck.Position.Y)+eH(A9),k7 .Z)end function o.ground(NJ,Bb,NK)local q8,q9={O.Character},nil
for W9=1,12 do local q_=RaycastParams.new()q_.FilterType=Enum.RaycastFilterType.Exclude q_.FilterDescendantsInstances=q8
local k8=aw:Raycast(Vector3 .new(NJ,Bb,NK),Vector3 .new(0,-2000,0),q_)if not k8 then break end q9,Bb=k8,k8 .Position.Y-0.05
q8[#q8+1]=k8 .Instance end return q9 and q9 .Position.Y end function o.parkHome()local ra=o.home()if not ra then return false end
local fc=ra.Position local NL=o.ground(fc.X,fc.Y+300,fc.Z)or(fc.Y-3)o.pin(CFrame.new(fc.X,NL-8,fc.Z),ra)return true
end o.GHOST={[0]={"GHOST: OFF","G: OFF"},{"GHOST: HELPS ONLY","G: HELP"},{"GHOST: FULL","G: FULL"}}function o.ghostMode()return y.Ghost and 2 or(y.GhostHelps and 1 or 0)end
function o.setGhost(k9)y.Ghost,y.GhostHelps=k9==2,k9==1 if k9<2 then task.spawn(function()while j.busy do ar(0.1)end
if o.ghostMode()<2 and o.hold and not N.home then pcall(o.unpin)end end)end o.paintGhost()K("ghost: "..o.GHOST[k9][1]:sub(8):lower())
end function o.cycleGhost()o.setGhost((o.ghostMode()+1)%3)end function o.parkTick()if not(y.Ghost and j.running)or o.hold or j.busy then return end
local NM=aG()if not NM or P.seat()then return end o.parkHome()end P.n,P.fails,P.nextAt,P.msg,P.lost=0,0,0,"no campfire right now",0
function P.uid()local NN,NO=pcall(function()return O.UserId end)return NN and NO or 0 end function P.seat()local Bc=aw:FindFirstChild("NightSeats")
if Bc then for W_,rb in ipairs(Bc:GetChildren())do if rb.Name=="LogSeat"and rb:GetAttribute("Occupant")==P.uid()then return rb end
end end local Bd=O.Character local Be=Bd and Bd:FindFirstChildOfClass("Humanoid")local rc=Be and Be.SeatPart return(rc and rc.Name=="LogSeat")and rc or nil
end function P.logs()local Bf=aw:FindFirstChild("NightSeats")local rd,rf={},{}for Xa,dZ in ipairs(Bf and Bf:GetChildren()or{})do
local rg=dZ.Name=="LogSeat"and dZ:FindFirstChildOfClass("ProximityPrompt")if rg then rd[#rd+1]=dZ local rh=dZ:GetAttribute("Occupant")
local NP=(rh~=nil and rh~=0 and rh~="")or(dZ:IsA("Seat")and dZ.Occupant~=nil)if not NP and rg.Enabled then rf[#rf+1]={st=dZ,p=rg}end
end end return rd,rf end function P.due()if not(y.Campfire and j.running)or H()<P.nextAt then return false end
local NQ=aw:FindFirstChild("NightSeats")if not NQ then if P.wasOn then P.wasOn,P.fails,P.lost=false,0,0 end P.msg="no campfire now (weather events)"
return false end P.wasOn=true if P.seat()then P.sitAt=P.sitAt or H()P.msg=("at the campfire: +%s%% cash (jobs that walk wait)"):format(tostring(O:GetAttribute("CampfireBoost")or"?"))
return false end if P.sitAt then P.lost,P.sitAt=P.lost+1,nil if P.lost>=4 then P.nextAt,P.msg=H()+600,"kept losing the seat - leaving the campfire for 10 min"
K(P.msg)return false end end return true end function P.sit()local NR,hI=aw:FindFirstChild("NightSeats"),aG()
if not NR or not hI then return end local k_,hJ=P.logs()if#k_==0 then local NS=aw:FindFirstChild("NightCampfire")
local NT,ri=pcall(function()return NS:GetPivot().Position end)if not NT then P.nextAt,P.msg=H()+10,"the campfire is not loaded yet"return end
o.unpin(true)pcall(function()O:RequestStreamAroundAsync(ri,3)end)a2(hI,ri+Vector3 .new(0,3,9),ri)aE(function()k_,hJ=P.logs()return#k_>0 end,6)
if#k_==0 then P.nextAt,P.msg=H()+15,"the campfire's logs did not load - trying again soon"return end end local Bg=hI.HumanoidRootPart.Position
if#hJ==0 then P.nextAt,P.msg=H()+10,"the campfire is full - waiting for a log"return end table.sort(hJ,function(NU,NV)return(NU.st.Position-Bg).Magnitude<(NV.st.Position-Bg).Magnitude end)
local rj,NW=hJ[1].st,hJ[1].p o.unpin(true)local fd=rj:IsA("BasePart")and rj.CFrame or CFrame.new(rj:GetPivot().Position)
a2(hI,fd.Position+fd.LookVector*2+Vector3 .new(0,2.5,0),fd.Position)ar(0.25)local NX=gr(NW,function()return P.seat()~=nil end)
if not NX then a2(hI,fd.Position+Vector3 .new(0,2,0),fd.Position+fd.LookVector)aE(function()return P.seat()~=nil end,1.5)
end if P.seat()then P.n,P.fails,P.sitAt=P.n+1,0,H()K(("SAT at the campfire (+%s%% cash)"):format(tostring(O:GetAttribute("CampfireBoost")or"?")))
else P.fails=P.fails+1 P.nextAt=H()+(P.fails>=3 and 60 or 5)P.msg="could not sit at the campfire"..(P.fails>=3 and" - trying again in a minute"or"")
if P.fails<=3 then K(P.msg)end end end Q.msg,Q.nextAt,Q.at,Q.pulls,Q.claims,Q.pullLeft,Q.collectLeft,Q.events="",0,0,0,0,0,0,{}
function Q.refresh()Q.at=H()local rk=aq:FindFirstChild("Remotes")if not rk then return end local hK,rl,fe=0,0,{}
local Bh,ff=pcall(function()return rk.ClanRequest:InvokeServer("state")end)if Bh and type(ff)=="table"and type(ff.data)=="table"then ff=ff.data end
local Bi=Bh and type(ff)=="table"and ff.tasks for Xb,cY in ipairs(Bi and Bi.list or{})do if not cY.done and cY.kind=="pull"then hK=math.max(hK,(cY.goal or 0)-(cY.progress or 0))end
if not cY.done then fe[#fe+1]=("%s %d/%d"):format(tostring(cY.text),cY.progress or 0,cY.goal or 0)end end Q.events={}
for Xc,fg in ipairs(rk:GetChildren())do if fg:IsA("RemoteFunction")and fg.Name:match("^%u%a+Action$")and fg.Name~="CrateAction"and fg.Name~="AutoRollAction"then
local NY,hL=pcall(function()return fg:InvokeServer("state")end)if NY and type(hL)=="table"and hL.live==true and type(hL.quests)=="table"then
Q.events[#Q.events+1]={r=fg,st=hL}for Xd,bi in ipairs(hL.quests)do if not bi.done and bi.kind=="pull"then hK=math.max(hK,(bi.goal or 0)-(bi.progress or 0))end
if not bi.done and bi.kind=="collect"then rl=math.max(rl,(bi.goal or 0)-(bi.progress or 0))end if not bi.done then fe[#fe+1]=("%s %d/%d"):format(tostring(bi.text),bi.progress or 0,bi.goal or 0)end
end end end end Q.pullLeft,Q.collectLeft=hK,rl Q.msg=#fe>0 and("open: "..table.concat(fe,", "))or"all quests done for today"
end function Q.claim()for Xe,hM in ipairs(Q.events)do local Bj=hM.r.Name:gsub("Action$","")for Xf,fh in ipairs(hM.st.quests)do
if fh.done and not fh.claimed then local NZ,Bk=pcall(function()return hM.r:InvokeServer("claimQuest",fh.id)end)
if NZ and not(type(Bk)=="table"and Bk.ok==false)then Q.claims=Q.claims+1 K(("CLAIMED %s quest: %s (+%s)"):format(Bj,tostring(fh.text),tostring(fh.points or fh.treats or"?")))
end ar(0.4)end end if hM.st.bonusReady==true then local N0=pcall(function()return hM.r:InvokeServer("claimBonus")end)
if N0 then K(("CLAIMED %s daily quest bonus"):format(Bj))end ar(0.4)end end end function Q.tick()if not(y.Quests and j.running)then
if Q.arPaused then Q.resume("quests switched off")end return end if H()-Q.at<(Q.pullLeft>0 and 20 or 90)then return end
Q.refresh()pcall(Q.claim)if Q.pullLeft<=0 and Q.arPaused then Q.resume("lever quests done")end end function Q.pullDue()
return y.Quests and j.running and Q.pullLeft>0 and H()>=Q.nextAt and not M.busy end function Q.lever()local Bl=j.plot and j.plot:FindFirstChild("Lever")
local rm=Bl and Bl:FindFirstChild("Wheel")return rm and rm:FindFirstChildWhichIsA("ProximityPrompt"),rm end function Q.resume(N1)
Q.arPaused=false if Q.arWas then Q.arWas=false y.AutoRoll=true task.spawn(M.apply,N1)end end function Q.pull()
local hN,rn=Q.lever()if not hN or not rn or not rn:IsA("BasePart")then Q.nextAt,Q.msg=H()+300,"your lever was not found"return end
if not Q.arPaused then Q.arPaused=true Q.arWas=y.AutoRoll if y.AutoRoll then y.AutoRoll=false M.apply("pulling the lever for a quest",true)
if M.isOn()then Q.nextAt=H()+30 return end end K(("QUEST: pulling the lever %d times (Auto Roll's own pulls do not count)"):format(Q.pullLeft))
end if not hN.Enabled then Q.nextAt=H()+1 return end dx(rn,hN)Q.asked=nil if not(type(fireproximityprompt)=="function"and pcall(fireproximityprompt,hN))then vX(hN)end
Q.pulls=Q.pulls+1 Q.pullLeft=Q.pullLeft-1 ar(0.6)if Q.asked then Q.nextAt=H()+600 K(("QUEST: the game asks before rolling away your %s - not pulling for 10 min"):format(tostring(Q.asked)))
Q.resume("a butter the game wants kept is on the pad")return end Q.nextAt=H()+2.5 if Q.pullLeft<=0 then Q.at=0 end
end N.skip,N.skipN,N.n,N.calls,N.fails,N.nextAt,N.msg,N.tries={},0,0,0,0,0,"off",{}function N.can(cZ,N2)local ro=cZ:GetAttribute("PourOwner")
if type(ro)~="number"or ro==D.uid or not cZ:GetAttribute("HasSquishy")then return false end if cZ:GetAttribute("PourLong")~=true or cZ:GetAttribute("PourFull")==true then return false end
local rp=cZ:GetAttribute("PourId")if rp==nil or N.skip[rp]then return false end local Bm,rq,N3=cZ:GetAttribute("Helpers"),0,tostring(D.uid)
if type(Bm)=="string"then for N4 in Bm:gmatch("[^,%s]+")do rq=rq+1 if N4==N3 then return false end end end if rq>=6 then return false end
local la=J.left(cZ)if not la then local Bn=tonumber(cZ:GetAttribute("PourEnd"))la=Bn and(Bn-N2)end if not la or la<=75 then return false end
local rr=game:GetService("Players"):GetPlayerByUserId(ro)if not rr or rr:GetAttribute("WaxHelpOff")==true then return false end
return true,rr,rp end function N.list()local rs,N5={},D.srv()local Bo=aw:FindFirstChild("Plots")for Xg,Bp in ipairs(Bo and Bo:GetChildren()or{})do
local Bq=Bp~=j.plot and Bp:FindFirstChild("WaxStations")for Xh,rt in ipairs(Bq and Bq:GetChildren()or{})do local N6,N7,N8=N.can(rt,N5)
local ru=N6 and rt:FindFirstChild("SquishyPlaceHolder")if ru and ru:IsA("BasePart")then rs[#rs+1]={st=rt,p=N7,id=N8,part=ru}end
end end return rs end function N.due()local Br=(y.MemLimit or 0)>0 and math.floor(y.MemLimit*0.72)or 900 if y.Help and j.running and H()>=N.nextAt and(o.mem or 0)>Br then
N.nextAt,N.msg=H()+30,("paused - memory %d MB > %d MB (helps load other bases)"):format(o.mem,Br)return false
end return y.Help and j.running and H()>=N.nextAt end function N.skipIt(Bs,Bt)N.skip[Bs],N.skipN=Bt,N.skipN+1
if N.skipN>600 then N.skip,N.skipN,N.tries={[Bs]=Bt},1,{}end end function N.goHome()local lb,c0=aG(),N.home N.home=nil
if not(lb and c0)then return end if y.Ghost and not P.seat()then o.unpin(true)if not o.parkHome()then pcall(a2,lb,c0 .Position,c0 .Position+c0 .LookVector)end
elseif o.hold or(lb.HumanoidRootPart.Position-c0 .Position).Magnitude>20 then o.unpin(true)pcall(a2,lb,c0 .Position,c0 .Position+c0 .LookVector)
end end function N.step()local rv,hO=N.list(),aG()if#rv==0 or not hO then N.nextAt=H()+15 N.msg=("helped %d waxes here%s | none to help right now"):format(N.n,N.calls>0 and(", "..N.calls.." for the guild")or"")
N.goHome()return end local Bu=hO.HumanoidRootPart local Bv=Bu.Position table.sort(rv,function(N9,N_)return(N9 .part.Position-Bv).Magnitude<(N_.part.Position-Bv).Magnitude end)
local bA=rv[1]N.home=N.home or(o.hold and o.surface)or Bu.CFrame local c1=bA.part local hP=(c1 .Position+bA.st:GetPivot().Position)/2
local lc=N.tries[bA.id]or 0 if(y.Ghost or y.GhostHelps)and lc==0 and not P.seat()then o.pin(c1 .CFrame,N.home)
else o.unpin(true)local rw=lc==0 and jt(hP.X,c1 .Position.Y,hP.Z,{c1})if rw and math.abs(rw.Y-c1 .Position.Y)<8 then
a2(hO,Vector3 .new(hP.X,rw.Y+eH(hO),hP.Z),c1 .Position)else a2(hO,c1 .Position+Vector3 .new(0,c1 .Size.Y/2+3,0),hP)
end end ar(0.3)local hQ=aq:FindFirstChild("Remotes")hQ=hQ and hQ:FindFirstChild("ClanRequest")if not hQ then N.nextAt,N.msg=H()+60,"the game's help remote is missing"return end
local ld,cl=pcall(function()return hQ:InvokeServer("help",bA.st:GetAttribute("PourOwner"),tonumber(bA.st.Name))end)
if ld and type(cl)=="table"and cl.ok then N.n,N.fails=N.n+1,0 N.skipIt(bA.id,"helped")K(("HELPED %s's wax (station %s)"):format(bA.p.DisplayName,bA.st.Name))
N.msg=("helped %d waxes here%s"):format(N.n,N.calls>0 and(", "..N.calls.." for the guild")or"")elseif ld and type(cl)=="table"and tostring(cl.reason or""):lower():find("walk up",1,true)and lc<2 then
N.tries[bA.id]=lc+1 N.nextAt=H()+0.3 elseif ld and type(cl)=="table"and tostring(cl.reason or""):lower():find("moment",1,true)then
N.waits=(N.waits or 0)+1 N.nextAt=H()+1.6 else local Bw=(ld and type(cl)=="table"and tostring(cl.reason or"refused"))or("error: "..tostring(cl))
N.skipIt(bA.id,Bw)N.fails=N.fails+1 if N.fails<=3 then K(("help refused for %s's wax: %s"):format(bA.p.DisplayName,Bw))end
if N.fails>=5 then N.fails,N.nextAt,N.msg=0,H()+60,"the server keeps refusing helps - trying again in a minute"
N.goHome()end end N.nextAt=math.max(N.nextAt,H()+1.2)end function N.onCall(cm)if not y.HelpGuild or type(cm)~="table"or cm.p~="help"or cm.mine or cm.u==D.uid or not cm.u then return end
task.delay(1+math.random()*2,function()if not(j.alive and y.HelpGuild)then return end local hR=aq:FindFirstChild("Remotes")
hR=hR and hR:FindFirstChild("ClanRequest")if not hR then return end local Bx,hS=pcall(function()return hR:InvokeServer("callHelp",cm.u)end)
local By=tostring(cm.n or cm.un or cm.u)if Bx and type(hS)=="table"and hS.ok then N.calls=N.calls+1 K(("HELPED guildmate %s's wax from here (their call)"):format(By))
else K(("guild call from %s: %s"):format(By,(Bx and type(hS)=="table"and tostring(hS.reason or"refused"))or tostring(hS)))
end end)end local function aX(Oa,Bz,...)if j.busy then return end j.busy,j.busyText=true,Oa if o.hold and Bz~=N.step then pcall(o.unpin)end
local Ob=j.gen local Oc,BA=pcall(Bz,...)if j.gen~=Ob then return end j.busy,j.busyText=false,""if not Oc and BA~=mU then K("ERR "..tostring(BA))end
end local function Od()if y.Campfire and P.seat()then if A.at and P.tickAt then A.at=A.at+(H()-P.tickAt)end P.tickAt=H()
P.due()j.reason,j.level=P.msg,"ok"return end P.tickAt=nil local bj,Oe,Of=AV()j.reason,j.level=Oe,Of if bj=="place"then aX("waxing...",J.place)
elseif bj=="crate"then aX("opening crate...",eM,true)elseif bj=="cratesmart"then aX("opening crate...",A.smart)
elseif bj=="cratewin"then aX("opening the crate window...",n0)elseif bj=="nocrate"then aX("discarding crate...",eM,false)
elseif bj=="cratedrop"then aX("discarding a crate that would not open...",A.drop)elseif bj=="sell"then aX("selling...",qq)
elseif bj=="buy"then aX("buying...",v0,false)elseif not bj and not j.matchSince and ac.due()then aX("grabbing a butter from the admin shower...",ac.grab)
elseif not bj and not j.matchSince and P.due()then aX("sitting at the campfire...",P.sit)elseif not bj and not j.matchSince and Q.pullDue()and not al()and not(b7()and a0(b7().name))then
aX("pulling the lever for a quest...",Q.pull)elseif y.Collect and not j.matchSince and H()-j.lastCollect>=(Q.collectLeft>0 and y.Quests and math.min(y.Every,15)or y.Every)then
aX("collecting money...",Na)elseif not bj and not j.matchSince and N.due()then aX("helping a wax...",N.step)elseif N.home and not y.Help then
aX("coming back...",N.goHome)elseif not j.busy then o.parkTick()end end function e_(le,Og)if le==j.running then return end
j.running=le if not Og then y.AutoStart=le end if le then j.capHit,j.placeFails,j.cashFails,j.sellFails,j.crateFails=false,0,0,0,0
A.lastFail,A.summonFails,A.ignoreUntil=0,0,0 j.noCashUntil,j.matchSince=0,nil j.lastCollect=H()j.plot=dn()or j.plot
K("START")else j.reason="stopped"K("STOP")end end do local bQ=gh(aH.auto)if bQ==nil then bQ=gh(aH.autoOld)end
if type(bQ)=="string"then bQ=bQ:gsub("%s+$","")if bQ~=""then j.autoload=bQ local Oh=ny(bQ)K(Oh and("loaded config "..bQ)or("config "..bQ.." could not be loaded"))
end end end local function ag(Oi,Oj,Ok)return Color3 .fromRGB(Oi,Oj,Ok)end local z={win=ag(28,27,25),side=ag(22,21,19),surf=ag(40,39,35),ctl=ag(54,52,47),ctl2=ag(68,65,57),
well=ag(23,22,20),hair=ag(49,47,43),t1=ag(246,243,236),t2=ag(185,180,168),t3=ag(151,146,134),butter=ag(255,214,90),butterLow=ag(233,188,63),slice=ag(255,231,154),sliceLow=ag(241,205,103),
ink=ag(43,33,6),cream=ag(168,159,137),other=ag(104,99,87),good=ag(143,214,160),warn=ag(245,174,99),bad=ag(247,138,123),black=ag(0,0,0),markOn=ag(169,134,42),markOff=ag(74,71,63),none=ag(185,190,201),
}z.bg,z.panel,z.panel2,z.raise,z.lit,z.line=z.win,z.surf,z.ctl,z.ctl,z.ctl2,z.hair z.text,z.dim,z.faint,z.accent,z.accent2,z.info,z.white=z.t1,z.t2,z.t3,z.butter,z.cream,z.cream,z.t1
local hT={Common=z.none,Rare=ag(106,169,255),Epic=ag(185,137,255),Legendary=ag(255,201,74),Mythic=ag(255,111,165),Celestial=ag(147,169,255),Divine=ag(255,155,87),Dream=ag(232,213,142),
Limited=ag(255,107,114),Exotic=ag(95,224,203),Cosmic=ag(160,143,255),["Sugar Rush"]=ag(255,118,216),Picnic=ag(255,108,96),Dotonbori=ag(80,226,255),
}local au={x=Enum.Font.GothamBold,b=Enum.Font.GothamBold,m=Enum.Font.GothamMedium,r=Enum.Font.Gotham,mono=Enum.Font.Code}
local c={shown=setmetatable({},{__mode="k"}),was=setmetatable({},{__mode="k"}),sw=setmetatable({},{__mode="k"}),
ord=setmetatable({},{__mode="k"}),nameOf=setmetatable({},{__mode="k"}),ic=setmetatable({},{__mode="k"}),kit=45,small=0,tabsAll={},
built={},conns={},locks={},lazy={},def={},pages={},paint={},gone={},lit={},tab="farm"}c.KIND={title={"b",24},num={"b",26},now={"b",19},sec={"b",18},bodyb={"b",17},body={"m",17},
smallb={"b",16},smallm={"m",16},small={"r",16},tinym={"m",15},tiny={"r",15}}c.face="BuilderSans"if not pcall(function()
local BB,BC,BD,BE=Enum.Font.BuilderSansExtraBold,Enum.Font.BuilderSansBold,Enum.Font.BuilderSansMedium,Enum.Font.BuilderSans
if not(BB and BC and BD and BE)then error("none")end au.x,au.b,au.m,au.r=BB,BC,BD,BE end)then c.face="Gotham"
for Xi,BF in pairs(c.KIND)do BF[2]=math.max(12,math.floor(BF[2]*0.83+0.5))end end pcall(function()local BG=Enum.Font.RobotoMono if BG then au.mono=BG end end)
pcall(function()local BH="rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json"
c.iconR,c.iconB=Font.new(BH,Enum.FontWeight.Regular),Font.new(BH,Enum.FontWeight.Bold)end)pcall(function()c.TS=game:GetService("TweenService")end)
local function V(Ol,Om,On)local Oo,rx=pcall(Instance.new,Ol)if not Oo then j.uiErrs=j.uiErrs+1 return nil end
for Op,Oq in pairs(Om)do if not pcall(function()rx[Op]=Oq end)then j.uiErrs=j.uiErrs+1 end end rx.Parent=On return rx
end function c.put(fi,ry)if not fi or c.shown[fi]==ry then return end c.shown[fi]=ry fi.Text=ry if c.sw[fi]then c.skin(fi)end
end function c.prop(hU,fj,rz,lf)if not hU then return end local hV=c.was[hU]if not hV then hV={}c.was[hU]=hV end
if lf==nil then lf=rz end if hV[fj]==lf then return end hV[fj]=lf if c.anim and c.anim>0 and c.TS and(fj=="Position"or fj=="BackgroundTransparency")then
c.anim=c.anim-1 local Or=pcall(function()c.TS:Create(hU,TweenInfo.new(0.12),{[fj]=rz}):Play()end)if Or then return end
end hU[fj]=rz end function c.on(Os,Ot)local rA=Os:Connect(Ot)if c.scope then table.insert(c.conns[c.scope],rA)else aA(rA)end
return rA end function c.lockOf(Ou)local BI=c.nameOf[Ou]return BI and c.locks[BI]or nil end local function ad(BJ,Ov)
c.on(BJ.MouseButton1Click,function()local BK=c.lockOf(BJ)if BK then c.toast(BK,"lock")return end Ov()end)end c.SIZES={Compact={640,460},Normal={760,540},Large={760,540}}
local lg=aw.CurrentCamera local function rB()local Ow,lh=pcall(function()return lg and lg.ViewportSize end)if Ow and lh and lh.X>50 and lh.Y>50 then return lh end
end function c.measure()local bk=rB()or{X=1280,Y=800}local aj={vw=bk.X,vh=bk.Y,scale=1,phone=bk.X<900 or bk.Y<500}
if aj.phone then aj.w=math.min(math.clamp(math.floor(bk.X*0.75),math.min(420,bk.X-16),640),bk.X-16)aj.h=math.clamp(bk.Y-16,200,480)
aj.side,aj.top,aj.pad,aj.spad,aj.gap,aj.icons,aj.nav=52,48,14,14,10,true,8 else local BL=c.SIZES[j.winSize]or c.SIZES.Normal
aj.w,aj.h=math.min(BL[1],bk.X-24),math.min(BL[2],bk.Y-24)if j.winSize=="Large"then aj.scale=math.clamp(math.min((bk.X-24)/aj.w,(bk.Y-24)/aj.h),1,1.2)
end aj.icons=j.winSize=="Compact"aj.side,aj.top,aj.pad,aj.spad,aj.gap,aj.nav=aj.icons and 52 or 176,56,20,16,12,12
end aj.inner=aj.w-aj.side-2*aj.pad aj.sinner=aj.inner-2*aj.spad c.KIND.title[2],c.KIND.num[2]=aj.phone and 22 or 24,aj.phone and 23 or 26
c.L=aj return aj end c.ADV="2326425455845527313144572639263155355253565253485353262757575745836056626151506363234958487764655465555555636085595954313131403929485249525032535121214721755151525233462951497047494737293757"
function c.wide(BM,Ox)local BN,rC=c.KIND[Ox]or c.KIND.body,0 for Oy=1,#BM do local li=BM:byte(Oy)-32 rC=rC+((li>=0 and li<95)and tonumber(c.ADV:sub(2*li+1,2*li+2))or 50)/100
end return math.ceil(rC*BN[2]*(BN[1]=="b"and 1.03 or 1)*(c.face=="Gotham"and 1.32 or 1))end local function ae(BO,Oz)V("UICorner",{CornerRadius=UDim.new(0,Oz or 9)},BO)return BO end
function c.edge(OA)return V("UIStroke",{Color=z.black,Thickness=1,Transparency=0.65,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},OA)end
function c.pad(OB,BP,BQ,OC,OD)return V("UIPadding",{PaddingLeft=UDim.new(0,BP or 0),PaddingTop=UDim.new(0,BQ or 0),
PaddingRight=UDim.new(0,OC or BP or 0),PaddingBottom=UDim.new(0,OD or BQ or 0)},OB)end function c.list(OE,OF)
return V("UIListLayout",{Padding=UDim.new(0,OF or 0),SortOrder=Enum.SortOrder.LayoutOrder,FillDirection=Enum.FillDirection.Vertical},OE)
end function c.nextIn(BR)local BS=(c.ord[BR]or 0)+1 c.ord[BR]=BS return BS end function c.box(OG,OH,OI,hW,hX,BT,BU)
local BV=V("Frame",{Position=UDim2 .new(0,OH,0,OI),Size=UDim2 .new(type(hW)=="table"and hW[1]or 0,type(hW)=="table"and hW[2]or hW,
type(hX)=="table"and hX[1]or 0,type(hX)=="table"and hX[2]or hX),BackgroundColor3=BT or z.surf,BackgroundTransparency=BT and 0 or 1,BorderSizePixel=0},OG)
if BU then ae(BV,BU)end return BV end function c.tx(OJ,OK,OL,OM,ON,OO,OP)local BW=c.KIND[OL]return V("TextLabel",{Text=OK or"",Font=au[BW[1]],TextSize=BW[2],TextColor3=OM or z.t1,BackgroundTransparency=1,
BorderSizePixel=0,Position=ON or UDim2 .new(0,0,0,0),Size=OO or UDim2 .new(1,0,1,0),TextWrapped=false,TextTruncate=Enum.TextTruncate.AtEnd,TextYAlignment=Enum.TextYAlignment.Center,
TextXAlignment=OP and Enum.TextXAlignment.Right or Enum.TextXAlignment.Left},OJ)end function c.rich(rD)if rD then rD.RichText=true end return rD end
function c.part(OQ,OR,rE)local rF=c.KIND[OR]return('<font face="%s%s" size="%d" color="rgb(%d,%d,%d)">%s</font>'):format(c.face,rF[1]=="b"and"Bold"or(rF[1]=="m"and"Medium"or""),rF[2],
math.floor(rE.R*255+0.5),math.floor(rE.G*255+0.5),math.floor(rE.B*255+0.5),OQ)end function c.icon(OS,OT,rG,OU,OV,OW)
local lj=V("TextLabel",{Text=OT,TextSize=rG,TextColor3=OU,BackgroundTransparency=1,BorderSizePixel=0,Position=OV,Size=UDim2 .new(0,rG,0,rG),Visible=false},OS)
if lj and c.iconR then lj.Visible=pcall(function()lj.FontFace=OW and c.iconB or c.iconR end)end return lj end
function c.dotAt(OX,OY,OZ,rH,O0)return c.box(OX,OY,OZ,rH or 8,rH or 8,O0 or z.t3,math.ceil((rH or 8)/2))end function c.logo(BX,BY,BZ,fk)
local B0=fk and 22 or 16 c.box(BX,BY,BZ,fk and 19 or 14,B0,z.butter,fk and 5 or 4)c.box(BX,BY+(fk and 21 or 16),BZ,fk and 7 or 5,B0,z.butter,fk and 3 or 2)
end function c.btn(O1,B1,aN)aN=aN or{}local B2=aN.small and"smallb"or"bodyb"local B3=aN.big and 20 or(aN.small and 12 or 14)
local B4=aN.w or(c.wide(B1,B2)+2*B3+(aN.icon and 26 or 0))local B5=aN.big and 44 or(aN.small and 32 or 36)local d0=V("TextButton",{Text=B1,Font=au.b,TextSize=c.KIND[B2][2],AutoButtonColor=true,BorderSizePixel=0,
BackgroundColor3=aN.kind=="main"and z.butter or z.ctl,BackgroundTransparency=aN.kind=="text"and 1 or 0,TextColor3=(aN.kind=="main"and z.ink)or(aN.kind=="danger"and z.bad)or(aN.kind=="text"and z.t2)or z.t1,
Size=UDim2 .new(0,B4,0,B5)},O1)ae(d0,aN.big and 11 or 9)if aN.icon then d0 .TextXAlignment=Enum.TextXAlignment.Left
c.pad(d0,B3+26,0,0,0)c.ic[d0]=c.icon(d0,aN.icon,18,d0 .TextColor3,UDim2 .new(0,-26,0.5,-9))end return d0,B4,B5
end function c.iconBtn(O2,rI,O3,O4,B6)local lk=V("TextButton",{Text=c.iconR and""or(rI=="x"and"X"or(rI=="minus"and"-"or"o")),Font=au.b,TextSize=16,TextColor3=z.t2,
Position=UDim2 .new(1,O3,0,O4),Size=UDim2 .new(0,32,0,32),BackgroundColor3=z.ctl,BackgroundTransparency=B6 and 0 or 1,
BorderSizePixel=0,AutoButtonColor=true},O2)ae(lk,8)c.ic[lk]=c.icon(lk,rI,18,B6 and z.t1 or z.t2,UDim2 .new(0,7,0,7))
return lk end function c.field(O5,O6,O7,O8,B7)local ll=V("TextBox",{Text=O6,PlaceholderText=O7 or"",Size=UDim2 .new(0,O8,0,36),BackgroundColor3=z.well,BorderSizePixel=0,
Font=au.m,TextSize=c.KIND.body[2],TextColor3=z.t1,PlaceholderColor3=z.t3,ClearTextOnFocus=false,TextTruncate=Enum.TextTruncate.AtEnd,
TextXAlignment=Enum.TextXAlignment.Left},O5)ae(ll,9)c.pad(ll,12,0,12,0)if B7 then c.tx(ll,B7,"small",z.t3,nil,nil,true)end
return ll end function c.put2(B8,O9)local O_,Pa=pcall(function()return B8:IsFocused()end)if not(O_ and Pa)then c.put(B8,O9)end
end function c.commit(cn,Pb,B9)c.on(cn.FocusLost,function()local Pc,Pd=Pb(cn.Text)c.shown[cn]=nil if Pc then c.put(cn,B9())c.saveSoon()return end
c.toast(Pd or"That is not a number I can use","warn")cn.TextColor3=z.bad task.delay(0.8,function()if j.alive and cn.Parent then cn.TextColor3=z.t1 c.shown[cn]=nil c.put(cn,B9())end
end)end)end function c.sect(B_,Ca,Cb)local Cc=V("Frame",{Size=UDim2 .new(1,0,0,26),BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=c.nextIn(B_)},B_)
local rJ=c.wide(Ca,"sec")+8 c.tx(Cc,Ca,"sec",z.t1,UDim2 .new(0,0,0,7),UDim2 .new(0,rJ,0,19))if Cb then return c.tx(Cc,Cb,"tiny",z.t2,UDim2 .new(0,rJ,0,9),UDim2 .new(1,-rJ,0,16),true)end
end function c.surf(Cd,Pe,Pf)local lm=V("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=z.surf,BorderSizePixel=0,
LayoutOrder=c.nextIn(Cd)},Cd)ae(lm,12)c.list(lm,Pf)c.pad(lm,c.L.spad,Pe or 4)return lm end function c.plain(Ce,Pg,rK)
local Cf=V("Frame",{Size=UDim2 .new(1,0,0,Pg),BackgroundColor3=rK or z.win,BackgroundTransparency=rK and 0 or 1,BorderSizePixel=0,
LayoutOrder=c.nextIn(Ce)},Ce)if rK then ae(Cf,12)end return Cf end function c.hair(Ph,Pi)if Pi>1 then c.box(Ph,0,0,{1,0},1,z.hair)end end
function c.note(Pj,Pk,rL,Pl)local rM=c.plain(Pj,18)local Pm=rL and c.icon(rM,rL,16,z.t3,UDim2 .new(0,c.L.spad,0,1))or c.dotAt(rM,c.L.spad,5,8,Pl or z.t3)
return c.tx(rM,Pk,"small",z.t2,UDim2 .new(0,c.L.spad+17+(rL and 8 or 0),0,0),UDim2 .new(1,-(2*c.L.spad+17),1,0)),Pm
end function c.kvRow(Cg,Pn,d1)local Ch=c.nextIn(Cg)local rN=V("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,BorderSizePixel=0,
LayoutOrder=Ch},Cg)c.hair(rN,Ch)d1=d1 or 104 local Ci=d1>0 and c.tx(rN,Pn,"smallm",z.t1,UDim2 .new(0,0,0,9),UDim2 .new(0,d1,0,16))or nil
if not Ci then d1=-12 end local fl=c.tx(rN,"","small",z.t2,UDim2 .new(0,d1+12,0,0),UDim2 .new(1,-(d1+12),0,34))
fl.AutomaticSize,fl.TextWrapped,fl.TextTruncate,fl.TextYAlignment=Enum.AutomaticSize.Y,true,Enum.TextTruncate.None,Enum.TextYAlignment.Top
c.pad(fl,0,9,0,9)return fl,Ci end function c.empty(Po,Pp)local Cj=c.surf(Po,14)local ln=c.tx(Cj,Pp,"small",z.t2,nil,UDim2 .new(1,0,0,16))
ln.TextWrapped,ln.TextTruncate,ln.AutomaticSize=true,Enum.TextTruncate.None,Enum.AutomaticSize.Y return ln,Cj
end function c.stats(Pq,Pr,Ck)local Cl=c.L local rO=c.plain(Pq,Ck and 70 or 50)local Cm,lo={},{0,0.355,0.73}for fm,Ps in ipairs(Pr)do
local Pt=((lo[fm+1]or 1)-lo[fm])local Cn,lp=UDim2 .new(lo[fm],Cl.spad*(1-lo[fm]),0,0),nil lp=function(Pu)return UDim2 .new(Pt,-(fm==3 and Cl.spad*0.27 or 12),0,Pu)end
local function rP(Pv)return UDim2 .new(Cn.X.Scale,Cn.X.Offset,0,Pv)end local rQ={k=c.tx(rO,Ps,"small",z.t2,rP(2),lp(16)),v=c.rich(c.tx(rO,"-","num",z.t1,rP(20),lp(28)))}
rQ.v.TextTruncate=Enum.TextTruncate.None if Ck then rQ.f=c.tx(rO,"","tiny",z.t2,rP(51),lp(16))end Cm[fm]=rQ end
return Cm end function c.srow(Co,Pw,Px,lq)lq=lq or{}local Cp=c.nextIn(Co)local lr=V("TextButton",{Name="Row",Text="",TextTransparency=1,TextSize=8,Font=au.r,Size=UDim2 .new(1,0,0,56),
BackgroundColor3=z.surf,BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,LayoutOrder=Cp},Co)c.hair(lr,Cp)
local rR={b=lr,ctl={},wide=lq.wide==true and c.L.phone,grow=lq.grow~=false,subText=Px,subCol=z.t2}rR.title=c.tx(lr,Pw,"body",z.t1)
c.sw[lr]=rR return rR end function c.add(Cq,Cr,Py,Pz)Cq.ctl[#Cq.ctl+1]={Cr,Py,Pz}return Cr end function c.geo(af)
local ls,Cs,Ct=0,#af.ctl,af.wide and 8 or 16 for PA,PB in ipairs(af.ctl)do ls=ls+PB[2]+(PA>1 and Ct or 0)end local rS=(af.wide or Cs==0)and c.L.sinner or c.L.sinner-ls-16
local fn=af.locked or af.subText local rT=af.locked and c.iconR and 20 or 0 local lt=(fn and af.grow and c.wide(fn,"tiny")>rS-rT)and 2 or 1
local lu=fn and(20+16*lt)or 19 local Cu=af.wide and(lu+20+(Cs>0 and 44 or 0))or math.max(56,lu+20)local hY=af.wide and 10 or math.floor((Cu-lu)/2)
af.b.Size=UDim2 .new(1,0,0,Cu)af.title.Position,af.title.Size=UDim2 .new(0,0,0,hY),UDim2 .new(0,rS,0,19)if fn and not af.sub then af.sub=c.tx(af.b,"","tiny",z.t2)end
if af.sub then af.sub.Visible=fn~=nil af.sub.Position,af.sub.Size=UDim2 .new(0,rT,0,hY+20),UDim2 .new(0,rS-rT,0,16*lt)
af.sub.TextWrapped,af.sub.TextYAlignment=lt>1,lt>1 and Enum.TextYAlignment.Top or Enum.TextYAlignment.Center c.put(af.sub,fn or"")
c.prop(af.sub,"TextColor3",af.locked and z.t2 or af.subCol)end if af.locked and not af.lockI then af.lockI=c.icon(af.b,"lock-closed",14,z.t2,UDim2 .new(0,0,0,hY+21))end
if af.lockI then af.lockI.Visible,af.lockI.Position=af.locked~=nil and c.iconR~=nil,UDim2 .new(0,0,0,hY+21)end
local lv=af.wide and 0 or-ls for Xj,lw in ipairs(af.ctl)do lw[1].Position=af.wide and UDim2 .new(0,lv,0,hY+lu+8+math.floor((36-lw[3])/2))or UDim2 .new(1,lv,0.5,-math.floor(lw[3]/2))
lv=lv+lw[2]+Ct end return af.b end function c.sub(bB,lx,Cv)if not bB then return end if bB.locked or(bB.subText==nil)~=(lx==nil)then bB.subText,bB.subCol=lx,Cv or z.t2 c.geo(bB)return end
bB.subText,bB.subCol=lx,Cv or z.t2 c.put(bB.sub,lx)c.prop(bB.sub,"TextColor3",bB.subCol)end c.OFF={OFF=true,GAME=true,["ALL DRAWN"]=true}
function c.skin(Cw)local aJ=c.sw[Cw]if not aJ then return end local rU=tostring(Cw.Text or""):match(":%s*(.-)%s*$")or""
local d2=aJ.locked and 0.45 or 0 if aJ.pill then local ly=rU~=""and not c.OFF[rU]c.prop(aJ.pill,"BackgroundColor3",ly and z.t1 or z.ctl)
c.prop(aJ.knob,"BackgroundColor3",ly and z.win or z.t3)c.prop(aJ.knob,"Position",UDim2 .new(0,ly and 19 or 3,0,3),ly)
c.prop(aJ.pill,"BackgroundTransparency",d2)c.prop(aJ.knob,"BackgroundTransparency",d2)end if aJ.opts then c.prop(aJ.track,"BackgroundTransparency",d2)
for PC,rV in pairs(aJ.opts)do local Cx=PC==rU c.prop(rV,"BackgroundTransparency",Cx and d2 or 1)c.prop(rV,"TextColor3",Cx and z.t1 or z.t2)
c.prop(rV,"TextTransparency",d2)end end if aJ.box then c.prop(aJ.box,"BackgroundTransparency",d2)c.prop(aJ.box,"TextTransparency",d2)
pcall(function()aJ.box.TextEditable=aJ.locked==nil end)end c.prop(aJ.title,"TextColor3",aJ.locked and z.t2 or z.t1)
end function c.switch(PD,PE,PG,PH,lz)local co=c.srow(PD,PG,PH,lz)if lz and lz.pre then lz.pre(co)end co.pill=c.add(co,ae(c.box(co.b,0,0,40,24,z.ctl),12),40,24)
co.knob=ae(c.box(co.pill,3,3,18,18,z.t3),9)c.geo(co)c.put(co.b,PE)return co.b end function c.segs(PI,PJ,PK,PL,PM,PN,PO)
local bl=c.srow(PI,PK,PL,PO)local hZ=3 bl.track,bl.opts=ae(c.box(bl.b,0,0,10,34,z.well),9),{}for PP,lA in ipairs(PM)do
local Cy=c.wide(lA[1],"smallm")+22 local rW=V("TextButton",{Text=lA[1],Font=au.m,TextSize=c.KIND.smallm[2],TextColor3=z.t2,BackgroundColor3=z.ctl2,
BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=true,Position=UDim2 .new(0,hZ,0,3),Size=UDim2 .new(0,Cy,0,28)},bl.track)
ae(rW,7)bl.opts[lA[2]]=rW hZ=hZ+Cy c.on(rW.MouseButton1Click,function()local Cz=c.lockOf(bl.b)if Cz then c.toast(Cz,"lock")return end
c.did(function()PN(PP,lA[2])end)end)end bl.track.Size=UDim2 .new(0,hZ+3,0,34)c.add(bl,bl.track,hZ+3,34)c.geo(bl)
c.put(bl.b,PJ)return bl.b end function c.chip(PQ,PR,PS,PT)local CA=V("TextButton",{Text=PR,Font=au.m,TextSize=c.KIND.smallm[2],TextColor3=z.t2,BackgroundColor3=z.surf,BorderSizePixel=0,
AutoButtonColor=true,Position=UDim2 .new(1,PS,0,2),Size=UDim2 .new(0,PT,0,32)},PQ)ae(CA,8)return CA end function c.lit2(CB,CC)
c.prop(CB,"BackgroundColor3",CC and z.ctl2 or z.surf)c.prop(CB,"TextColor3",CC and z.t1 or z.t2)end function c.sync(CD)
local CE,CG=c.def[CD],rawget(c,CD)if CE and CG then c.put(CG,CE.get())end end function c.syncPage(PU)for Xk,CH in ipairs(c.names[PU]or{})do if c.def[CH]then c.sync(CH)end end end
function c.syncAll()for PV in pairs(c.built)do c.syncPage(PV)end end function c.did(PW)c.anim=2 local CI,PY=pcall(PW)
if CI then pcall(c.syncAll)end c.anim=nil if not CI then K("UI ERR "..tostring(PY))end if c.paintNow then pcall(c.paintNow)end
c.saveSoon()end function c.saveSoon()j.saveDue=H()+2.5 if j.savePend then return end j.savePend=true task.spawn(function()
while j.alive and H()<j.saveDue do task.wait(0.3)end j.savePend=false if not j.alive or not j.autoload or j.autoload==""then return end
local lB=c.tm()if lB and type(lB.hk)=="table"and lB.hk.saveAt then lB.hk.saveAt=0 return end local PZ=j.config
pcall(eE,j.autoload)j.config=PZ end)end function c.managed(rX,CJ)local lC=type(rX)=="string"and rX or c.nameOf[rX]
if not lC then return false end if c.locks[lC]==CJ then return true end c.locks[lC]=CJ c.lockShow(lC)return true
end function c.lockShow(rY)local CK=rawget(c,rY)local h0=CK and c.sw[CK]if h0 and h0 .locked~=c.locks[rY]then h0 .locked=c.locks[rY]c.geo(h0)c.skin(h0 .b)end
end function c.tm()local rZ=aB.SAB_TEAM return type(rZ)=="table"and rZ.alive==true and rZ or nil end function c.teamSync()
local h1=c.tm()if h1==c.teamSeen then return end c.teamSeen=h1 for Xl,P0 in ipairs(c.copyKeys(c.locks))do c.managed(P0,nil)end
if h1 and type(h1 .managedUI)=="function"then pcall(h1 .managedUI,c)end end function c.copyKeys(P1)local r0={}for P2 in pairs(P1)do r0[#r0+1]=P2 end return r0 end
function c.money(fo,P3)if type(fo)~="number"then return"-"end local fp=1 while math.abs(fo)>=1000 and fp<#f4 do fo,fp=fo/1000,fp+1 end
local lD=string.format(P3 and(fo>=100 and"%.0f"or"%.1f")or"%.2f",fo)if lD:find(".",1,true)then lD=lD:gsub("%.?0+$","")end
return lD..(fp>1 and((fp>4 and" "or"")..f4[fp])or"")end function c.dur(bC)bC=math.max(0,math.floor(tonumber(bC)or 0))
if bC>=86400 then return("%d d %d h"):format(math.floor(bC/86400),math.floor(bC%86400/3600))end if bC>=3600 then return("%d h %d min"):format(math.floor(bC/3600),math.floor(bC%3600/60))end
if bC>=60 then return("%d min"):format(math.floor(bC/60))end return bC.." s"end function c.bare(P4)return(tostring(P4):gsub("%s*Butter$",""))end
function c.nice(P5)return((c.bare(ax(P5)):gsub("(%l)(%u)","%1 %2")))end c.WORDS={{"^pulling the lever.*","Pulling the lever"},{"^helping a wax.*","Helping with a wax"},{"^collecting money.*","Collecting cash"},
{"^selling%.+$","Selling"},{"^selling (.-) %(gift%)$","Selling %1, a gift"},{"^selling (.-) %(.-%)$","Selling %1"},
{"^waxing%.+$","Waxing"},{"^waxing (.-) %(.-free%)$","Waxing %1"},{"^waxing %(manual%).*","Waxing"},{"^buying%.+$","Buying"},
{"^buying %(manual%).*","Buying"},{"^buying (.-) via .*","Buying %1"},{"^confirming (.-) %(.*","Checking %1"},
{"^opening crate%.*$","Opening a crate"},{"^opening the crate window.*","Opening a crate"},{"^coming back.*","Coming back"},
{"^grabbing a butter.*","Grabbing a butter from the shower"},{"^sitting at the campfire.*","Going to the campfire"},
{"^at the campfire: %+?([^%s]+) cash.*","At the campfire, %1 more cash"},{"^holding (.-) %- Limited butters go to ([^,]+).*","Holding %1 for %2"},{"^holding (.-) %- 0 free stations","Holding %1, every station is busy"},
{"^holding (.-) %- glaze team.*","Holding %1 until a wax has finished"},{"^holding (.-) %- no waxing.*","Holding %1 to give to another account"},
{"^holding (.-) %(.-%) %- selling is off","Holding %1, selling is off"},{"^holding (.-) %(.-%) %- selling is not.*","Could not sell %1: try Sell on the Autofarm page"},
{"^0 free stations.*","Every station is busy, waiting for a wax"},{"^BuyPrompt of.*","Cannot find the buy button on your plot"},
{"^nothing ticked.*","Nothing is ticked, pick butters on the Butters page"},{"^target on pad.*","The butter is there, waiting for the Buy button"},
{"^on pad: (.-) %[.*sold out%)","%1 is not wanted"},{"^on pad: (.-) %[.*","%1 is not wanted"},{"^rolled (.-) %[.*","Rolled %1, not wanted"},
{"^no result on pad.*","Waiting for the next roll"},{"^cash short.-have %$([^,%s]+).*","Short of cash, you have $%1"},
{"^buy did not go through.*","The buy did not go through, trying again"},{"^cooldown after.*","Just bought one"},
{"^waiting for character","Waiting for your character"},{"^own plot not found yet","Looking for your plot"},{"^starting$","Starting"},
{"^(.-) on the pad %- opening its window","Opening %1"},{"^(.-) waiting %- opening it.*","Opening %1"},{"^(.-) rolled %- waiting for it to land.*","%1 rolled, waiting for it to land"},{"^(.-) window is yours.*","Open or discard the %1 yourself"},
{"^(.-) %- its buttons do not respond.*","Open the %1 yourself, its buttons do not react"},{"^(.-) window open %- .*","Open the %1 yourself"},
{"^(.-) waiting %- .*","%1: could not open it, trying again soon"},{"^the Derby comes first.*","Skipped, the Derby comes first"},
{"^helped (%d+) waxes here, (%d+) for the guild | none.*","Helped %1 waxes, %2 for the guild. Nobody needs help right now."},
{"^helped (%d+) waxes here | none.*","Helped %1 waxes. Nobody needs help right now."},{"^helped (%d+) waxes here, (%d+) for the guild$","Helped %1 waxes, %2 for the guild"},
{"^helped (%d+) waxes here$","Helped %1 waxes"},{"^looking for waxes to help","Looking for waxes to help"},{"^helping is off","Off"},
{"^paused %- memory (%d+) MB.*","Paused, memory is high (%1 MB)"},{"^the server keeps refusing helps.*","The server refuses helps, trying again in a minute"},
{"^the game's help remote is missing","The game's help call is missing"},{"^no campfire now.*","No campfire right now"},
{"^the campfire is full.*","Full, waiting for a free log"},{"^the campfire is not loaded yet","Not loaded yet"},{"^campfire is off","Off"},
{"^kept losing the seat.*","Kept losing the seat, trying again in 10 min"},{"^all quests done for today","All done for today"},{"^open: (.*)","Open: %1"},
{"^switch Auto Roll (%a+) once.*","Switch Auto Roll %1 once in the game so it can be copied"},{"^pick your Auto Roll choices.*","Pick your Auto Roll choices once in the game"},
{"^auto roll  running.*","Running"},{"^auto roll  stopped.*","Stopped"},{"^index / best: off","Off"},{"^index: complete$","Complete"},
{"^watching the pen.*","Watching the pen."},{"^auto adopt is off","Buys pets marked Adopt when they show up."},{"^pet data not loaded yet","The pets have not loaded yet."},
{"^auto wish is off","Keeps a wish going for pets marked Wish."},{"^no pet has WISH ticked","No pet has Wish on."},{"^running: none yet","Starting a wish."},
{"^running: (.*)",function(P6)return"Wishing for "..P6:gsub(" (%d+)m",", %1 min").."."end},{"^(%d+) running, the next one ends in (%d+)m","%1 wishes running, the next ends in %2 min."},
{"^need %$(%S+) to wish for (.*)","Needs $%1 to wish for %2."},{"^teams are already the best.*","Already the best you can have."},
{"^a wax finishes soon.*","Waits: a wax finishes soon."},{"^teams rebuilt (%S+)","Rebuilt at %1."},{"^building%.+","Working on it."},
{"^auto teams is off","Off: you keep the pets you wear."},{"^rebuilding teams.*","Rebuilding the teams."},}function c.say(fq)
fq=tostring(fq or""):gsub("^%[stopped%] ?",""):gsub("%.%.%.$","")for Xm,r1 in ipairs(c.WORDS)do if fq:find(r1[1])then fq=fq:gsub(r1[1],r1[2],1)break end
end return c.tidy(fq)end function c.tidy(r2)r2=tostring(r2):gsub(" %- ",", "):gsub(" | ",". "):gsub("%s%s+"," "):gsub("%f[%u](%u%u%u%u+)%f[%A]",function(P7)return P7:lower()end)
return(r2:gsub("^%l",string.upper))end function c.sayIndex(P8)local r3={}for r4 in(tostring(P8).." | "):gmatch("(.-) | ")do
r4=r4:gsub("^index: complete","Complete"):gsub("^index: (%d+) to get, (%d+) waxing","%1 missing, %2 on the way")
:gsub("^index / best: off","Off"):gsub("^upgrades: none better.*","Nothing beats your stack"):gsub("^upgrades: (%d+) butters?","%1 butters beat your stack")
:gsub("^best: ","Best butter "):gsub("^crate: ","Best crate "):gsub("^shower: (%d+)","%1 caught in the shower")
r3[#r3+1]=c.tidy(r4)end return table.concat(r3,". ").."."end c.LOGS={{"^HELPED guildmate (.-)'s wax.*","Helped guildmate %1's wax"},{"^HELPED (.-)'s wax %(station (%w+)%)","Helped %1's wax at station %2"},
{"^BOUGHT (.-) via .*","Bought %1"},{"^WAXED (.-) #%d+ at (%w+) via .*","Waxed %1 at station %2"},{"^SOLD (.-) at .*","Sold %1"},
{"^COLLECTED %(.-%) %+?(%$%S+)","Collected %1"},{"^COLLECTED %(.-%) no cash.*","Collected, but the cash did not change"},
{"^ROLL (.-) %[.-%] = TARGET","Rolled %1, a wanted one"},{"^GIFT from (.-): (.-) %- .*","%1 gave you %2"},{"^OPENED (.-) %-> (.-) %(.*","Opened %1: %2"},{"^OPENED (.-) %-> (.*)","Opened %1: %2"},{"^OPENED (.-) %(.*","Opened %1"},
{"^(.-) is waiting on your stand","A %1 is waiting on your stand"},{"^(.-) is not ticked %- leaving it.*","%1 is not ticked, left on the stand"},
{"^REFUSED TO WAX (.-) %- .*","%1 is not ticked, so it was not waxed"},{"^place: hands are empty","Nothing in your hands to wax"},
{"^place: no free station","No free wax station"},{"^buy: nothing on the pad","There is nothing on the pad to buy"},
{"^not buying: have %$(%S-), .*","Not enough cash, you have $%1"},{"^GLAZED! (.-) on station (%w+).*","%1 at station %2 came out glazed"},
{"^wax done on station (%w+): (.-), no glaze.*","%2 at station %1 is done"},{"^team: (.-) %(.*","Pets on: %1"},{"^team: (.*)","Pets on: %1"},
{"^ADOPTED (.*)","Adopted %1"},{"^WISHED for (.-) %(.*","Wished for %1"},{"^FUSED (%d+) (.-) %-> (.*)","Fused %1 %2 into a %3"},
{"^TEAM (%w+) rebuilt.*","Team %1 rebuilt"},{"^SAT at the campfire.*","Sat down at the campfire"},{"^GRABBED (.-) %[.*","Caught %1 from the shower"},
{"^health: (%d+) fps.*really (%S+ GB)","Running at %1 fps, %2 of memory in use"},{"^health: (%d+) fps.*","Running at %1 fps"},{"^START$","Started"},{"^STOP$","Stopped"},{"^v%d+ loaded","Churn is ready"},
{"^started by itself","Started by itself"},{"^ghost: off","Your character is visible again"},{"^ghost: helps only","Your character hides while helping"},
{"^ghost: full","Your character stays hidden"},{"^ROBUX PROMPT BLOCKED.*","Closed a Robux prompt"},{"^INDEX: (.-) is in your Index now.*","%1 is in your Index now"},
{"^CLAIMED (.-) quest: (.-) %(.*","Claimed: %2"},{"^QUEST: pulling the lever (%d+) times.*","Pulling the lever %1 times for a quest"},
{"^catalog: (%d+) butters in (%d+) rarities","Read %1 butters in %2 rarities"},{"^loaded config (.*)","Loaded the setup %1"},
{"^REJOIN .*","Rejoining"},{"^collect every (%d+)s","Collecting every %1 s"},{"^could not sell (.-) %(.*","Could not sell %1"},
{"^gave up waiting to start.*","Could not start by itself, tap Start"},{"^COLLECT: pad not found.*","Cannot find the collector: stand on it and save the spot"},
}function c.sayLog(CL)local CM,h2=tostring(CL):match("^(%d%d:%d%d:%d%d) (.*)$")h2=h2 or tostring(CL)for Xn,r5 in ipairs(c.LOGS)do
if h2:find(r5[1])then return CM or"",(h2:gsub(r5[1],r5[2],1))end end return CM or"",c.tidy(h2)end c.names={farm={"startB","sBought","sPlaced","sSold","sColl"},
run={"colT","secB","sellT","arT","questT","buyB","plB","sellB","crateB","padB"},but={"ixT","bestT","butList"},
crt={"crateT","bcT","crtList","crtInfo"},pet={"pbT","pwT","pfT","petList"},team={"tmT","tmBuild","tmBuildNow","tmLead","teamList"},
srv={"helpT","helpGT","gxpT","srvHelp","campT","srvCamp","ghostT","srvGhost"},adm={"admBig","admSub","shT","snapT","admStat"},
set={"startT","rejT","rejB","autoB","pfCalm","pfLite","pfBases","pfHud","pfRender","pfFps","pfMem","pfInfo","cfgName","cfgPick","cfgLoad","cfgSave","cfgAuto","killAsk","killB"},
alt={"altNote"},}for P9,P_ in pairs(c.names)do for Xo,Qa in ipairs(P_)do c.lazy[Qa]=P9 end end for Xp,Qb in ipairs({"reason","tgt","info","log","helpL","campL","questL","arL","ixL","sFree","padL","butInfo","pInfo","planInfo",
"tmInfo","tmList","admBoost","admFeed","cfgMsg","autoMsg","rejMsg","passInfo"})do c[Qb]={Text=""}end c.reason.Text="starting"
setmetatable(c,{__index=function(r6,CN)local r7=rawget(r6,"lazy")[CN]if r7 and not rawget(r6,"built")[r7]and j.alive then
c.build(r7)return rawget(r6,CN)end end})function c.build(bR)if c.built[bR]or not c.pages[bR]then return end c.built[bR],c.conns[bR]=true,c.conns[bR]or{}
local Qc,Qd=c.scope,c.anim c.scope,c.anim=bR,nil local Qe,Qf=pcall(c.pages[bR],c[bR])if not Qe then j.uiErrs=j.uiErrs+1 K("UI ERR "..bR..": "..tostring(Qf))end
for Xq,h3 in ipairs(c.names[bR]or{})do local lE=rawget(c,h3)if lE then c.nameOf[lE]=h3 local lF=c.def[h3]if lF then
c.put(lE,lF.get())if lF.act then c.on(lE.MouseButton1Click,function()local CO=c.locks[h3]if CO then c.toast(CO,"lock")return end
c.did(lF.act)end)end end c.lockShow(h3)end end c.scope,c.anim=Qc,Qd end function c.evict(cp)if not c.built[cp]then return end
c.built[cp]=nil for Xr,Qg in ipairs(c.conns[cp]or{})do pcall(function()Qg:Disconnect()end)end c.conns[cp]=nil
for Xs,Qh in ipairs(c.names[cp]or{})do rawset(c,Qh,nil)end if c.gone[cp]then c.gone[cp]()end for Xt,CP in ipairs(c[cp]:GetChildren())do if CP:IsA("GuiObject")then CP:Destroy()end end
c.ord[c[cp]]=nil end local r8=O:FindFirstChildOfClass("PlayerGui")or O:WaitForChild("PlayerGui")for Xu,Qi in ipairs({"SABFarmGui","SABToggle"})do local CQ=r8:FindFirstChild(Qi)if CQ then CQ:Destroy()end end
local lG=V("ScreenGui",{Name="SABFarmGui",ResetOnSpawn=false,DisplayOrder=999,IgnoreGuiInset=true,ZIndexBehavior=Enum.ZIndexBehavior.Sibling},r8)
local CS=V("ScreenGui",{Name="SABToggle",ResetOnSpawn=false,DisplayOrder=1000,IgnoreGuiInset=true,ZIndexBehavior=Enum.ZIndexBehavior.Sibling},r8)
c.measure()function c.spot(Qj)local lH,CT=Qj.Position,rB()or{X=1280,Y=800}return math.floor(lH.X.Scale*CT.X+lH.X.Offset+0.5),math.floor(lH.Y.Scale*CT.Y+lH.Y.Offset+0.5)
end local function bm(h4,Qk)local r9=rB()if not(r9 and h4 and h4 .Parent)then return end return pcall(function()
local CU,CV=c.spot(h4)local h5=h4 .AbsoluteSize local r_=Qk and math.max(h5 .X,h5 .Y)or 70 local CW=math.clamp(CU,math.min(0,r_-h5 .X),math.max(0,r9 .X-math.min(h5 .X,r_)))
local CX=math.clamp(CV,0,math.max(0,r9 .Y-math.min(h5 .Y,r_)))if CW~=CU or CX~=CV then h4 .Position=UDim2 .new(0,CW,0,CX)end
end)end local function h6(Ql)return{c.spot(Ql)}end local fr={}j.dragMoved={}local function sa(h7,CY,sb)aA(h7 .InputBegan:Connect(function(fs)
if fs.UserInputType~=Enum.UserInputType.MouseButton1 and fs.UserInputType~=Enum.UserInputType.Touch then return end
local sc={start=fs.Position,from=CY.Position,moved=0,target=CY,input=fs,onDrop=sb}fr[h7],j.dragMoved[h7]=sc,0
local sd sd=fs.Changed:Connect(function()if fs.UserInputState==Enum.UserInputState.End and fr[h7]==sc then fr[h7]=nil
if sd then sd:Disconnect()end if sb then sb(sc.moved)end end end)end))end aA(uk.InputChanged:Connect(function(lI)
if lI.UserInputType~=Enum.UserInputType.MouseMovement and lI.UserInputType~=Enum.UserInputType.Touch then return end
for Qm,bS in pairs(fr)do local se=bS.target if se and se.Parent then local CZ,C0=lI.Position.X-bS.start.X,lI.Position.Y-bS.start.Y
bS.moved=math.max(bS.moved,math.abs(CZ)+math.abs(C0))j.dragMoved[Qm]=bS.moved se.Position=UDim2 .new(bS.from.X.Scale,bS.from.X.Offset+CZ,bS.from.Y.Scale,bS.from.Y.Offset+C0)
end end end))aA(uk.InputEnded:Connect(function(lJ)if lJ.UserInputType~=Enum.UserInputType.MouseButton1 and lJ.UserInputType~=Enum.UserInputType.Touch then return end
for Qn,lK in pairs(fr)do if lK.input==lJ or lJ.UserInputType==Enum.UserInputType.MouseButton1 then fr[Qn]=nil
if lK.onDrop then lK.onDrop(lK.moved)end end end end))do local cq=c.L local C1,C2=math.floor((cq.vw-cq.w*cq.scale)/2),math.floor((cq.vh-cq.h*cq.scale)/2)
if j.winPos then C1,C2=j.winPos[1],j.winPos[2]end c.root=V("Frame",{Name="Root",Size=UDim2 .new(0,cq.w,0,cq.h),Position=UDim2 .new(0,C1,0,C2),BackgroundTransparency=1,
BorderSizePixel=0},lG)c.scaler=V("UIScale",{Scale=cq.scale},c.root)for Xv,d3 in ipairs({{10,10,0.93,26},{4,6,0.90,20}})do
local Qo=V("Frame",{Position=UDim2 .new(0,-d3[1],0,d3[2]-d3[1]),Size=UDim2 .new(1,2*d3[1],1,2*d3[1]),BackgroundColor3=z.black,
BackgroundTransparency=d3[3],BorderSizePixel=0},c.root)ae(Qo,d3[4])end c.body=V("Frame",{Name="Window",Position=UDim2 .new(0,0,0,0),Size=UDim2 .new(1,0,1,0),BackgroundColor3=z.win,BorderSizePixel=0,Active=true,ZIndex=2},c.root)
ae(c.body,16)c.edge(c.body)end c.railBg=V("Frame",{Size=UDim2 .new(0,c.L.side,1,0),BackgroundColor3=z.side,BorderSizePixel=0},c.body)
ae(c.railBg,16)V("Frame",{Size=UDim2 .new(0,16,1,0),Position=UDim2 .new(1,-16,0,0),BackgroundColor3=z.side,BorderSizePixel=0},c.railBg)
c.title=V("Frame",{Size=UDim2 .new(1,0,0,c.L.top),BackgroundTransparency=1,BorderSizePixel=0,Active=true},c.body)
c.brand=c.box(c.railBg,18,16,140,28)c.logo(c.brand,0,6)c.brandL=c.tx(c.brand,"Churn","now",z.t1,UDim2 .new(0,31,0,0),UDim2 .new(1,-31,1,0))
c.tabs=c.railBg local function c2(Qp,Qq,C3)local h8=V("TextButton",{Text="",Font=au.b,TextSize=17,TextColor3=z.t2,BackgroundColor3=z.ctl,BackgroundTransparency=1,
BorderSizePixel=0,AutoButtonColor=false},c.railBg)ae(h8,9)local C4={b=h8,page=Qp,name=C3,icon=c.icon(h8,Qq,18,z.t2,UDim2 .new(0,11,0.5,-9))}
C4 .l=c.tx(h8,C3,"body",z.t2,UDim2 .new(0,40,0,0),UDim2 .new(1,-44,1,0))c.tabsAll[#c.tabsAll+1]=C4 return h8 end
c.tabFarm=c2("farm","house","Home")c.tabAlt=c2("alt","three-people","Accounts")c.tabRun=c2("run","arrow-rotate-right","Autofarm")
c.tabBut=c2("but","shopping-basket","Butters")c.tabPet=c2("pet","heart","Pets")c.tabSrv=c2("srv","two-people","Server")
c.tabAdm=c2("adm","star","Events")c.tabSet=c2("set","gear","Settings")c.PARENT={crt="but",team="pet"}c.TITLE={farm="Home",alt="Accounts",run="Autofarm",but="Butters",crt="Crates",pet="Pets",team="Teams",srv="Server",adm="Events",set="Settings"}
do c.who=V("TextButton",{Text="",BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false},c.railBg)c.tx(c.who,O.Name,"smallb",z.t1,UDim2 .new(0,0,0,6),UDim2 .new(1,0,0,17))
c.sideDot=c.dotAt(c.who,0,29,8)c.sideL=c.tx(c.who,"","tiny",z.t2,UDim2 .new(0,15,0,25),UDim2 .new(1,-15,0,16))
end local function sf(Qr)return V("TextButton",{Text=Qr,Font=au.b,TextSize=c.KIND.title[2],TextColor3=z.t1,BackgroundTransparency=1,BorderSizePixel=0,
AutoButtonColor=false,TextXAlignment=Enum.TextXAlignment.Left,Visible=false},c.body)end c.head,c.tabCrt,c.tabTeam=sf("Home"),sf("Crates"),sf("Teams")
c.head.Visible=true c.topDot=c.dotAt(c.body,0,0,8)c.topL=c.tx(c.body,"","small",z.t2)c.minB=c.iconBtn(c.body,"minus",-76,12)
c.xB=c.iconBtn(c.body,"x",-44,12)local function bT()local h9=V("ScrollingFrame",{BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=4,ScrollBarImageColor3=z.ctl2,
ScrollBarImageTransparency=0,CanvasSize=UDim2 .new(0,0,0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollingDirection=Enum.ScrollingDirection.Y,Visible=false},c.body)
if not h9 then error("the window could not be made: no ScrollingFrame")end c.lit[h9]={c.list(h9,12),c.pad(h9,20,0,14,20)}
return h9 end c.farm,c.run,c.but,c.crt,c.pet=bT(),bT(),bT(),bT(),bT()c.team,c.srv,c.adm,c.set,c.alt=bT(),bT(),bT(),bT(),bT()
c.tabKeys={"farm","alt","run","but","crt","pet","team","srv","adm","set"}function c.layout()local ai=c.L c.root.Size,c.scaler.Scale=UDim2 .new(0,ai.w,0,ai.h),ai.scale
c.railBg.Size=UDim2 .new(0,ai.side,1,0)c.title.Size=UDim2 .new(1,0,0,ai.top)c.brand.Visible,c.brandL.Visible=not ai.phone,not ai.icons
c.brand.Size=UDim2 .new(0,ai.icons and 24 or 140,0,28)if ai.icons then c.brand.Position=UDim2 .new(0,16,0,14)else c.brand.Position=UDim2 .new(0,18,0,16)end
c.who.Visible=not ai.icons c.who.Position,c.who.Size=UDim2 .new(0,18,1,-58),UDim2 .new(1,-28,0,48)local sh=ai.icons and 6 or 10
local h_=ai.phone and 8 or 60 local C5=(ai.phone and ai.h<330)and math.max(26,math.floor((ai.h-16-3*ai.nav)/8))or 36
for lL,ia in ipairs(c.tabsAll)do if lL==3 or lL==6 or(lL==8 and ai.phone)then h_=h_+ai.nav end ia.b.Position=(lL==8 and not ai.phone)and UDim2 .new(0,sh,1,ai.icons and-46 or-95)or UDim2 .new(0,sh,0,h_)
ia.b.Size=UDim2 .new(1,-2*sh,0,C5)ia.l.Visible=not ai.icons ia.b.Text=(ai.icons and not c.iconR)and ia.name:sub(1,1)or""
h_=h_+C5 end for Xw,Qs in ipairs({c.head,c.tabCrt,c.tabTeam})do Qs.TextSize=c.KIND.title[2]end c.minB.Position=UDim2 .new(1,ai.phone and-72 or-76,0,ai.phone and 8 or 12)
c.xB.Position=UDim2 .new(1,ai.phone and-40 or-44,0,ai.phone and 8 or 12)for Xx,Qt in ipairs(c.tabKeys)do local lM=c[Qt]
lM.Position,lM.Size=UDim2 .new(0,ai.side,0,ai.top),UDim2 .new(1,-(ai.side+(ai.phone and 4 or 6)),1,-ai.top-1)
c.lit[lM][1].Padding=UDim.new(0,ai.gap)local sj=c.lit[lM][2]sj.PaddingLeft,sj.PaddingRight,sj.PaddingBottom=UDim.new(0,ai.pad),UDim.new(0,ai.pad-(ai.phone and 4 or 6)),UDim.new(0,ai.pad)
end end do local C6,C7=c.L.phone and 20 or 24,math.floor(c.L.vh*0.45-20)if j.togPos then C6,C7=j.togPos[1],j.togPos[2]end
c.tgRoot=V("Frame",{Size=UDim2 .new(0,52,0,52),Position=UDim2 .new(0,C6,0,C7),BackgroundColor3=z.win,BorderSizePixel=0,Active=true},CS)
ae(c.tgRoot,16)c.edge(c.tgRoot)c.logo(c.tgRoot,12,15,true)c.tgBtn=V("TextButton",{Text="",Size=UDim2 .new(1,0,1,0),BackgroundTransparency=1,AutoButtonColor=false,BorderSizePixel=0,ZIndex=2},c.tgRoot)
local Qu=c.dotAt(c.tgRoot,40,-4,16,z.win)c.tgDot=c.dotAt(Qu,3,3,10)c.tgGhost=V("TextButton",{Text="G: OFF",TextTransparency=1,TextSize=8,Size=UDim2 .new(0,84,0,26),Position=UDim2 .new(0.5,-42,1,6),
BackgroundColor3=z.win,AutoButtonColor=true,BorderSizePixel=0},c.tgRoot)ae(c.tgGhost,9)c.edge(c.tgGhost)c.ghostL=c.tx(c.tgGhost,"Ghost off","tinym",z.t2)
c.ghostL.TextXAlignment=Enum.TextXAlignment.Center c.nameOf[c.tgGhost]="ghostT"end ad(c.tgGhost,function()c.did(o.cycleGhost)end)
function c.chipPlace()local sk=c.spot(c.tgRoot)local C8=math.clamp(-16,-sk+4,math.max(-sk+4,c.L.vw-sk-88))c.prop(c.tgGhost,"Position",UDim2 .new(0,C8,1,6),C8)
end function o.paintGhost()local lN=o.ghostMode()c.sync("ghostT")c.put(c.tgGhost,o.GHOST[lN][2])c.put(c.ghostL,lN==2 and"Ghost on"or(lN==1 and"Ghost helps"or"Ghost off"))
c.prop(c.ghostL,"TextColor3",lN>0 and z.t1 or z.t2)end do c.mini=V("Frame",{Name="Mini",Size=UDim2 .new(0,math.min(380,c.L.vw-16),0,52),BackgroundColor3=z.win,BorderSizePixel=0,Active=true,Visible=false},lG)
ae(c.mini,14)c.edge(c.mini)c.logo(c.mini,14,18)c.miniL=c.tx(c.mini,"","smallm",z.t1,UDim2 .new(0,47,0,9),UDim2 .new(1,-140,0,17))
c.miniS=c.tx(c.mini,"","tiny",z.t2,UDim2 .new(0,47,0,27),UDim2 .new(1,-140,0,16))c.miniB=c.iconBtn(c.mini,"stop-small",-84,10,true)
c.miniO=c.iconBtn(c.mini,"two-stacked-squares",-44,10)end function c.bubble(Qv,C9,ib,Qw)local C_=c.wide(C9,"smallm")+28+(ib and 28 or 0)
local lO=V("Frame",{Name="Bubble",Size=UDim2 .new(0,C_,0,40),BackgroundColor3=z.ctl2,BorderSizePixel=0,ZIndex=20},Qv)
ae(lO,11)if ib then c.icon(lO,ib,18,Qw,UDim2 .new(0,14,0,11))end c.tx(lO,C9,"smallm",z.t1,UDim2 .new(0,ib and 42 or 14,0,0),UDim2 .new(1,ib and-56 or-28,1,0))
return lO,C_ end function c.hint(Qx)if c.hintF then c.hintF:Destroy()c.hintF=nil end local d4,Da=c.bubble(c.tgRoot,Qx)
if not d4 then return end d4 .BackgroundColor3=z.win c.edge(d4)local Qy=c.spot(c.tgRoot)+62+Da>c.L.vw d4 .Position=UDim2 .new(0,Qy and-(Da+10)or 62,0,6)
c.hintF=d4 task.delay(4,function()if c.hintF==d4 then c.hintF=nil d4:Destroy()end end)end c.TOAST={good={"circle-check",z.good},warn={"triangle-exclamation",z.warn},lock={"lock-closed",z.t2}}
function c.toast(sl,Qz)c.toastText=sl if j.hidden or c.isMini then c.hint(sl)return end if c.toastF then c.toastF:Destroy()c.toastF=nil end
local Db,ie=c.TOAST[Qz or"good"]or c.TOAST.good,c.L local ft,lP=c.bubble(c.body,sl,Db[1],Db[2])if not ft then return end
lP=math.min(lP,ie.w-ie.side-16)ft.Size=UDim2 .new(0,lP,0,40)ft.Position=UDim2 .new(0,ie.side+math.floor((ie.w-ie.side-lP)/2),1,-56)
c.toastF=ft task.delay(3,function()if c.toastF==ft then c.toastF=nil ft:Destroy()end end)end function c.menuOff()if c.menuF then c.menuF:Destroy()c.menuF=nil end end
function c.menu(Dc,lQ,Dd,QA,QB)c.menuOff()if#lQ==0 then return end local d5,fu=c.L,8 local sm=V("TextButton",{Name="Menu",Text="",BackgroundTransparency=1,AutoButtonColor=false,Size=UDim2 .new(1,0,1,0),BorderSizePixel=0,ZIndex=15},c.body)
c.menuF=sm sm.MouseButton1Click:Connect(c.menuOff)local De,Df,Dg=Dc.AbsolutePosition,c.body.AbsolutePosition,Dc.AbsoluteSize
local sn,Dh,Di=(De.X-Df.X)/d5 .scale,(De.Y-Df.Y)/d5 .scale,math.max(QB or 0,Dg.X/d5 .scale)local so=math.min(#lQ*36+8,8*36+8,d5 .h-2*fu)
local sp=Dh+Dg.Y/d5 .scale+4 if sp+so>d5 .h-fu then sp=math.max(fu,Dh-so-4)end sn=math.clamp(sn,fu,math.max(fu,d5 .w-Di-fu))
local Dj=V("Frame",{Position=UDim2 .new(0,sn,0,sp),Size=UDim2 .new(0,Di,0,so),BackgroundColor3=z.ctl2,BorderSizePixel=0,Active=true},sm)
ae(Dj,9)local QC=V("ScrollingFrame",{Position=UDim2 .new(0,0,0,4),Size=UDim2 .new(1,-4,1,-8),BackgroundTransparency=1,BorderSizePixel=0,
ScrollBarThickness=4,ScrollBarImageColor3=z.t3,CanvasSize=UDim2 .new(0,0,0,#lQ*36)},Dj)for lR,Dk in ipairs(lQ)do
local Dl=V("TextButton",{Text="",BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,Position=UDim2 .new(0,0,0,(lR-1)*36),
Size=UDim2 .new(1,0,0,36)},QC)c.tx(Dl,Dk,lR==Dd and"smallb"or"small",lR==Dd and z.t1 or z.t2,UDim2 .new(0,12,0,0),UDim2 .new(1,-20,1,0))
Dl.MouseButton1Click:Connect(function()c.menuOff()QA(lR,Dk)end)end end function c.twice(c3,Dm,QD)if c.armed==c3 and H()<(c.armedTill or 0)then c.armed=nil QD()return end
local QE=c3 .Text c.armed,c.armedTill=c3,H()+4 c3 .Text=Dm task.delay(4,function()if j.alive and c3 .Parent and c3 .Text==Dm then c3 .Text=QE end if c.armed==c3 then c.armed=nil end end)
end function c.vis()for Xy,Dn in ipairs(c.tabKeys)do c[Dn].Visible=Dn==c.tab and not j.hidden and not c.isMini end end
function c.heads()local lS,lT=c.L,c.PARENT[c.tab]or c.tab local d6=(lT=="but"and c.tabCrt)or(lT=="pet"and c.tabTeam)or nil
local Do=c.PARENT[c.tab]~=nil local lU,cr=lS.phone and 48 or 56,lS.side+lS.pad local Dp=c.wide(c.TITLE[lT],"title")+4
c.put(c.head,c.TITLE[lT])c.head.Position,c.head.Size=UDim2 .new(0,cr,0,math.floor(lU/2)-20),UDim2 .new(0,Dp,0,40)
c.head.TextColor3=Do and z.t3 or z.t1 c.tabCrt.Visible,c.tabTeam.Visible=d6==c.tabCrt,d6==c.tabTeam cr=cr+Dp if d6 then
local Dq=c.wide(d6 .Text,"title")+4 d6 .Position,d6 .Size=UDim2 .new(0,cr+14,0,math.floor(lU/2)-20),UDim2 .new(0,Dq,0,40)
d6 .TextColor3=Do and z.t1 or z.t3 cr=cr+14+Dq end local Dr=lS.icons and c.tab~="farm"c.topDot.Visible,c.topL.Visible=Dr,Dr
c.topDot.Position=UDim2 .new(0,cr+12,0,math.floor(lU/2)-4)c.topL.Position,c.topL.Size=UDim2 .new(0,cr+28,0,math.floor(lU/2)-9),UDim2 .new(1,-(cr+28+84),0,18)
end local function sq(c4)c.menuOff()for Xz,Ds in ipairs(c.tabKeys)do if Ds~=c4 then c.evict(Ds)end end c.tab=c4
c.build(c4)c.syncPage(c4)c.anim=c.tapped local QF=c.PARENT[c4]or c4 for XA,bU in ipairs(c.tabsAll)do local c5=bU.page==QF
c.prop(bU.b,"BackgroundTransparency",c5 and 0 or 1)c.prop(bU.icon,"TextColor3",c5 and z.butter or z.t2)c.prop(bU.b,"TextColor3",c5 and z.butter or z.t2)
c.prop(bU.l,"TextColor3",c5 and z.t1 or z.t2)c.prop(bU.l,"Font",c5 and au.b or au.m)if bU.icon and c.iconR and bU.on~=c5 then bU.on=c5 pcall(function()bU.icon.FontFace=c5 and c.iconB or c.iconR end)end
end c.anim=nil c.heads()c.vis()pcall(function()c[c4].CanvasPosition=Vector2 .new(0,0)end)if c4=="alt"then local Dt=c.tm()
local Du=c.altShown or(Dt and Dt.paint)if type(Du)=="function"then pcall(Du)end end if c.paintNow then pcall(c.paintNow)end
end function c.go(QG)c.tapped=2 sq(QG)c.tapped=nil end function c.restyle()c.menuOff()c.measure()c.layout()for XB,QH in ipairs(c.tabKeys)do c.evict(QH)end
sq(c.tab)end ad(c.tabFarm,function()c.go("farm")end)ad(c.tabRun,function()c.go("run")end)ad(c.tabSrv,function()c.go("srv")end)
ad(c.tabAdm,function()c.go("adm")end)ad(c.tabBut,function()c.go("but")end)ad(c.tabSet,function()c.go("set")end)
ad(c.tabCrt,function()c.go("crt")end)ad(c.tabPet,function()c.go("pet")end)ad(c.tabTeam,function()c.go("team")end)
ad(c.tabAlt,function()c.go("alt")end)ad(c.head,function()local Dv=c.PARENT[c.tab]if Dv then c.go(Dv)end end)ad(c.who,function()c.go("farm")end)
local function aO(QI,sr,Dw)return{get=function()return QI..(y[sr]and": ON"or": OFF")end,act=function()y[sr]=not y[sr]if Dw then Dw()end end}
end c.def.colT=aO("COLLECT","Collect",function()j.lastCollect=H()end)c.def.sellT=aO("SELL THEM","SellJunk")c.def.arT=aO("AUTO ROLL","AutoRoll",function()task.spawn(M.apply,"you asked",true)end)
c.def.questT=aO("QUESTS","Quests",function()Q.at=0 end)c.def.crateT=aO("OPEN CRATES","Crates")c.def.helpT=aO("HELP WAXES","Help",function()N.nextAt,N.msg=0,y.Help and"looking for waxes to help"or"off"end)
c.def.helpGT=aO("GUILD CALLS","HelpGuild")c.def.gxpT=aO("GUILD XP BUYS","GuildXpBuy")c.def.campT=aO("CAMPFIRE","Campfire",function()P.nextAt,P.fails,P.lost=0,0,0 end)
c.def.shT=aO("GRAB SHOWER","Shower")c.def.snapT={get=function()return"SNAP GLAZE: "..(y.SnapGlaze~=false and"ON"or"OFF")end,act=function()y.SnapGlaze=y.SnapGlaze==false end}
c.def.pbT,c.def.pwT,c.def.pfT=aO("AUTO ADOPT","PetBuy"),aO("AUTO WISH","PetWish"),aO("AUTO FUSE","AutoFuse")c.def.ghostT={get=function()return o.GHOST[o.ghostMode()][1]end,act=o.cycleGhost}
c.def.startT=aO("START FARMING ON LOAD","AutoStart")c.def.rejT=aO("AUTO REJOIN","Rejoin")c.def.pfCalm={get=function()return"NO ANIMATIONS: "..(y.Calm and"ON"or"OFF")end,act=function()o.calm(not y.Calm)end}
c.def.pfLite={get=function()return"LITE MODE: "..(y.Lite and"ON"or"OFF")end,act=function()o.lite(not y.Lite)end}
c.def.pfHud={get=function()return"HIDE GAME HUD: "..(y.HideHud and"ON"or"OFF")end,act=function()o.hideHud(not y.HideHud)end}
c.def.pfRender={get=function()return"STOP 3D: "..(y.NoRender and"ON"or"OFF")end,act=function()o.render(not y.NoRender)end}
c.def.pfBases={get=function()return o.BASES[o.basesMode()]end,act=function()o.setBases((o.basesMode()+1)%3)end}
function c.setFps(Dx)if not o.cap(Dx)and Dx~=0 then K("this executor cannot cap fps")c.toast("This executor cannot limit the frame rate","warn")end end
c.def.pfFps={get=function()return"FPS CAP: "..((y.FpsCap or 0)~=0 and tostring(y.FpsCap)or"GAME")end,act=function()c.setFps(o.CAPS[((table.find(o.CAPS,y.FpsCap or 0)or 1)%#o.CAPS)+1])end}
c.def.tmT=aO("AUTO TEAMS","Teams",function()if y.Teams and y.TeamNormal==""then y.TeamNormal=J.current()end end)
c.def.tmBuild=aO("AUTO BUILD TEAMS","AutoBuild")function E.changed(QJ)task.spawn(function()pcall(E.tick)if QJ and not E.on()then E.fails,E.pauseUntil=0,0 pcall(E.sync,true)end
end)E.paint()end c.def.ixT={get=function()return"AUTO INDEX: "..(y.AutoIndex and"ON"or"OFF")end,act=function()
local QK=E.on()y.AutoIndex=not y.AutoIndex E.discAt=-100 E.changed(QK)end}function c.setBest(QL)local QM=E.on()
y.Best=QL E.stackAt=-100 E.changed(QM)end c.def.bestT={get=function()local ss=y.Best or 0 return ss==0 and"BEST BUTTER: OFF"or(ss==4 and"BEST: UPGRADES"or("BEST: TOP "..ss))
end,act=function()c.setBest(((y.Best or 0)+1)%5)end}c.def.bcT={get=function()return"BEST CRATE: "..(y.BestCrate and"ON"or"OFF")end,act=function()
local QN=E.on()y.BestCrate=not y.BestCrate E.changed(QN)end}function E.paint()for XC,QO in ipairs({"snapT","ixT","bestT","bcT","shT"})do c.sync(QO)end end
function o.paint()for XD,QP in ipairs({"pfLite","pfCalm","pfHud","pfRender","pfBases","pfFps"})do c.sync(QP)end
if rawget(c,"pfMem")then c.put2(c.pfMem,tostring(y.MemLimit))end end function o.applyAll()if y.Lite then o.lite(true)end
if y.Calm then o.calm(true)end if y.HideHud then o.hideHud(true)end if y.NoRender then o.render(true)end if y.HideBases then o.bases(true)end
if(y.FpsCap or 0)~=0 then o.cap(y.FpsCap)end o.paint()end c.pages.farm=function(cs)local as,ah=c.L,{}c.lit.home=ah
local fv=c.plain(cs,72,z.surf)ah.panel=fv ah.dot=c.dotAt(fv,as.spad,21,8)ah.now=c.tx(fv,"","now",z.t1,UDim2 .new(0,as.spad+17,0,14),UDim2 .new(1,-(2*as.spad+17+118),0,22))
ah.sub=c.tx(fv,"","small",z.t2,UDim2 .new(0,as.spad+17,0,39),UDim2 .new(1,-(2*as.spad+17+118),0,18))c.startB=c.btn(fv,"Start",{big=true,icon="play-small",w=106})
c.startB.Position=UDim2 .new(1,-(as.spad+106),0,14)ad(c.startB,function()e_(not j.running)if c.paintNow then c.paintNow()end end)
local lV=c.box(fv,as.spad,74,{1,-2*as.spad},84)ah.stick=lV ah.stickL=c.tx(lV,"","body",z.t1,nil,UDim2 .new(0.65,0,0,18))
ah.stickN=c.rich(c.tx(lV,"","small",z.t2,UDim2 .new(0.65,0,0,0),UDim2 .new(0.35,0,0,18),true))local su=ae(c.box(lV,0,26,{1,0},34,z.well),9)
ah.fill=c.box(su,0,0,10,{1,0})ae(c.box(ah.fill,0,0,{1,0},{1,0},z.butterLow),9)V("Frame",{Position=UDim2 .new(1,-8,0,0),Size=UDim2 .new(0,8,1,0),BackgroundColor3=z.butterLow,BorderSizePixel=0},ah.fill)
ae(c.box(ah.fill,0,0,{1,0},{1,-7},z.butter),9)V("Frame",{Position=UDim2 .new(1,-8,0,0),Size=UDim2 .new(0,8,1,-7),BackgroundColor3=z.butter,BorderSizePixel=0},ah.fill)
c.box(ah.fill,0,12,{1,0},{1,-19},z.butter)ah.slice=ae(c.box(su,0,0,7,{1,0},z.sliceLow),3)c.box(ah.slice,0,0,{1,0},{1,-7},z.slice)
ah.track,ah.marks,ah.nums=su,{},{}ah.stats=c.stats(cs,{"Income","Guild Derby","Cash"},true)local sv=c.plain(cs,162)
ah.two=sv local fw=ae(c.box(sv,0,0,{0.5,-as.gap/2},{1,0},z.surf),12)c.tx(fw,"Wax stations","sec",z.t1,UDim2 .new(0,as.spad,0,13),UDim2 .new(0.6,0,0,19))
ah.busy=c.tx(fw,"","tiny",z.t2,UDim2 .new(0.4,0,0,15),UDim2 .new(0.6,-as.spad,0,16),true)ah.cells,ah.cell=c.box(fw,as.spad,45,{1,4-2*as.spad},44),{}
ah.keys={}for QQ,QR in ipairs({z.butter,z.cream,z.other,z.ctl2})do ah.keys[QQ]={d=ae(c.box(fw,as.spad,104,8,8,QR),3),l=c.tx(fw,"","tiny",z.t2,UDim2 .new(0,0,0,100),UDim2 .new(0,10,0,16))}
end ah.next=c.tx(fw,"","tiny",z.t2,UDim2 .new(0,as.spad,0,128),UDim2 .new(1,-2*as.spad,0,16))local fy=ae(c.box(sv,0,0,{0.5,-as.gap/2},{1,0},z.surf),12)
fy.Position=UDim2 .new(0.5,as.gap/2,0,0)c.tx(fy,"Today","sec",z.t1,UDim2 .new(0,as.spad,0,13),UDim2 .new(0.35,0,0,19))
ah.reset=c.tx(fy,"","tiny",z.t2,UDim2 .new(0.3,0,0,15),UDim2 .new(0.7,-as.spad,0,16),true)ah.day={}for Dy=1,4 do
local sx=42+(Dy-1)*27 ah.day[Dy]={i=c.icon(fy,"circle",18,z.t2,UDim2 .new(0,as.spad,0,sx)),l=c.tx(fy,"","small",z.t1,UDim2 .new(0,as.spad+27,0,sx),UDim2 .new(0.62,-as.spad-27,0,18)),
v=c.tx(fy,"","tiny",z.t2,UDim2 .new(0.5,0,0,sx+1),UDim2 .new(0.5,-as.spad,0,16),true)}end c.sect(cs,"Since it started")
local Dz,ct=c.plain(cs,116,z.surf),{}for sy,QS in ipairs({"bought","waxed","sold","cash pickups","rolls","gifts","crates opened","in your hands"})do
local sz,DA=((sy-1)%4)/4,14+math.floor((sy-1)/4)*48 local DB=as.spad*(1-2*sz)ct[sy]=c.tx(Dz,"0","sec",z.t1,UDim2 .new(sz,DB,0,DA),UDim2 .new(0.25,-12,0,19))
c.tx(Dz,QS,"tiny",z.t2,UDim2 .new(sz,DB,0,DA+20),UDim2 .new(0.25,-8,0,16))end c.sBought,c.sPlaced,c.sSold,c.sColl=ct[1],ct[2],ct[3],ct[4]
ah.rolls,ah.gifts,ah.crates,ah.hands=ct[5],ct[6],ct[7],ct[8]c.sect(cs,"What each part is doing")local QT=c.surf(cs,0)
ah.parts={}for QU,QV in ipairs({"Helping","Campfire","Quests","Auto Roll","Index"})do ah.parts[QU]=c.kvRow(QT,QV)end
c.sect(cs,"Activity")ah.log=c.logRows(cs,6)end function c.logRows(QW,QY)local QZ,lW=c.surf(QW,11),{}local function DC(sA)
local sB=V("Frame",{Size=UDim2 .new(1,0,0,24),BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=sA},QZ)lW[sA]={f=sB,a=c.tx(sB,"","tiny",z.t3,nil,UDim2 .new(0,62,1,0)),b=c.tx(sB,"","small",z.t1,UDim2 .new(0,66,0,0),UDim2 .new(1,-66,1,0))}
return lW[sA]end DC(1)return function(DD,Q0)for lX=1,math.max(#lW,math.min(#DD,QY))do local c6=DD[lX]local fz=lW[lX]or(c6 and DC(lX))
if lX==1 and not c6 then c6={"",Q0 or"Nothing yet."}end if fz then c.prop(fz.f,"Visible",c6~=nil)if c6 then local sC=c6[1]~=""
c.put(fz.a,c6[1])c.put(fz.b,c6[2])c.prop(fz.b,"TextColor3",sC and z.t1 or z.t2)c.prop(fz.b,"Position",UDim2 .new(0,sC and 66 or 0,0,0),sC)
end end end end end function c.stickSet(aK,sD,c7)if aK.cap~=c7 then aK.cap=c7 for XE,Q1 in ipairs(aK.marks)do Q1 .f:Destroy()end
for XF,Q2 in ipairs(aK.nums)do Q2:Destroy()end aK.marks,aK.nums={},{}for DE=10,c7-1,math.max(10,math.ceil(c7/200)*10)do
aK.marks[#aK.marks+1]={x=DE/c7,f=V("Frame",{Position=UDim2 .new(DE/c7,0,0,0),Size=UDim2 .new(0,1,0,10),BackgroundColor3=z.markOff,
BorderSizePixel=0,ZIndex=3},aK.track)}end for d7=0,3 do local DF=c.tx(aK.stick,tostring(math.floor(c7*d7/3+0.5)),"tiny",z.t3,UDim2 .new(d7/3,d7==0 and 0 or(d7==3 and-40 or-20),0,66),UDim2 .new(0,40,0,16))
DF.TextXAlignment=(d7==0 and Enum.TextXAlignment.Left)or(d7==3 and Enum.TextXAlignment.Right)or Enum.TextXAlignment.Center
aK.nums[d7+1]=DF end end if aK.fillN==sD then return end aK.fillN=sD local cu=math.clamp(sD/math.max(1,c7),0,1)
aK.fill.Visible,aK.slice.Visible=cu>=0.04,cu>0 and cu<1 aK.fill.Size=UDim2 .new(cu,cu<1 and-9 or 0,1,0)aK.slice.Position=cu<0.04 and UDim2 .new(0,0,0,0)or UDim2 .new(cu,-7,0,0)
for XG,lY in ipairs(aK.marks)do lY.f.Visible=math.abs(lY.x-cu)>0.017 lY.f.BackgroundColor3=lY.x<cu and z.markOn or z.markOff
end end function c.meter(d8,Q3,ig,lZ,sE,DG)local l0=ig+lZ+sE+DG if#d8 .cell~=l0 then for XH,Q4 in ipairs(d8 .cell)do Q4:Destroy()end
d8 .cell={}local DH=l0>24 and 13 or 20 for sF=1,l0 do local DI=ae(c.box(d8 .cells,0,0,{1/12,-4},DH,z.ctl),l0>24 and 4 or 5)
DI.Position=UDim2 .new(((sF-1)%12)/12,0,0,math.floor((sF-1)/12)*(DH+4))d8 .cell[sF]=DI end end for sG,Q5 in ipairs(d8 .cell)do
c.prop(Q5,"BackgroundColor3",sG<=ig and z.butter or(sG<=ig+lZ and z.cream or(sG<=ig+lZ+sE and z.other or z.ctl)))
end local fA=Q3 .spad for DJ,sH in ipairs({{ig," best"},{lZ," Derby"},{sE," waxing"},{DG," free"}})do local fB=d8 .keys[DJ]
local sI=sH[1]>0 or DJ==4 c.prop(fB.d,"Visible",sI)c.prop(fB.l,"Visible",sI)if sI then local DK=sH[1]..sH[2]local sJ=c.wide(DK,"tiny")+2
c.put(fB.l,DK)c.prop(fB.d,"Position",UDim2 .new(0,fA,0,104),fA)c.prop(fB.l,"Position",UDim2 .new(0,fA+13,0,100),fA)
c.prop(fB.l,"Size",UDim2 .new(0,sJ,0,16),sJ)fA=fA+13+sJ+9 end end end c.pages.run=function(sK)local fC=c.surf(sK)
c.colT=c.switch(fC,"COLLECT: ON","Collect cash","Steps on the collector by itself.",{pre=function(l1)local DL=c.wide("every","small")+2
c.add(l1,c.tx(l1 .b,"every","small",z.t2,nil,UDim2 .new(0,DL,0,20)),DL,20)c.secB=c.add(l1,c.field(l1 .b,tostring(y.Every),"60",92,"s"),92,36)
end})c.commit(c.secB,function(Q6)local ih=tonumber(Q6:match("^%s*(%d+)%s*$"))if not ih or ih<1 then K("interval must be a whole number >= 1")return false,"Use whole seconds, 1 or more"end
if ih~=y.Every then y.Every,j.lastCollect=ih,H()K("collect every "..ih.."s")end return true end,function()return tostring(y.Every)end)
c.sellT=c.switch(fC,"SELL THEM: ON","Sell the rest","Butters you did not tick are sold, never waxed.")c.arT=c.switch(fC,"AUTO ROLL: OFF","Auto Roll","Keeps the game's Auto Roll pass running.")
c.questT=c.switch(fC,"QUESTS: OFF","Event quests","Claims them, and pulls or collects when a quest asks.")c.sect(sK,"Do it once")
fC=c.surf(sK)local function l2(Q7,Q8,Q9,Q_)local l3,sL=c.srow(fC,Q7,Q8,Q_),{}for Ra,Rb in ipairs(Q9)do local Rc,Rd,Re=c.btn(l3 .b,Rb,{small=true})
sL[Ra]=c.add(l3,Rc,Rd,Re)end c.geo(l3)return l3,sL[1],sL[2]end local ii={}c.lit.run=ii ii.pad,c.buyB=l2("Butter on the pad","Nothing right now",{"Buy"},{grow=false})
ii.held,c.plB,c.sellB=l2("What you are holding","Nothing right now",{"Wax","Sell"},{grow=false})ii.crate,c.crateB=l2("Crate on your stand","None right now",{"Open"},{grow=false})
ii.spot,c.padB=l2("Collector spot","Found by itself",{"Use where I stand"},{grow=false})c.byHand(c.buyB,"buying (manual)...",v0,function()
local DM=iQ()if not(DM and DM.Enabled)then return"There is nothing on the pad to buy"end if cD()then return"Not enough cash for this one"end
end,function()return j.bought end,"Bought it","The buy did not go through",true)c.byHand(c.plB,"waxing (manual)...",v6,function()
local sM=al()if not sM then return"There is nothing in your hands"end if not a0(sM)then return c.nice(aa(sM)).." is not ticked, so it is not waxed"end
if f8()<1 then return"Every wax station is busy"end end,function()return j.placed end,"Waxed it","Could not wax it")
c.byHand(c.sellB,"selling...",qq,function()local l4=al()if not l4 then return"There is nothing in your hands"end
if E.isLimited(l4)then return"A Limited butter is never sold"end if a0(l4)then return c.nice(aa(l4)).." is ticked, so it is not sold"end
end,function()return j.sold end,"Sold it","Could not sell it")c.byHand(c.crateB,"opening crate...",eM,function()
if not(A.on or A.waiting)then return"There is no crate on your stand"end end,function()return j.crates end,"Opened it",nil,true)
ad(c.padB,function()j.plot=dn()or j.plot local DN,sN=aG(),j.plot and j.plot:FindFirstChild("RolledSquishyPlaceHolder")
if not(DN and sN and sN:IsA("BasePart"))then K("SET PAD: need character and plot")c.toast("Your character or plot has not loaded yet","warn")return end
if o.hold then c.toast("You are hidden under the ground: switch the ghost off first","warn")return end j.manualPad=sN.CFrame:ToObjectSpace(DN.HumanoidRootPart.CFrame)
M1(j.manualPad)K("collect pad saved at your position")c.toast("Saved: cash is collected here from now on")end)
end function c.byHand(Rf,Rg,sO,Rh,DO,Ri,DP,Rj)ad(Rf,function()j.plot=dn()or j.plot if j.busy then c.toast("Busy right now: "..c.say(j.busyText):gsub("^%u",string.lower)..". Try again in a moment","warn")return end
local DQ,sP=pcall(Rh)local Rk=DO()if sO==qq then j.sellFails=0 end if sO==eM then A.lastFail,A.summonFails,A.ignoreUntil,j.crateFails=0,0,0,0 end
if DQ and sP then c.toast(sP,"warn")end task.spawn(function()aX(Rg,sO,Rj)if j.alive and not(DQ and sP)then local sQ=DO()>Rk
if sQ or DP then c.toast(sQ and Ri or DP,sQ and"good"or"warn")end end end)end)end local T={at=0,open={},rows={},heads={},view="all",rar=nil,q=""}
c.LST=T function c.tickBox(Rl,Rm,Rn)return ae(c.box(Rl,Rm,Rn,20,20,z.ctl2),6)end function c.tickShow(a4,fD)if a4 .on==fD then return end
a4 .on=fD a4 .box.BackgroundColor3=fD and z.t1 or z.ctl2 if fD and not a4 .mark then a4 .mark=c.icon(a4 .box,"check",14,z.win,UDim2 .new(0,3,0,3),true)
if a4 .mark and not c.iconR then a4 .mark.Visible,a4 .mark.Text,a4 .mark.Font=true,"x",au.b end end if a4 .mark then a4 .mark.Visible=fD end
local Ro=a4 .l or a4 .b Ro.TextColor3=fD and z.t1 or z.t2 end function c.searchBar(Rp,Rq,sR,Rr)local sS=c.plain(Rp,36)
local bV,l5=0,{}if Rr then bV=-32 l5 .more=c.iconBtn(sS,"arrow-rotate-right",bV,2)bV=bV-4 end for sT=#sR,1,-1 do
local DR=c.wide(sR[sT],"smallm")+24 bV=bV-DR l5[sT]=c.chip(sS,sR[sT],bV,DR)bV=bV-8 end local l6=c.field(sS,"",Rq,10)
l6 .Size=UDim2 .new(1,bV,0,36)l6:FindFirstChildOfClass("UIPadding").PaddingLeft=UDim.new(0,c.iconR and 36 or 12)
c.icon(l6,"magnifying-glass",16,z.t3,UDim2 .new(0,-24,0.5,-8))l5 .box=l6 return l5 end c.pages.but=function(ij)
local DS=c.surf(ij)c.ixT=c.switch(DS,"AUTO INDEX: OFF","Fill the Index","Waxes every butter your Index is missing.")
c.bestT=c.segs(DS,"BEST BUTTER: OFF","Best butters","The top ones, or any that beat your stack.",{{"Off","OFF"},{"Top 1","TOP 1"},{"Top 2","TOP 2"},{"Top 3","TOP 3"},{"Upgrades","UPGRADES"}},function(Rs)c.setBest(Rs-1)end,{wide=true})
if c.tm()then c.note(ij,"The team picks butters too, so ticks can change by themselves.","lock-closed")end local bD=c.searchBar(ij,"Search butters",{"All","Ticked 00","Any rarity   "},true)
bD[3].TextXAlignment=Enum.TextXAlignment.Left c.pad(bD[3],12,0,0,0)c.icon(bD[3],"chevron-small-down",14,z.t3,UDim2 .new(1,-22,0,9))
T.bar,T.view,T.rar,T.q=bD,"all",nil,""c.on(bD.box:GetPropertyChangedSignal("Text"),function()local DT=b3(bD.box.Text)
if DT~=T.q then T.q=DT c.butRender()end end)ad(bD[1],function()T.view,T.rar="all",nil c.butRender()end)ad(bD[2],function()T.view=T.view=="ticked"and"all"or"ticked"c.butRender()end)
ad(bD[3],function()local l7,DU={"Any rarity"},1 for DV=#ab.rarOrder,1,-1 do l7[#l7+1]=c.rarName(ab.rarOrder[DV])
if ab.rarOrder[DV]==T.rar then DU=#l7 end end c.menu(bD[3],l7,DU,function(DW)T.rar=DW>1 and ab.rarOrder[#ab.rarOrder-DW+2]or nil c.butRender()end,170)
end)ad(bD.more,function()ab.at=0 gg()c.butRender()c.toast("Read the butters again: "..ab.n.." found")end)c.butList=V("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,BorderSizePixel=0,
LayoutOrder=c.nextIn(ij)},ij)c.list(c.butList,6)if gg()then T.open={}for Rt,Ru in pairs(ab.members)do for XI,Rv in ipairs(Ru)do if y.Targets[Rv]then T.open[Rt]=true break end end end
if not next(T.open)then T.open[ab.rarOrder[#ab.rarOrder]or""]=true end end c.butRender()end c.gone.but=function()T.rows,T.heads,T.bar,T.at,T.q,T.view,T.rar={},{},nil,0,"","all",nil end
function c.rarName(DX)return DX=="?"and"New"or DX end function c.setTick(sU,DY)y.Targets[sU]=DY or nil if T.rows[sU]then c.tickShow(T.rows[sU],DY==true)end
end function c.butRender()if not c.built.but or not rawget(c,"butList")then return end local DZ=c.scope c.scope="but"
for XJ,D0 in ipairs(c.butList:GetChildren())do if D0:IsA("GuiObject")then D0:Destroy()end end c.ord[c.butList]=nil
T.rows,T.heads={},{}if not gg()then c.empty(c.butList,"The butters have not loaded yet. They appear here in a moment.")
T.at=0 c.scope=DZ return end T.at=ab.at local sV=0 if T.view=="ticked"then local D1=c.plain(c.butList,32)c.tx(D1,"Everything that is ticked","small",z.t2,nil,UDim2 .new(1,-120,1,0))
local sW=c.btn(D1,"Untick all",{small=true,kind="text",w=96})sW.Position=UDim2 .new(1,-96,0,0)c.on(sW.MouseButton1Click,function()c.twice(sW,"Tap again",function()
for Rw in pairs(y.Targets)do y.Targets[Rw]=nil end c.butRender()c.saveSoon()end)end)end for Rx=#ab.rarOrder,1,-1 do
local sX=ab.rarOrder[Rx]local l8={}for XK,sY in ipairs(ab.members[sX]or{})do if(T.q==""or b3(ax(sY)):find(T.q,1,true))and(T.view~="ticked"or y.Targets[sY])then l8[#l8+1]=sY end
end if#l8>0 and(not T.rar or T.rar==sX)then sV=sV+1 c.butGroup(sX,l8)end end if sV==0 then c.empty(c.butList,T.view=="ticked"and"Nothing is ticked. Tap All and pick what to buy and wax."or"No butter by that name.")end
c.scope=DZ c.paint.but()end function c.butGroup(c8,ik)local sZ=T.open[c8]or T.q~=""or T.view=="ticked"or T.rar==c8
local d9=V("TextButton",{Text="",BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,Size=UDim2 .new(1,0,0,34),
LayoutOrder=c.nextIn(c.butList)},c.butList)ae(c.box(d9,0,12,10,10,hT[c8]or z.none),3)local s0=c.wide(c.rarName(c8),"bodyb")+4
c.tx(d9,c.rarName(c8),"bodyb",z.t1,UDim2 .new(0,19,0,7),UDim2 .new(0,s0,0,20))local il={list=ik,n=c.tx(d9,"","tiny",z.t2,UDim2 .new(0,19+s0+6,0,9),UDim2 .new(1,-(19+s0+6+112),0,17)),btn=d9,rar=c8}
il.all=c.btn(d9,"Tick all",{small=true,kind="text",w=84})il.all.Position=UDim2 .new(1,-84-22,0,1)il.arrow=c.icon(d9,sZ and"chevron-small-down"or"chevron-small-right",16,z.t3,UDim2 .new(1,-20,0,9))
T.heads[c8]=il c.on(d9 .MouseButton1Click,function()T.open[c8]=not sZ c.butRender()end)c.on(il.all.MouseButton1Click,function()
local D2=false for XL,Ry in ipairs(ik)do if not y.Targets[Ry]then D2=true break end end for XM,Rz in ipairs(ik)do c.setTick(Rz,D2)end
c.paint.but()c.saveSoon()end)if not sZ then return end local RA=c.plain(c.butList,math.ceil(#ik/2)*36+12,z.surf)
for D3,im in ipairs(ik)do local D4=(D3-1)%2 local l9=V("TextButton",{Text=c.nice(im),Font=au.m,TextSize=c.KIND.body[2],TextColor3=z.t2,BackgroundTransparency=1,BorderSizePixel=0,
AutoButtonColor=false,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,Position=UDim2 .new(D4/2,D4==0 and c.L.spad or 6,0,6+math.floor((D3-1)/2)*36),Size=UDim2 .new(0.5,-(c.L.spad+6),0,36)},RA)
c.pad(l9,31,0,0,0)local D5={b=l9,on=false,box=c.tickBox(l9,-31,8)}T.rows[im]=D5 c.tickShow(D5,y.Targets[im]==true)
c.on(l9 .MouseButton1Click,function()c.setTick(im,not y.Targets[im])c.paint.but()c.saveSoon()end)end end local function RB()if gg()then c.butRender()end end
function c.crateRows()local D6,io,s1={},{},{}for RD,RE in ipairs(ab.rarOrder)do s1[RE]=RD end for XN,bn in ipairs(W.list())do
local D7=b3(bn.title or bn.name)local bE=D6[D7]if not bE then bE={ks={},title=bn.title or bn.name,rar=bn.rar}D6[D7]=bE io[#io+1]=bE end
bE.ks[#bE.ks+1]=bn.k if tonumber(bn.price)and bn.price>0 and not bn.guess then bE.price=math.max(bE.price or 0,bn.price)end
if W.seen[bn.k]then bE.rar=bn.rar or bE.rar end bE.i=#io end table.sort(io,function(l_,ma)local D8,D9=s1[l_.rar or""]or 1000,s1[ma.rar or""]or 1000
if D8~=D9 then return D8>D9 end if(l_.price or 0)~=(ma.price or 0)then return(l_.price or 0)>(ma.price or 0)end
return l_.i>ma.i end)return io end function c.crateOn(RF)for XO,RG in ipairs(RF.ks)do if y.CrateTicks[RG]then return true end end return false end
c.pages.crt=function(s2)local D_=c.surf(s2)c.crateT=c.switch(D_,"OPEN CRATES: ON","Open the crates you tick","The others stay on your stand.")
c.bcT=c.switch(D_,"BEST CRATE: OFF","Best crate too","The game's most expensive one, also when a new one comes out.")
local s3=c.plain(s2,32)c.crtInfo=c.tx(s3,"","small",z.t2,UDim2 .new(0,0,0,0),UDim2 .new(1,-150,1,0))local s4=c.btn(s3,"Untick all",{small=true,kind="text",w=96})
s4 .Position=UDim2 .new(1,-132,0,0)c.on(s4 .MouseButton1Click,function()c.twice(s4,"Tap again",function()y.CrateTicks={}W.paint()c.saveSoon()end)end)
ad(c.iconBtn(s3,"arrow-rotate-right",-32,0),function()W.build()c.toast("Read the crates again")end)c.crtList=c.plain(s2,10,z.surf)
W.build()end c.gone.crt=function()W.boxes,W.rows,W.built={},{},0 end function W.paint()local s5,s6=0,0 for XP,Ea in ipairs(W.rows or{})do
local Eb=c.crateOn(Ea.e)s5,s6=s5+1,s6+(Eb and 1 or 0)c.tickShow(Ea,Eb)end if rawget(c,"crtInfo")then c.put(c.crtInfo,("%d crates, %d ticked"):format(s5,s6))end
c.sync("crateT")end function W.build()if not rawget(c,"crtList")then return end local RH=c.scope c.scope="crt"
for XQ,Ec in ipairs(c.crtList:GetChildren())do if Ec:IsA("GuiObject")then Ec:Destroy()end end W.boxes,W.rows={},{}
local Ed=c.crateRows()c.crtList.Size=UDim2 .new(1,0,0,#Ed*40+12)for Ee,cv in ipairs(Ed)do local d_=V("TextButton",{Text="",BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,
Position=UDim2 .new(0,c.L.spad,0,6+(Ee-1)*40),Size=UDim2 .new(1,-2*c.L.spad,0,40)},c.crtList)local RI={b=d_,e=cv,on=false,box=c.tickBox(d_,0,10),l=c.tx(d_,cv.title,"body",z.t2,UDim2 .new(0,50,0,0),UDim2 .new(1,-190,1,0))}
ae(c.box(d_,31,15,10,10,hT[cv.rar or""]or z.none),3)c.tx(d_,cv.price and("$"..c.money(cv.price))or"price unknown","small",z.t2,UDim2 .new(1,-140,0,0),UDim2 .new(0,140,1,0),true)
W.rows[Ee]=RI for XR,RJ in ipairs(cv.ks)do W.boxes[RJ]=d_ end c.on(d_.MouseButton1Click,function()local RK=not c.crateOn(cv)
for RL,RM in ipairs(cv.ks)do y.CrateTicks[RM]=(RK and RL==#cv.ks)or nil end W.paint()c.saveSoon()end)end W.built=W.at
c.scope=RH W.paint()end c.ROLES={farm="Everyday",full="All busy",glaze="Glazing",wax="Placing wax"}c.pages.pet=function(ea)
local ip,bF=c.surf(ea),{}c.lit.pet=bF c.pbT=c.switch(ip,"AUTO ADOPT: OFF","Adopt pets","Buys pets marked Adopt when they show up.")
c.pwT=c.switch(ip,"AUTO WISH: OFF","Make wishes","Keeps a wish going for pets marked Wish.")c.pfT=c.switch(ip,"AUTO FUSE: OFF","Fuse into Bigs and Huges","Only when no team gets weaker.")
bF.togo=c.sect(ea,"Your best teams"," ")ip=c.surf(ea,0)bF.team={}for XS,Ef in ipairs({"farm","full","glaze","wax"})do bF.team[Ef]=c.kvRow(ip,c.ROLES[Ef])end
bF.fuse=c.note(ea,"")local mb=c.searchBar(ea,"Search pets",{"All","In a team","Turned on"})bF.bar,bF.q,bF.view=mb,"",1
c.on(mb.box:GetPropertyChangedSignal("Text"),function()local Eg=b3(mb.box.Text)if Eg~=bF.q then bF.q=Eg D.build()end
end)for Eh=1,3 do ad(mb[Eh],function()bF.view=Eh D.build()end)end c.petList=V("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,BorderSizePixel=0,
LayoutOrder=c.nextIn(ea)},ea)c.list(c.petList,6)D.build()end c.gone.pet=function()D.rows,D.built,c.lit.pet={},false,nil end
D.RC=hT function D.state(RN)local mc=y.Pets[RN]or{}return mc.b and(mc.g and"BIG"or"ANY")or"",mc.w==true,tonumber(mc.f)==-1
end function D.paintRow(Ei)local fE=D.rows and D.rows[Ei]if not fE then return end local md,Ej,Ek=D.state(Ei)
fE.st={b=md,w=Ej,f=Ek and"KEEP"or"AUTO"}c.put(fE.b,md==""and"Adopt"or(md=="BIG"and"Big only"or"Any size"))for El,Em in pairs({[fE.b]=md~="",[fE.w]=Ej,[fE.f]=Ek})do
c.prop(El,"BackgroundTransparency",Em and 0 or 1)c.prop(El,"TextColor3",Em and z.t1 or z.t2)end end function D.flag(s7,iq)
local aP=y.Pets[s7]or{}if iq=="f"then aP.f=tonumber(aP.f)~=-1 and-1 or nil elseif iq=="b"then if not aP.b then aP.b,aP.g=true,nil elseif not aP.g then aP.g=true else aP.b,aP.g=nil,nil end
elseif aP[iq]then aP[iq]=nil else aP[iq]=true end y.Pets[s7]=(aP.b or aP.g or aP.w or aP.f)and aP or nil D.paintRow(s7)
D.liveAt=0 c.saveSoon()end function D.paintAll()for RO in pairs(D.rows or{})do D.paintRow(RO)end for XT,RP in ipairs({"pbT","pwT","pfT"})do c.sync(RP)end
end function F.planText(RQ)local RR=F.dreamT if not RR then return"working the plan out..."end local RS,RT=F.needFor(""),F.needFor("Big")
local eb={("%d copies make a Big, %d Bigs a Huge | %d pets worn"):format(RS,RT,F.slots())}for XU,En in ipairs(F.dreamTeams or{})do eb[#eb+1]=En.team:upper()..": "..table.concat(En.names,", ")end
local Eo,Ep,Eq=F.toGo(RQ)eb[#eb+1]=(Eo+Ep+Eq==0)and"every planned pet is there"or("to go: %d Huge, %d Big | %d more copies to find"):format(Eo,Ep,Eq)
if F.fuseMsg~=""then eb[#eb+1]=F.fuseMsg end return table.concat(eb,"\n")end function F.toGo(RU)local s8,s9,s_=0,0,0
for Er,Es in pairs(F.dreamT or{})do local Et,RV=F.have(Er,RU)local XV,RW=F.goal(Er)s8=s8+math.max(0,Es.Huge-Et.Huge)
s9=s9+math.max(0,Es.Big-Et.Big)s_=s_+math.max(0,RW-RV)end return s8,s9,s_ end function c.petStatus(Eu,Ev)if not Ev then return""end
local mf,mg=F.goal(Eu)if not mf then return""end local RX,ta=F.have(Eu,Ev)local ir=(mf.Huge>0 and"Huge")or(mf.Big>0 and"Big")or""
local tb,ec=RX[ir]or 0,mf[ir]or 0 if ir==""then return("%d of %d"):format(math.min(tb,ec),ec),ta>=mg end if ta>=mg and tb>=ec then return("%s %d of %d"):format(ir,ec,ec),true end
return("%s %d of %d, %d of %d copies"):format(ir,math.min(tb,ec),ec,math.min(ta,mg),mg),false end function D.live()
if not D.built then D.build()return end if H()-(D.liveAt or 0)<1 then return end D.liveAt=H()local Ew,bW,fF=D.wishes(),D.data(),c.lit.pet
local td=bW~=D.liveD or H()-(D.liveFull or 0)>5 D.liveD=bW if td then D.liveFull=H()end for mh,bo in pairs(D.rows)do
if td then bo.stat=F.status(mh,bW)bo.word,bo.full=c.petStatus(mh,bW)end local is=Ew[mh]and math.ceil(Ew[mh]/60)
bo.desc.Text=(is and("wishing %dm | "):format(is)or"")..(bo.stat and(bo.stat.." | ")or"")..bo.boostText local it=bo.word or""
if is then it=(it~=""and it..", "or"")..("wish ends in %d min"):format(is)end c.put(bo.name,it==""and bo.nice or(bo.nice.."  "..c.part(it,"tiny",(bo.full and not is)and z.good or z.t2)))
end if not fF then return end local mi,mj=D.buyMsg or"",D.wishMsg or""local Ex,Ey=bW and#(bW.pets or{})or 0,bW and tonumber(bW.maxOwned)or 60
local ml=tonumber(O:GetAttribute("PetWishCredits"))or 0 c.pInfo.Text=("pets %d/%d | cash $%s%s\nadopt: %s\nwish: %s"):format(Ex,Ey,aR(D.money()),ml>0 and(" | free wishes "..ml)or"",
mi~=""and mi or"-",mj~=""and mj or"-")c.sub(c.sw[c.pbT],(mi~=""and c.stop(c.say(mi))or"Watching the pen.")..(" %d of %d pets."):format(Ex,Ey))
c.sub(c.sw[c.pwT],(mj~=""and c.stop(c.say(mj))or"Looking for what to wish for.")..(ml>0 and(" %d free wishes."):format(ml)or""))
if not td then return end c.planInfo.Text=F.planText(bW)for XW,RY in pairs(fF.team)do c.put(RY,F.dreamT and"None"or"Working it out.")end
for XX,te in ipairs(F.dreamT and F.dreamTeams or{})do local Ez=fF.team[te.team]or fF.team[tostring(te.team):lower()]
if Ez then c.put(Ez,(table.concat(te.names,", "):gsub("(%d)x ","%1 ")))end end if F.dreamT then local EA,EB,EC=F.toGo(bW)
local c9={}if EA>0 then c9[#c9+1]=EA.." Huge"end if EB>0 then c9[#c9+1]=EB.." Big"end if EC>0 then c9[#c9+1]=EC.." copies"end
c.put(fF.togo,#c9==0 and"You have every pet they need"or(table.concat(c9,", ").." to go"))end c.put(fF.fuse,("%d copies fuse into a Big, %d Bigs into a Huge.%s"):format(F.needFor(""),F.needFor("Big"),F.fuseMsg~=""and(" "..c.tidy(F.fuseMsg)..".")or""))
end function c.stop(RZ)return(RZ:gsub("[%.%s]*$","."))end function D.build()if not rawget(c,"petList")then D.built=false return end
local ed,cw,ED=D.info(),c.lit.pet or{},c.scope c.scope="pet"for XY,EE in ipairs(c.petList:GetChildren())do if EE:IsA("GuiObject")then EE:Destroy()end end
c.ord[c.petList]=nil D.rows,D.liveAt,D.liveFull={},0,0 if cw.bar then for EF=1,3 do c.lit2(cw.bar[EF],cw.view==EF)end end
if not ed then c.empty(c.petList,"The pets have not loaded yet. They appear here in a moment.")D.built,c.scope=false,ED
return end local ee,EG={},D.order()for R0=#EG,1,-1 do local iu=EG[R0]local R1,R2,R3=D.state(iu)local R4=(cw.q or"")==""or b3(D.nice(iu)):find(cw.q,1,true)
if R4 and(cw.view~=2 or F.goal(iu))and(cw.view~=3 or R1~=""or R2 or R3)then local tf=ed.Pets[iu].rarity or"?"
ee[tf]=ee[tf]or{}table.insert(ee[tf],iu)end end local fG={}for EH in pairs(ee)do if not table.find(ed.Rarities or{},EH)then fG[#fG+1]=EH end end
for EI=#(ed.Rarities or{}),1,-1 do if ee[ed.Rarities[EI]]then fG[#fG+1]=ed.Rarities[EI]end end for XZ,mm in ipairs(fG)do
local EJ=c.plain(c.petList,32)ae(c.box(EJ,0,13,10,10,hT[mm]or z.none),3)c.tx(EJ,c.rarName(mm),"bodyb",z.t1,UDim2 .new(0,19,0,8),UDim2 .new(1,-19,0,20))
local R5=c.plain(c.petList,#ee[mm]*56,z.surf)for EK,iv in ipairs(ee[mm])do local iw=c.box(R5,c.L.spad,(EK-1)*56,{1,-2*c.L.spad},56)
c.hair(iw,EK)local R6,R7=pcall(function()return ed.describe(iv)end)local ef,mn=0,{}for X0,ix in ipairs({{"f","Keep",52},{"w","Wish",52},{"b","Adopt",78}})do
ef=ef-ix[3]local tg=V("TextButton",{Text=ix[2],Font=au.m,TextSize=c.KIND.tinym[2],TextColor3=z.t2,BackgroundColor3=z.ctl2,BackgroundTransparency=1,
BorderSizePixel=0,AutoButtonColor=true,Position=UDim2 .new(1,ef,0,13),Size=UDim2 .new(0,ix[3],0,30)},iw)ae(tg,8)
c.on(tg.MouseButton1Click,function()D.flag(iv,ix[1])end)mn[ix[1]]=tg ef=ef-4 end local th=R6 and tostring(R7)or""
D.rows[iv]={b=mn.b,w=mn.w,f=mn.f,nice=D.nice(iv),boostText=th,row=iw,desc={Text=th},name=c.rich(c.tx(iw,D.nice(iv),"body",z.t1,UDim2 .new(0,0,0,10),UDim2 .new(1,ef-4,0,19)))}
c.tx(iw,c.tidy(th),"tiny",z.t2,UDim2 .new(0,0,0,30),UDim2 .new(1,ef-4,0,16))end end if#fG==0 then c.empty(c.petList,cw.view==3 and"No pet has Adopt, Wish or Keep on."or(cw.view==2 and"No team is worked out yet."or"No pet by that name."))end
D.built=true c.scope=ED D.paintAll()end function J.names()local ti={"(none)"}for X1,R8 in ipairs((J.teams()))do ti[#ti+1]=R8 .name end
return ti end function J.cycle(tj,R9)local tk=J.names()local R_=table.find(tk,y[tj]~=""and y[tj]or"(none)")or 1
J.choose(tj,tk[((R_-1+R9)%#tk)+1])end function J.choose(Sa,EL)y[Sa]=EL=="(none)"and""or EL J.paint()c.saveSoon()
end c.pages.team=function(Sb)c.teamList=Sb J.build()end c.gone.team=function()J.built,J.pick,c.lit.team=false,{},nil end
function J.build()local fH=rawget(c,"teamList")if not fH then return end local mo,fI=c.surf(fH),{wax={}}c.lit.team=fI
J.pick={}c.tmT=c.switch(mo,"AUTO TEAMS: OFF","Switch teams by itself","The right saved team for each moment.")
c.tmBuild=c.switch(mo,"AUTO BUILD TEAMS: OFF","Rebuild teams","Again after new pets or fuses.",{pre=function(EM)
local Sc,Sd,Se=c.btn(EM.b,"Rebuild now",{small=true})c.tmBuildNow=c.add(EM,Sc,Sd,Se)end})ad(c.tmBuildNow,function()
if J.editing then c.toast("Already working on the teams","warn")return end F.buildMsg="building..."J.paint()task.spawn(function()local Sf,Sg=pcall(F.rebuild,"you asked")if not Sf then K("BUILD ERR "..tostring(Sg))end end)
end)c.sect(fH,"Which team when")mo=c.surf(fH)local function mp(iy,Sh,Si,tl)local mq=c.srow(mo,Sh,Si,{wide=tl~=nil})
if tl then tl(mq)end local eg=V("TextButton",{Text="",Font=au.m,TextSize=c.KIND.body[2],TextColor3=z.t1,BackgroundColor3=z.well,BorderSizePixel=0,AutoButtonColor=true,
TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,Size=UDim2 .new(0,148,0,36)},mq.b)
ae(eg,9)c.pad(eg,12,0,34,0)local EN=V("TextButton",{Text=c.iconR and""or"v",Font=au.b,TextSize=15,TextColor3=z.t3,BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,
Position=UDim2 .new(1,0,0,0),Size=UDim2 .new(0,34,1,0)},eg)c.icon(EN,"chevron-small-down",16,z.t3,UDim2 .new(0,8,0.5,-8))
c.add(mq,eg,148,36)c.geo(mq)ad(eg,function()J.cycle(iy,1)end)ad(EN,function()local tn=J.names()local EO={}for Sj,EP in ipairs(tn)do EO[Sj]=EP=="(none)"and"None"or EP end
c.menu(eg,EO,table.find(tn,y[iy]~=""and y[iy]or"(none)"),function(Sk)J.choose(iy,tn[Sk])end)end)J.pick[iy]=eg
end mp("TeamNormal","Everyday","Money and luck, most of the time.")mp("TeamFull","All stations busy","Money and wax speed.")
mp("TeamGlaze","Glazing","Worn just before a wax finishes.",function(EQ)c.tmLead=c.add(EQ,c.field(EQ.b,tostring(y.GlazeLead),"45",118,"s before"),118,36)
end)c.commit(c.tmLead,function(Sl)local mr=tonumber(Sl)if not(mr and mr>=5 and mr<=600)then return false,"Use 5 to 600 seconds"end
y.GlazeLead=math.floor(mr)return true end,function()return tostring(y.GlazeLead)end)mp("TeamWax","Placing wax","Gives new waxes a head start.")
fI.count=c.sect(fH,"Your waxes"," ")fI.surf=c.surf(fH,0)fI.none=c.kvRow(fI.surf,"",0)c.put(fI.none,"Waxes appear here with the time they have left.")
J.built=true J.paint()end function J.paint()if not J.built then return end for X2,Sm in ipairs({"tmT","tmBuild"})do c.sync(Sm)end
local eh,to=c.lit.team,{}for X3,Sn in ipairs((J.teams()))do to[Sn.name]=true end for So,ER in pairs(J.pick)do
local ei=y[So]c.put(ER,ei==""and"None"or(to[ei]and ei or(ei..", missing")))c.prop(ER,"TextColor3",(ei~=""and not to[ei])and z.bad or(ei==""and z.t2 or z.t1))
end if rawget(c,"tmLead")then c.put2(c.tmLead,tostring(y.GlazeLead))end c.tmInfo.Text=(J.msg or"")..("\nswitches %d | finished %d | glazed %d | fused %d"):format(J.switches,J.finished,J.glazed,F.fused)
..(F.buildMsg~=""and("\n"..F.buildMsg)or"")local tp,ms,fJ=D.srv(),{},J.list or{}for X4,mt in ipairs(fJ)do ms[#ms+1]=("st %-2s %-22s %9s  helps %d"):format(mt.st.Name,ax(aa(mt.name)):sub(1,22),J.clock(mt.ends-tp),mt.helps)
end c.tmList.Text=#ms>0 and table.concat(ms,"\n")or"no waxes running"if not eh then return end local ES=tostring(J.msg or""):match("^on: (.-) | ")or tostring(J.msg or""):match("^on: ([^>|]+)")
local Sp=fJ[1]and("Next wax done in %s."):format(c.dur(fJ[1].ends-tp))or"No wax is running."c.sub(c.sw[c.tmT],(y.Teams and ES)and("Wearing %s. %s"):format((ES:gsub(" %->.*","")),Sp)or(y.Teams and c.stop(c.say(J.msg))or"Off: you keep the pets you wear."))
c.sub(c.sw[c.tmBuild],F.buildMsg~=""and c.stop(c.say(F.buildMsg))or"Again after new pets or fuses.")c.put(eh.count,("%d team switches, %d finished, %d glazed, %d fused"):format(J.switches,J.finished,J.glazed,F.fused))
c.prop(eh.none.Parent,"Visible",#fJ==0)for iz=1,math.max(#fJ,#eh.wax)do local c_,cx=fJ[iz],eh.wax[iz]if c_ and not cx then
local fK=V("Frame",{Size=UDim2 .new(1,0,0,34),BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=10+iz},eh.surf)
c.hair(fK,iz)cx={f=fK,a=c.tx(fK,"","smallm",z.t1,UDim2 .new(0,0,0,0),UDim2 .new(0,90,1,0)),b=c.tx(fK,"","small",z.t1,UDim2 .new(0,96,0,0),UDim2 .new(1,-96-184,1,0)),
h=c.tx(fK,"","small",z.t2,UDim2 .new(1,-180,0,0),UDim2 .new(0,80,1,0),true),t=c.tx(fK,"","small",z.t2,UDim2 .new(1,-96,0,0),UDim2 .new(0,96,1,0),true)}
eh.wax[iz]=cx end if cx then c.prop(cx.f,"Visible",c_~=nil)end if c_ then c.put(cx.a,"Station "..c_.st.Name)c.put(cx.b,c.nice(aa(c_.name)))
c.put(cx.h,c_.helps..(c_.helps==1 and" help"or" helps"))c.put(cx.t,c.dur(c_.ends-tp))end end end c.pages.srv=function(da)
local tq=c.surf(da)c.helpT=c.switch(tq,"HELP WAXES: OFF","Help with waxes","Finishes other players' waxes: this earns Derby points.")
c.helpGT=c.switch(tq,"GUILD CALLS: OFF","Answer guild calls","When a guildmate asks for help.")c.gxpT=c.switch(tq,"GUILD XP BUYS: OFF","Buy Guild XP gifts","Spends your Guild Points in the guild shop.")
c.srvHelp=c.note(da,"")c.sect(da,"Campfire")c.campT=c.switch(c.surf(da),"CAMPFIRE: OFF","Sit at the campfire","50% more cash for each player sitting there.")
c.srvCamp=c.note(da,"")c.sect(da,"Ghost")c.ghostT=c.segs(c.surf(da),"GHOST: OFF","Hide your character","Fully means under the ground all the time.",
{{"Off","OFF"},{"While helping","HELPS ONLY"},{"Fully","FULL"}},function(Sq)o.setGhost(Sq-1)end,{wide=true})c.srvGhost=c.note(da,"")
end c.pages.adm=function(db)local ej=c.L local bX={}c.lit.adm=bX local mu=c.plain(db,94,z.surf)bX.dot=c.dotAt(mu,ej.spad,17,8,z.good)
bX.dot.Visible=false bX.head=c.tx(mu,"Next admin show","small",z.t2,UDim2 .new(0,ej.spad,0,12),UDim2 .new(1,-2*ej.spad,0,18))
c.admBig=c.tx(mu,"-","num",z.t1,UDim2 .new(0,ej.spad,0,32),UDim2 .new(1,-2*ej.spad,0,28))c.admSub=c.tx(mu,"","small",z.t2,UDim2 .new(0,ej.spad,0,63),UDim2 .new(1,-2*ej.spad,0,18))
c.sect(db,"During a show")local ET=c.surf(db)c.shT=c.switch(ET,"GRAB SHOWER: ON","Catch the butter shower","Wanted butters first, then the rarest.")
c.snapT=c.switch(ET,"SNAP GLAZE: ON","Glaze team for the snap","For the moment every wax finishes at once.")c.admStat=c.note(db,"")
c.sect(db,"Boosts right now")bX.boost=c.surf(db,0)bX.none=c.kvRow(bX.boost,"",0)c.put(bX.none,"No admin boost is running.")
bX.rows={}c.sect(db,"Show feed")bX.feed=c.logRows(db,8)end function E.admPaint()local bc,cy=c.lit.adm,D.srv()
if not(bc and c.built.adm)then return end local dc pcall(function()E.aac=E.aac or require(aq:FindFirstChild("AdminAbuseClient"))
dc=E.aac:GetState()end)local iA,dd,iB="Nothing planned","The game has not announced one.",false if type(dc)=="table"then
local iC,bp,de=tostring(dc.Phase or""),tonumber(dc.StartsAt),tonumber(dc.EndsAt)if bp and bp<1e9 then bp=nil end
if de and de<1e9 then de=nil end if iC=="Countdown"and bp then iA,dd="Starts in "..J.clock(bp-cy),os.date("%A %H:%M",math.floor(bp))..", your time"
elseif iC=="Live"and de then iA,dd,iB=J.clock(de-cy).." left","The farm is grabbing, waxing and glazing through it",true
elseif iC~=""and iC~="Idle"and de and de>cy then iA,dd=c.tidy(iC)..", "..J.clock(de-cy).." left","After the show"
elseif bp and bp>cy then iA,dd=os.date("%A %H:%M",math.floor(bp)),"In "..c.dur(bp-cy)..", your time"elseif bp then
dd="The last one was "..os.date("%a %d %b, %H:%M",math.floor(bp))..", your time"end if type(dc.Kind)=="string"and dc.Kind~=""then dd=c.stop(dd).." "..c.tidy(dc.Kind)end
end c.put(c.admBig,iA)c.put(c.admSub,dd)c.put(bc.head,iB and"The show is on"or"Next admin show")c.prop(bc.dot,"Visible",iB)
c.prop(bc.head,"Position",UDim2 .new(0,c.L.spad+(iB and 17 or 0),0,12),iB)local bG,tr={},aq:FindFirstChild("AdminShow")
if tr then local Sr,Ss=pcall(function()return tr:GetAttributes()end)for EU,fL in pairs(Sr and Ss or{})do local mv=type(EU)=="string"and EU:match("^(.-)Mult$")
local ts=mv and tonumber(tr:GetAttribute(mv.."Until"))if mv and type(fL)=="number"and fL~=1 and fL~=0 and ts and ts>cy then
bG[#bG+1]={(mv:gsub("(%l)(%u)","%1 %2")),("%s times, %s left"):format((fL%1==0)and tostring(fL)or("%.2f"):format(fL),J.clock(ts-cy))}
end end end table.sort(bG,function(St,Su)return St[1]<Su[1]end)local mw={}for X5,EW in ipairs(bG)do mw[#mw+1]=EW[1].."  "..EW[2]end
c.admBoost.Text=#mw>0 and table.concat(mw,"\n")or"no admin boost running right now"c.prop(bc.none.Parent,"Visible",#bG==0)
for df=1,math.max(#bG,#bc.rows)do if bG[df]and not bc.rows[df]then local Sv=c.scope c.scope="adm"bc.rows[df]={c.kvRow(bc.boost,"",160)}
c.scope=Sv end local tt=bc.rows[df]c.prop(tt[1].Parent,"Visible",bG[df]~=nil)if bG[df]then c.put(tt[2],bG[df][1])c.put(tt[1],bG[df][2])end
end local mx=0 for X6 in pairs(ac.drops)do mx=mx+1 end local tu=E.snapAt and(E.snapAt-cy)c.put(c.admStat,("%d caught, %d missed%s. %s"):format(ac.got,ac.miss,mx>0 and(", "..mx.." falling")or"",
tu and tu>0 and("The snap comes in "..c.dur(tu)..".")or"No snap coming."))c.admFeed.Text=#E.feed>0 and table.concat(E.feed,"\n",math.max(1,#E.feed-6))or"nothing yet"
if c.lit.feedN~=#E.feed or not bc.fed then bc.fed,c.lit.feedN=true,#E.feed local tv={}for EX=#E.feed,math.max(1,#E.feed-7),-1 do
local Sw,Sx=tostring(E.feed[EX]):match("^(%d%d:%d%d) (.*)$")tv[#tv+1]={Sw or"",(tostring(Sx or E.feed[EX]):gsub("(%l)(%u)","%1 %2"))}
end bc.feed(tv,"What the show does appears here as it happens.")end end c.pages.set=function(bY)local tw,fM=c.L,{}
c.lit.set=fM local aQ=c.surf(bY)if not tw.phone then fM.size=c.segs(aQ,"WINDOW: "..(j.winSize or"Normal"),"Window size",nil,{{"Compact","Compact"},{"Normal","Normal"},{"Large","Large"}},function(X7,EY)
if EY==j.winSize then return end j.winSize=EY task.defer(function()c.restyle()bm(c.root,true)j.winPos=h6(c.root)
end)end)end c.startT=c.switch(aQ,"START FARMING ON LOAD: ON","Start farming when it loads","Start and Stop change this too.")
c.rejT=c.switch(aQ,"AUTO REJOIN: ON","Rejoin after a disconnect","Comes back by itself, also after a server restart.",{pre=function(EZ)
local Sy,Sz,SA=c.btn(EZ.b,"Rejoin now",{small=true})c.rejB=c.add(EZ,Sy,Sz,SA)end})ad(c.rejB,function()if j.rejoining then
c.toast(c.tm()and"Rejoin from Roblox yourself: from here it would be a public server"or"Already rejoining","warn")
return end c.toast("Rejoining")gk("you asked")end)local av=c.srow(aQ,"Load by itself","Runs Churn every time you join the game.",{grow=false})
local ek,el,em=c.btn(av.b,"Install",{small=true,w=c.wide("Installed","smallb")+24})c.autoB=c.add(av,ek,el,em)
c.geo(av)fM.auto=av ad(c.autoB,function()if c.booted()then c.toast("Already installed: your accounts start by themselves")return end
local ty,tz=HM()c.autoMsg.Text=ty and("installed. "..tz)or("failed: "..tz)K(c.autoMsg.Text)c.toast(ty and"Installed: it starts every time you join"or c.tidy(tz),ty and"good"or"warn")
c.paint.set()end)c.pfInfo=c.sect(bY,"Performance"," ")aQ=c.surf(bY)c.pfCalm=c.switch(aQ,"NO ANIMATIONS: OFF","No animations","Stack wobble, rainbows and walking pets.")
c.pfLite=c.switch(aQ,"LITE MODE: OFF","Lite mode","Skips the roll show, fireworks, toppings and labels.")c.pfBases=c.segs(aQ,"BASES: ALL DRAWN","Hide bases","Hidden bases also leave memory.",{{"Off","ALL DRAWN"},{"Others'","OTHERS HIDDEN"},{"All","ALL HIDDEN"}},
function(SB)o.setBases(SB-1)end)c.pfHud=c.switch(aQ,"HIDE GAME HUD: OFF","Hide the game's menus")c.pfRender=c.switch(aQ,"STOP 3D: OFF","Turn off 3D","Blanks the world behind this window: saves the most.")
c.pfFps=c.segs(aQ,"FPS CAP: GAME","Frame rate limit","Lower keeps the computer cooler.",{{"Off","GAME"},{"30","30"},{"15","15"},{"10","10"}},function(SC)c.setFps(o.CAPS[SC])end)
av=c.srow(aQ,"Rejoin when memory passes","0 means never.")c.pfMem=c.add(av,c.field(av.b,tostring(y.MemLimit),"1250",104,"MB"),104,36)
av.box=c.pfMem c.sw[c.pfMem]=av c.geo(av)c.commit(c.pfMem,function(SD)local tA=tonumber(SD)if not(tA and tA>=0)then return false,"Use a number of MB, or 0 for never"end
y.MemLimit=math.floor(tA)return true end,function()return tostring(y.MemLimit)end)c.sect(bY,"Saved setups")aQ=c.surf(bY)
av=c.srow(aQ,"Setup","All settings of this window.",{wide=true,grow=false})fM.setup=av c.cfgName=c.add(av,c.field(av.b,j.config or"default","Name",190),190,36)
c.cfgName:FindFirstChildOfClass("UIPadding").PaddingRight=UDim.new(0,34)c.cfgPick=V("TextButton",{Text=c.iconR and""or"v",Font=au.b,TextSize=15,TextColor3=z.t3,BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,
Position=UDim2 .new(1,0,0,0),Size=UDim2 .new(0,34,1,0)},c.cfgName)c.icon(c.cfgPick,"chevron-small-down",16,z.t3,UDim2 .new(0,8,0.5,-8))
ek,el,em=c.btn(av.b,"Load",{small=true})c.cfgLoad=c.add(av,ek,el,em)ek,el,em=c.btn(av.b,"Save",{small=true})c.cfgSave=c.add(av,ek,el,em)
c.geo(av)c.cfgAuto=c.switch(aQ,"LOAD IT ON LAUNCH: OFF","Load this setup at launch","Off",{grow=false})c.cfgWire()
c.sect(bY,"Your game passes")aQ=c.surf(bY,0)fM.pass={}for SE,SF in ipairs({"VIP","Auto Roll","Fast Wax","Fuse Pass","Pet bag","Pet slots","Free wishes"})do
local tB=c.kvRow(aQ,SF)tB.Size=UDim2 .new(1,-(116+112),0,34)fM.pass[SE]={tB,c.tx(tB.Parent,"","small",z.t2,UDim2 .new(1,-108,0,0),UDim2 .new(0,108,0,34),true)}
end c.sect(bY,"Shut down")av=c.srow(c.surf(bY),"Shut down Churn","Stops the farm and removes this window.")local E0=c.wide("Tap again to shut down","smallb")+24
c.killB=c.btn(av.b,"Tap again to shut down",{small=true,kind="danger",w=E0})c.killB.Position,c.killB.Visible=UDim2 .new(1,-E0,0.5,-16),false
ek,el,em=c.btn(av.b,"Shut down",{small=true,kind="danger"})c.killAsk=c.add(av,ek,el,em)c.geo(av)ad(c.killAsk,function()
c.killAsk.Visible,c.killB.Visible=false,true local E1,SG=c.killAsk,c.killB task.delay(4,function()if j.alive and E1 .Parent then E1 .Visible,SG.Visible=true,false end end)
end)ad(c.killB,function()c.kill()end)c.tx(c.plain(bY,18),("Churn %s for Stack A Butter Squishy. Drag the window by its top edge."):format(ev),"tiny",z.t2,UDim2 .new(0,tw.spad,0,0),UDim2 .new(1,-tw.spad,1,0))
end function c.booted()return aB.SAB_ALT_BOOT~=nil or aB.SAB_BOOTING~=nil or c.tm()~=nil end c.def.cfgAuto={get=function()return"LOAD IT ON LAUNCH: "..((j.autoload and j.autoload~="")and j.autoload or"OFF")end}
function c.passes()local aT=function(SI)return O:GetAttribute(SI)end local tC=function(SJ)return SJ and"Yes"or"No"end
local my=D.data()local SK=(aT("FusePass")==true and"Yes")or(aT("FusePass4")==true and"Fuse Pass 4")or(aT("FusePass5")==true and"Fuse Pass 5")or"No"
local SL,E2=tonumber(aT("PetEquipBought"))or 0,tonumber(aT("PetWishCredits"))or 0 return{{"1.5 times the money, 50% more while away",tC(aT("VIP")==true)},
{aT("AutoRoll")==true and"The farm sets what it stops on"or"Not needed: the lever is pulled for it",tC(aT("AutoRoll")==true)},
{aT("SuperFastWax")==true and"Waxes take half the time"or(aT("FastWax")==true and"Waxes take two thirds of the time"or"Shorter waxes"),
aT("SuperFastWax")==true and"Super Fast"or tC(aT("FastWax")==true)},{("%d copies per fuse"):format(F.needFor("")),SK},
{("%d of %d pets"):format(my and#(my.pets or{})or 0,tonumber(my and my.maxOwned)or 60),(aT("PetInventory50")==true and aT("PetInventory100")==true)and"Both passes"or((aT("PetInventory50")==true or aT("PetInventory100")==true)and"Bigger"or"Standard")},
{("%d worn"):format(F.slots()),("%d of 3 extra"):format(SL)},E2>0 and{"Used before cash",tostring(E2)}or false}
end c.pages.alt=function(SM)local SN=c.surf(SM,0)local SO=c.plain(SN,62)c.altNote=c.tx(SO,"The team module is not running on this account. Load the farm with altboot.lua to see all accounts here.","small",z.t2,UDim2 .new(0,0,0,13),UDim2 .new(1,0,0,36))
c.altNote.TextWrapped,c.altNote.TextTruncate=true,Enum.TextTruncate.None end c.gone.alt=function()c.lit.alt=nil end
function c.altBuild(E3)local bH,SP,ap=c.alt,c.L,{rows={}}c.build("alt")c.altNote.Parent.Parent.Visible=false local SQ=c.scope
c.scope="alt"c.lit.alt=ap ap.stats=c.stats(bH,{"Connected","Together","Derby this week"})ap.table=c.surf(bH,0)
local E4=SP.phone and{{"Best of 150",104,248},{"Income /s",62,134},{"",0,0},{"Derby /h",62,62}}or{{"Best butters of 150",122,346},{"Income /s",66,212},{"Stations",60,134},{"Derby /h",64,64}}
ap.cols=E4 local E5=c.plain(ap.table,32)c.tx(E5,"Account","tiny",z.t3,UDim2 .new(0,19,0,0),UDim2 .new(0.4,0,1,0))
ap.heads={}for E6,tD in ipairs(E4)do ap.heads[E6]=c.tx(E5,tD[1],"tiny",z.t3,UDim2 .new(1,-tD[3],0,0),UDim2 .new(0,tD[2],1,0),E6>1)end
ap.off=c.srow(c.surf(bH),"Closing the laptop?","Every account finishes what it is doing and saves first.",{grow=false})
local SR,SS,ST=c.btn(ap.off.b,"Get ready",{icon="moon"})ap.offB=c.add(ap.off,SR,SS,ST)c.geo(ap.off)ap.sNext=c.sect(bH,"Coming up"," ")
ap.next=c.surf(bH,0)ap.nextRows={}ap.sMe=c.sect(bH,"This account"," ")ap.me=c.surf(bH,0)ap.meRows={}if E3 .feed then
c.sect(bH,"Main account only")ap.feedB=c.switch(c.surf(bH),"SHARE: ON","Share best butters",E3 .feed.sub)ad(ap.feedB,function()if ap.v.feed.act then c.anim=2 pcall(ap.v.feed.act)c.anim=nil end end)
end c.sect(bH,"Team activity")ap.log=c.logRows(bH,8)ad(ap.offB,function()if ap.v.off.act then pcall(ap.v.off.act)end end)
c.scope=SQ return ap end function c.altRow(tE,E7)local X8,en=c.L,tE.cols local dg=V("TextButton",{Text="",BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,Size=UDim2 .new(1,0,0,50),LayoutOrder=10+E7},tE.table)
c.box(dg,0,0,{1,0},1,z.hair)local bq={b=dg,dot=c.dotAt(dg,0,21,8)}bq.name=c.tx(dg,"","body",z.t1,UDim2 .new(0,19,0,7),UDim2 .new(1,-(en[1][3]+19),0,19))
bq.sub=c.tx(dg,"","tiny",z.t2,UDim2 .new(0,19,0,27),UDim2 .new(1,-(en[1][3]+19),0,16))bq.track=ae(c.box(dg,0,0,en[1][2]-38,6,z.well),3)
bq.track.Position=UDim2 .new(1,-en[1][3],0,22)bq.bar=ae(c.box(bq.track,0,0,10,{1,0},z.butter),3)for tF,E8 in ipairs({"best","inc","st","dph"})do
bq[E8]=c.tx(dg,"","body",z.t1,UDim2 .new(1,-en[tF][3],0,0),UDim2 .new(0,en[tF][2],1,0),true)if en[tF][2]==0 then bq[E8].Visible=false end
end c.on(dg.MouseButton1Click,function()if bq.why then c.toast(bq.why,"warn")end end)tE.rows[E7]=bq return bq
end function c.kvRows(SU,tG,E9)for tH=1,math.max(#E9,#tG)do local fN,fO=E9[tH],tG[tH]if fN and not fO then fO={c.kvRow(SU,fN[1])}tG[tH]=fO end
c.prop(fO[1].Parent,"Visible",fN~=nil)if fN then c.put(fO[2],fN[1])c.put(fO[1],fN[2])end end end function c.altPaint(aC)
if j.hidden or c.isMini or c.tab~="alt"then return end local an=c.lit.alt if not an or not an.table.Parent or(aC.feed~=nil)~=(an.feedB~=nil)then c.evict("alt")an=c.altBuild(aC)end
an.v=aC local SV=c.scope c.scope="alt"c.put(an.stats[1].v,aC.connected)c.put(an.stats[2].v,"$"..aC.together.." "..c.part("a second","small",z.t2))
c.put(an.stats[3].v,aC.derby.." "..c.part("points","small",z.t2))local tI=nil for X9,SW in ipairs(aC.rows)do tI=tI or SW.cap end
c.put(an.heads[1],(c.L.phone and"Best of "or"Best butters of ")..tostring(tI or 150))for tJ=1,math.max(#an.rows,#aC.rows)do
local aY,a5=aC.rows[tJ],an.rows[tJ]if aY and not a5 then a5=c.altRow(an,tJ)end c.prop(a5 .b,"Visible",aY~=nil)
if aY then local SX=(aY.state=="gone"and z.bad)or(aY.state~="ok"and z.warn)or z.good c.prop(a5 .dot,"BackgroundColor3",SX)
c.put(a5 .name,aY.name)c.put(a5 .sub,aY.sub)c.prop(a5 .sub,"TextColor3",aY.state~="ok"and(aY.state=="gone"and z.bad or z.warn)or z.t2)
a5 .why=aY.why local mz=tonumber(aY.best)c.put(a5 .best,mz and tostring(mz)or"-")local tK=mz and math.clamp(mz/(aY.cap or 150),0,1)or 0
c.prop(a5 .bar,"Visible",tK>0)c.prop(a5 .bar,"Size",UDim2 .new(tK,0,1,0),tK)c.put(a5 .inc,aY.inc)c.put(a5 .st,aY.stations)c.put(a5 .dph,aY.dph)
end end c.sub(an.off,aC.off.sub)if an.offB.Text~=aC.off.title then an.offB.Text=aC.off.title local E_=c.wide(aC.off.title,"bodyb")+28+26
an.off.ctl[1][2]=E_ an.offB.Size=UDim2 .new(0,E_,0,36)c.geo(an.off)end c.prop(an.offB,"TextColor3",aC.off.ready and z.good or z.t1)
c.kvRows(an.next,an.nextRows,aC.next)c.put(an.sMe,aC.who)c.kvRows(an.me,an.meRows,aC.me)if an.feedB then c.put(an.feedB,aC.feed.on and"SHARE: ON"or"SHARE: OFF")c.sub(c.sw[an.feedB],aC.feed.sub)end
an.log(aC.log)c.scope=SV end c.paint.farm=function(Fa,SY)local az,bI=c.lit.home,c.tm()if not az then return end
local SZ=c.L local cz,br=j.running,Hm()c.put(az.now,j.capHit and c.say(Fa)or(cz and c.say(Fa)or"Stopped"))c.prop(az.dot,"BackgroundColor3",(j.capHit and z.bad)or(not cz and z.t3)or(SY=="bad"and z.warn)or z.good)
c.tgt.Text=(#br==0)and"nothing ticked - pick butters in the Butters tab"or("buying: "..((#br<=3)and table.concat(br,", ")or(#br.." butters ticked")))
local fP=(cz and y.Collect)and math.max(0,math.ceil((y.Every-(H()-j.lastCollect))/5)*5)or nil local iD if#br==0 and not E.any()then iD="Nothing is ticked. Pick butters on the Butters page."
elseif j.capHit then iD="It tries again by itself, or tap Start."elseif not cz then iD="Nothing is bought, waxed or collected until you start."
else for Fb,S0 in ipairs(br)do if Fb<=2 then br[Fb]=c.bare(S0)end end iD=(#br==0 and"Buying what the Index needs."or(#br<=2 and"Buying "..table.concat(br," and ").."."or"Buying "..#br.." kinds of butter."))
..(fP and((SZ.phone and" Next cash in "or" Next cash pickup in ")..(fP<120 and fP.." s"or c.dur(fP))..".")or" Cash pickup is off.")
end c.put(az.sub,iD)c.prop(az.sub,"TextColor3",(#br==0 and not E.any())and z.warn or z.t2)c.put(c.startB,cz and"Stop"or"Start")
c.put(c.ic[c.startB],cz and"stop-small"or"play-small")c.prop(c.startB,"BackgroundColor3",cz and z.ctl or z.butter)
c.prop(c.startB,"TextColor3",cz and z.t1 or z.ink)c.prop(c.ic[c.startB],"TextColor3",cz and z.t1 or z.ink)local fQ=bI and type(bI.fill)=="table"and tonumber(bI.fill.at)and bI.fill.at>-1e8 and bI.fill or nil
c.prop(az.stick,"Visible",fQ~=nil)c.prop(az.panel,"Size",UDim2 .new(1,0,0,fQ and 170 or 72),fQ~=nil)if fQ then
local Fc,Fd=tonumber(fQ.best)or 0,tonumber(fQ.cap)or 150 c.stickSet(az,Fc,Fd)c.put(az.stickL,(bI.BESTNAME and c.nice(aa(bI.BESTNAME))or"Best butters").." in the stack")
c.put(az.stickN,c.part(tostring(Fc),"smallb",z.t1).." of "..Fd)end c.put(c.sBought,tostring(j.bought))c.put(c.sPlaced,tostring(j.placed))c.put(c.sSold,tostring(j.sold))c.put(c.sColl,tostring(j.collected))
c.put(az.rolls,tostring(j.rolls))c.put(az.gifts,tostring(j.gifts))c.put(az.crates,tostring(j.crates))local mA=al()
c.put(az.hands,mA and c.nice(aa(mA))or"Nothing")c.info.Text=("cash $%s | rolls %d | gifts %d | crates %d\nin hands: %s%s\nnext collect: %s"):format(aR(bs()),j.rolls,j.gifts,j.crates,
mA and ax(aa(mA))or"nothing",A.on and("   ["..A.title.." window open]")or"",fP and("in "..fP.."s")or"off")local Fe=(y.Help or y.HelpGuild)and N.msg or"off"
local Ff=y.Campfire and P.msg or(c.campOff(bI)and"the Derby comes first"or"off")local Fg=y.Quests and(Q.msg~=""and Q.msg or"checking...")or"off"
local Fh=(M.rec.on and"on"or"")..(M.rec.off and((M.rec.on and"/"or"").."off")or"")c.helpL.Text="help  "..Fe c.campL.Text="camp  "..Ff..(o.ghostMode()>0 and(o.hold and" | ghost: hidden"or" | ghost: up")or"")
c.questL.Text="quests  "..Fg c.ixL.Text=E.msg or""c.arL.Text=M.msg~=""and M.msg or("auto roll  %s | knows %s%s"):format(M.isOn()and"running"or"stopped",
Fh~=""and Fh or"nothing yet",#M.rec.rules>0 and" + choices"or"")for S1,S2 in ipairs({c.say(Fe),c.say(Ff),c.say(Fg),c.say(c.arL.Text),c.sayIndex(c.ixL.Text)})do c.put(az.parts[S1],c.stop(S2))end
c.prop(az.parts[4],"TextColor3",M.msg~=""and z.warn or z.t2)if az.logN~=j.logN then az.logN=j.logN local Fi={}
for S3,S4 in ipairs(f0)do Fi[S3]={c.sayLog(S4)}end az.log(Fi)end c.homeStats(az,bI)c.homeStations(az,bI)c.homeDay(az,bI)
end function c.campOff(fR)if fR==nil or H()-(c.campAt or 0)<3 then return fR~=nil and c.campNo==true end c.campAt=H()
local S5,S6=pcall(function()return(type(fR.dm)=="table"and fR.dm.on==true)or(type(fR.campSkip)=="function"and fR.campSkip())end)
c.campNo=S5 and S6 and true or false return c.campNo end function c.homeStats(bZ,fS)local Fj=tonumber(O:GetAttribute("IncomePerSecond"))
c.put(bZ.stats[1].v,Fj and("$"..c.money(Fj,true).." "..c.part("a second","small",z.t2))or"-")local Fk=fS and type(fS.rates)=="table"and fS.rates or{}
local S7,Fl=tostring(Fk.text or""):match("^(%d+)h: income x([%d%.]+)")c.put(bZ.stats[1].f,Fl and("%sx in the last %s h"):format((Fl:gsub("(%.%d)%d+$","%1")),S7)or"")
local iE=fS and type(fS.clan)=="table"and fS.clan or nil if iE then local Fm,tL=tonumber(Fk.dph),tonumber(iE.derbyMine)
c.put(bZ.stats[2].k,"Guild Derby")c.put(bZ.stats[2].v,Fm and(("%d "):format(math.floor(Fm/60+0.5))..c.part("points a minute","small",z.t2))or"-")
local fT,Fn=1,type(iE.derby)=="table"and type(iE.derby.standings)=="table"and iE.derby.standings or{}local mB
for X_,tM in ipairs(Fn)do if type(tM)=="table"and tM.me then mB=tonumber(tM.s)end end for Ya,tN in ipairs(Fn)do if mB and type(tN)=="table"and not tN.me and(tonumber(tN.s)or 0)>mB then fT=fT+1 end end
c.put(bZ.stats[2].f,(tL and(c.money(tL,true).." this week")or"")..(mB and((tL and", "or"").."guild "..fT..((fT==1 and"st")or(fT==2 and"nd")or(fT==3 and"rd")or"th"))or""))
else c.put(bZ.stats[2].k,"Rolls")c.put(bZ.stats[2].v,tostring(j.rolls))c.put(bZ.stats[2].f,"since it started")
end local tO=D.data()c.put(bZ.stats[3].v,"$"..c.money(bs()))c.put(bZ.stats[3].f,tO and("%d of %d pets"):format(#(tO.pets or{}),tonumber(tO.maxOwned)or 60)or"")
end function c.homeStations(b0,eo)local mC,iF=f8()c.sFree.Text=mC.."/"..iF local mD=J.list if not mD then if H()-(b0 .waxAt or 0)>3 then b0 .waxAt,b0 .waxes=H(),J.waxes()end
mD=b0 .waxes or{}end local ep,eq,fU=math.max(0,iF-mC),0,0 for Yb,Fo in ipairs(mD)do if eo and eo.BEST and aa(Fo.name)==eo.BEST then eq=eq+1
elseif eo and type(eo.isDerbyWax)=="function"then local S8,S9=pcall(eo.isDerbyWax,Fo.name)if S8 and S9 then fU=fU+1 end
end end eq=math.min(eq,ep)fU=math.min(fU,ep-eq)if eo then c.meter(b0,c.L,eq,fU,ep-eq-fU,mC)else c.meter(b0,c.L,0,ep,0,mC)
c.put(b0 .keys[2].l,ep.." busy")end c.prop(b0 .two,"Size",UDim2 .new(1,0,0,iF>36 and 180 or 162),iF>36)c.put(b0 .busy,("%d of %d busy"):format(ep,iF))
local Fp=mD[1]c.put(b0 .next,Fp and("Next one done in "..c.dur(Fp.ends-D.srv()))or(ep>0 and"Reading the times"or"Nothing is waxing"))
end function c.homeDay(Fq,dh)local mE,aZ=D.srv(),{}c.put(Fq.reset,"resets in "..c.dur((math.floor(mE/86400)+1)*86400-mE))
local er=dh and type(dh.clan)=="table"and dh.clan or nil if er and er.inClan and(tonumber(er.n)or 0)>0 then aZ[#aZ+1]={"Guild quests",("%d of %d"):format(er.done,er.n),er.done>=er.n and"circle-check"or"circle"}end
local fV,iG=0,0 for Yc,Fr in ipairs(Q.events or{})do for Yd,S_ in ipairs(type(Fr.st)=="table"and Fr.st.quests or{})do fV,iG=fV+1,iG+(S_.done and 1 or 0)end
end if not y.Quests then aZ[#aZ+1]={"Event quests","off","circle"}elseif fV>0 then aZ[#aZ+1]={"Event quests",iG>=fV and"done"or("%d of %d"):format(iG,fV),iG>=fV and"circle-check"or"circle"}end
local iH=dh and type(dh.pass)=="table"and dh.pass or nil if iH and iH.live and iH.rank then aZ[#aZ+1]={"Event pass","rank "..tostring(iH.rank),(tonumber(iH.rank)or 0)>=20 and"circle-check"or"circle"}end
if aw:FindFirstChild("NightSeats")then aZ[#aZ+1]={"Campfire",c.campOff(dh)and"on, skipped"or"on now","clock"}
elseif dh then aZ[#aZ+1]={"Campfire","in "..c.dur((math.floor(mE/3600)+1)*3600-mE),"clock"}end if#aZ==0 then aZ[1]={"No quests found yet","","circle"}end
for Ta,es in ipairs(Fq.day)do local di=aZ[Ta]c.prop(es.l,"Visible",di~=nil)c.prop(es.v,"Visible",di~=nil)c.prop(es.i,"Visible",di~=nil and c.iconR~=nil)
if di then c.put(es.i,di[3])c.put(es.l,di[1])c.put(es.v,di[2])c.prop(es.i,"TextColor3",di[3]=="circle-check"and z.t2 or z.t3)
end end end c.paint.run=function()local mF=c.lit.run c.put2(c.secB,tostring(y.Every))local Fs,tP,Ft=iQ(),b7(),al()
c.sub(c.sw[mF.pad.b],(tP and tP.name)and(c.nice(aa(tP.name))..((Fs and Fs.Enabled)and""or", sold out"))or"Nothing right now")
c.sub(c.sw[mF.held.b],Ft and c.nice(aa(Ft))or"Nothing right now")c.sub(c.sw[mF.crate.b],(A.on or A.waiting)and tostring(A.title)or"None right now")
c.padL.Text=j.manualPad and"pad: saved"or(j.padPart and("auto: "..j.padPart.Name)or"pad: not found")c.sub(c.sw[mF.spot.b],j.manualPad and"Saved by you. To change it, stand on the pad first."
or(j.padPart and"Found by itself. To change it, stand on the pad first."or"Not found yet: stand on the pad and save the spot."))
end c.paint.but=function()if not T.bar then return end local et=0 for Ye,Tb in pairs(y.Targets)do if Tb then et=et+1 end end
local tQ=ab.n..":"..#ab.rarOrder if(T.at==0 and ab.n>0)or(T.at~=0 and T.sig~=tQ)or(T.view=="ticked"and T.ticked~=et)then
T.sig,T.ticked=tQ,et c.butRender()return end T.sig,T.ticked=tQ,et c.prop(T.bar.box,"PlaceholderText",ab.n>0 and("Search %d butters"):format(ab.n)or"Search butters")
c.butInfo.Text=("%d butters, %d rarities\n%d ticked"):format(ab.n,#ab.rarOrder,et)c.put(T.bar[2],"Ticked "..et)
c.put(T.bar[3],T.rar and c.rarName(T.rar)or"Any rarity")c.lit2(T.bar[1],T.view=="all"and not T.rar)c.lit2(T.bar[2],T.view=="ticked")
c.lit2(T.bar[3],T.rar~=nil)for Tc,Td in pairs(T.rows)do c.tickShow(Td,y.Targets[Tc]==true)end for Fu,tR in pairs(T.heads)do
local Fv,tS=ab.members[Fu]or{},0 for Yf,Te in ipairs(Fv)do if y.Targets[Te]then tS=tS+1 end end local Fw=true
for Yg,Tf in ipairs(tR.list)do if not y.Targets[Tf]then Fw=false break end end c.put(tR.n,(Fu=="?"and"not in a rarity yet, "or"")..("%d of %d ticked"):format(tS,#Fv))
c.put(tR.all,Fw and"Untick all"or"Tick all")end end c.paint.crt=function()if W.built~=W.at then W.build()else W.paint()end end
c.paint.pet=function()D.live()end c.paint.team=function()J.paint()end c.paint.srv=function()local Tg=c.tm()c.put(c.srvHelp,(y.Help or y.HelpGuild)and c.stop(c.say(N.msg or"looking for waxes to help"))or"Helping is off.")
c.put(c.srvCamp,y.Campfire and c.stop(c.say(P.msg or"no campfire now"))or(c.campOff(Tg)and"Skipped right now, the Derby comes first."or"The campfire is off."))
c.put(c.srvGhost,o.ghostMode()>0 and(o.hold and"You are hidden right now."or"You are visible right now.")or"Everybody can see you.")
end c.paint.adm=function()E.admPaint()end c.paint.set=function()local b1=c.lit.set if not b1 then return end c.put(c.pfInfo,("%d fps, %s in use"):format(math.floor(o.fps+0.5),o.memReal and("%.1f GB"):format(o.memReal/1024)or"memory not read yet"))
c.put2(c.pfMem,tostring(y.MemLimit))if b1 .size then c.put(b1 .size,"WINDOW: "..(j.winSize or"Normal"))end local Fx=c.booted()or c.execThere==true
c.put(c.autoB,Fx and"Installed"or"Install")c.prop(c.autoB,"TextColor3",Fx and z.t2 or z.t1)c.sub(b1 .auto,(c.booted()and"Your accounts already start by themselves.")or(c.execThere and"Installed: it starts every time you join."or"Starts Churn every time you join the game."))
c.sub(b1 .setup,j.config==c.cfgName.Text and(j.autoload==j.config and"In use, saved by itself."or"In use.")or"Tap Load to use it.")
c.sub(c.sw[c.cfgAuto],(j.autoload and j.autoload~="")and j.autoload or"Off: it starts with the built-in settings.")
if H()-(b1 .slow or 0)<1 then return end b1 .slow=H()c.passInfo.Text=o.passText()for tT,mG in ipairs(c.passes())do
c.prop(b1 .pass[tT][1].Parent,"Visible",mG~=false)if mG then c.put(b1 .pass[tT][1],mG[1])c.put(b1 .pass[tT][2],mG[2])end
end end local function Th()o.paintGhost()if not y.Ghost then task.spawn(function()while j.busy do ar(0.1)end if not N.home then pcall(o.unpin)end end)end
if y.AutoStart~=j.running then e_(y.AutoStart,true)end if c.sized~=j.winSize then c.sized=j.winSize c.restyle()end
if j.winPos then c.root.Position=UDim2 .new(0,j.winPos[1],0,j.winPos[2])end if j.togPos then c.tgRoot.Position=UDim2 .new(0,j.togPos[1],0,j.togPos[2])end
bm(c.root)bm(c.tgRoot)c.chipPlace()j.lastCollect=H()c.syncAll()if rawget(c,"secB")then c.put(c.secB,tostring(y.Every))end
W.paint()pcall(D.paintAll)pcall(J.paint)pcall(o.applyAll)end function c.cfgSay(Fy,Ti,Tj)c.cfgMsg.Text=Fy c.toast(Tj or c.tidy(Fy),Ti and"good"or"warn")
end function c.cfgWire()local function mH()return(c.cfgName.Text:gsub("^%s+",""):gsub("%s+$",""))end ad(c.cfgSave,function()
j.winPos,j.togPos=h6(c.root),h6(c.tgRoot)local Fz,FA=eE(mH())c.cfgSay(Fz and("saved as "..FA)or("could not save: "..FA),Fz)
K(c.cfgMsg.Text)end)ad(c.cfgLoad,function()local FB=mH()local tU,FC=ny(FB)c.cfgSay(tU and("loaded "..FC)or("could not load: "..FC),tU)
if tU then Th()task.spawn(M.apply,"config "..FB)end K(c.cfgMsg.Text)end)ad(c.cfgPick,function()local tV=vn()if#tV==0 then c.toast("No setup is saved yet","warn")return end
c.menu(c.cfgName,tV,table.find(tV,mH()),function(Yh,Tk)if rawget(c,"cfgName")then c.cfgName.Text=Tk c.paint.set()end end)
end)ad(c.cfgAuto,function()if j.autoload and j.autoload~=""then nz(nil)c.cfgSay("it will not load a config on launch",true,"No setup is loaded at launch any more")
else local fW=mH()local Tl=table.find(vn(),fW)~=nil local Tm=Tl or eE(fW)if Tm and fW~=""then nz(fW)c.cfgSay(fW.." will load every time the script starts",true,fW.." is loaded at every launch")
else c.cfgSay("name the config and save it first",false,"Give the setup a name first")end end c.anim=2 c.sync("cfgAuto")
c.anim=nil c.paint.set()end)end c.mk,c.round,c.C,c.FT,c.click,c.RC=V,ae,z,au,ad,hT function c.row(FD,tW)return V("Frame",{Size=UDim2 .new(1,0,0,tW<20 and 20 or math.max(tW,tW<32 and 32 or 0)),BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=c.nextIn(FD)},FD)
end function c.lbl(Tn,To,Tp,Tq,Tr,Ts,Tt)local FE=c.tx(Tn,To,Tr and"tinym"or"tiny",Tq,Ts,Tt)FE.TextSize=math.max(Tp or 15,c.KIND.tiny[2])
return FE end function c.card(Tu,FF,FG)local FH=c.surf(Tu,12,6)if FF then local FI=c.row(FH,20)c.tx(FI,FF,"sec",z.t1,nil,UDim2 .new(0.6,0,1,0))
if FG then c.tx(FI,FG,"tiny",z.t2,UDim2 .new(0.4,0,0,0),UDim2 .new(0.6,0,1,0),true)end end return FH end function c.line(Tv,Tw)
local FJ=c.row(Tv,20)local Tx=c.dotAt(FJ,0,6,8,Tw or z.t3)return c.tx(FJ,"","tiny",z.t2,UDim2 .new(0,16,0,0),UDim2 .new(1,-16,1,0)),Tx
end function c.grow(FK,Yi,Ty)local b2=c.tx(FK,"","tiny",Ty or z.t2,nil,UDim2 .new(1,0,0,0))b2 .AutomaticSize,b2 .TextWrapped,b2 .TextTruncate,b2 .TextYAlignment=Enum.AutomaticSize.Y,true,Enum.TextTruncate.None,Enum.TextYAlignment.Top
b2 .Visible,b2 .LayoutOrder=false,c.nextIn(FK)c.on(b2:GetPropertyChangedSignal("Text"),function()b2 .Visible=b2 .Text~=""end)
return b2 end function c.button(Tz,TA,FL,TB,TC,TD)local FM=V("TextButton",{Text=TA,Position=TC,Size=TD,BackgroundColor3=FL,BorderSizePixel=0,Font=au.b,
TextSize=math.max(TB or 15,c.KIND.tiny[2]),TextColor3=FL==z.ctl and z.t1 or z.ink,AutoButtonColor=true,TextTruncate=Enum.TextTruncate.AtEnd},Tz)
ae(FM,9)return FM end function c.view()c.menuOff()c.root.Visible=not j.hidden and not c.isMini c.mini.Visible=not j.hidden and c.isMini==true
c.vis()if c.paintNow then pcall(c.paintNow)end end local function FN(tX)j.hidden=tX c.view()if tX and not j.hinted then
j.hinted=true c.hint((j.running and"Still farming. "or"").."Tap the butter button to open the window.")elseif not tX and c.hintF then c.hintF:Destroy()c.hintF=nil end
end sa(c.tgBtn,c.tgRoot,function(TE)bm(c.tgRoot)c.chipPlace()j.togPos=h6(c.tgRoot)if(TE or 0)>=8 then c.saveSoon()end
end)ad(c.tgBtn,function()if(j.dragMoved[c.tgBtn]or 0)<8 then FN(not j.hidden)end j.dragMoved[c.tgBtn]=0 end)ad(c.xB,function()FN(true)end)
ad(c.minB,function()c.isMini=true c.mini.Position=UDim2 .new(0,(c.spot(c.root)),0,(select(2,c.spot(c.root))))
bm(c.mini,true)c.view()end)ad(c.miniO,function()c.isMini=nil c.view()end)ad(c.miniB,function()e_(not j.running)c.view()end)
sa(c.mini,c.mini,function()bm(c.mini)end)sa(c.title,c.root,function(TF)bm(c.root)j.winPos=h6(c.root)if(TF or 0)>=8 then c.saveSoon()end
end)local function tY()if not j.alive then return end j.alive,j.running=false,false pcall(o.restoreAll)pcall(iT)
for Yj,TG in ipairs(mV)do pcall(function()TG:Disconnect()end)end for Yk,TH in pairs(c.conns)do for Yl,TI in ipairs(TH)do pcall(function()TI:Disconnect()end)end end
pcall(function()if type(aB.SAB_NC)=="table"and aB.SAB_NC.h==j.ncH then aB.SAB_NC.h=nil end end)if j.hidPurchaseApp then pcall(function()j.hidPurchaseApp.Enabled=true end)end
pcall(function()lG:Destroy()end)pcall(function()CS:Destroy()end)if aB.SAB_KILL==tY then aB.SAB_KILL=nil end end
aB.SAB_KILL=tY c.kill=tY local function tZ()local cA,fX=j.reason,j.level if j.busy then cA,fX=j.busyText,"ok"
elseif not j.running then local Ym,FO,TJ=AV()if j.capHit then cA,fX=FO,"bad"else cA,fX="[stopped] "..FO,(TJ=="bad")and"bad"or"idle"end
j.reason,j.level=cA,fX end c.reason.Text=cA if c.logN~=j.logN then c.logN=j.logN c.log.Text=table.concat(f0,"\n")end
local t0=(j.capHit and z.bad)or(j.running and(fX=="bad"and z.warn or z.good))or z.t3 c.prop(c.tgDot,"BackgroundColor3",t0)
c.teamSync()if j.hidden then return end if c.isMini then local FP,mI=tonumber(O:GetAttribute("IncomePerSecond")),c.tm()
local t4=mI and type(mI.fill)=="table"and(tonumber(mI.fill.at)or-1e9)>-1e8 and mI.fill or nil c.put(c.miniL,j.running and c.say(cA)or(j.capHit and c.say(cA)or"Stopped"))
c.put(c.miniS,(FP and("$"..c.money(FP,true).." a second")or("$"..c.money(bs())))..(t4 and(", %s of %s"):format(tostring(t4 .best),tostring(t4 .cap or 150))or""))
c.put(c.iconR and c.ic[c.miniB]or c.miniB,c.iconR and(j.running and"stop-small"or"play-small")or(j.running and"II"or">"))
return end c.prop(c.sideDot,"BackgroundColor3",t0)c.prop(c.topDot,"BackgroundColor3",t0)local t5=j.running and c.say(cA)or(j.capHit and"Blocked"or"Stopped")
c.put(c.sideL,c.tab=="farm"and(j.running and"Farming"or t5)or t5)c.put(c.topL,t5)o.paintGhost()c.syncPage(c.tab)
if c.paint[c.tab]then c.scope=c.tab local TK,TL=pcall(c.paint[c.tab],cA,fX)c.scope=nil if not TK then error(TL,0)end
end end c.paintNow=tZ aB.SAB={S=j,CFG=y,EV=am,U=c,sg=lG,CAT=ab,LEARN=ay,buildList=RB,logAll=f1,evAll=f2,AR=M,CR=W,PF=o,
PX=D,TM=J,CRATE=A,FU=F,HX=N,CF=P,QX=Q,IX=E,SH=ac,saveConfig=eE,loadConfig=ny,setAutoload=nz}K(ev.." loaded")c.sized=j.winSize
c.layout()sq("farm")if j.uiErrs>0 then K("UI: "..j.uiErrs.." properties skipped")end bm(c.root,not j.winPos)bm(c.tgRoot)
c.chipPlace()if lg then pcall(function()aA(lg:GetPropertyChangedSignal("ViewportSize"):Connect(function()task.wait(0.2)
if not j.alive then return end local mJ,mK=c.L,c.measure()if mJ.phone~=mK.phone or mJ.w~=mK.w or mJ.h~=mK.h or mJ.scale~=mK.scale then c.restyle()end
bm(c.root)bm(c.tgRoot)c.chipPlace()bm(c.mini)end))end)end o.paintGhost()pcall(o.applyAll)pcall(tZ)task.spawn(function()
local FQ=HK()c.rejMsg.Text="after a rejoin it restarts with the newest version from GitHub"..(FQ and("\n(backup: "..FQ..")")or"")
local FR=gh(aH.exec)if FR and not FR:find("SAB autoloader v2",1,true)then jc(aH.exec,aH.stub)K("autoexec updated: it now loads the newest version from GitHub")
end c.execThere=gh(aH.exec)~=nil c.autoMsg.Text=c.execThere and"autoexec loader is installed (loads from GitHub)"or"not installed yet"
pcall(HT)end)task.spawn(function()while j.alive do local TN,t6=pcall(tZ)if not TN and c.lastErr~=tostring(t6)then c.lastErr=tostring(t6)K("UI ERR "..tostring(t6))end
task.wait((j.hidden or c.isMini)and 1.5 or 1)end end)task.spawn(function()local TO,TP=pcall(H2)if not TO then K("HOOK ERR "..tostring(TP))end
end)task.spawn(function()pcall(GJ)if A.loadSeq and not A.learned then local mL={}for FS=1,20 do if A.loadSeq[FS]then mL[#mL+1]=A.loadSeq[FS]end end
if#mL>0 then A.learned={seq=mL,mode=A.loadMode}K("remembered how to open crates directly")end end if gg()then K(("catalog: %d butters in %d rarities"):format(ab.n,#ab.rarOrder))end
local TQ,FV=pcall(M3)if TQ and FV and j.alive and not j.manualPad then j.manualPad=FV end end)task.spawn(function()
while j.alive do local t7,t8=pcall(D.buyTick)if not t7 then K("PET ERR "..tostring(t8))task.wait(5)end t7,t8=pcall(D.wishTick)
if not t7 then K("WISH ERR "..tostring(t8))task.wait(5)end task.wait(0.75)end end)task.spawn(function()local mM,FW=0,H()
aA(game:GetService("RunService").Heartbeat:Connect(function()mM=mM+1 if o.hideI<=#o.hideQ or o.dropI<=#o.dropQ or(o.queue and#o.queue>0)then pcall(o.hideStep)end end))
aA(game:GetService("RunService").Heartbeat:Connect(function()if o.hold then pcall(o.pinTick)end end))o.noteAt=H()
while j.alive do task.wait(1)local FX=H()o.fps,mM,FW=mM/math.max(FX-FW,0.001),0,FX local TR,TT=pcall(o.tick)if not TR then K("PERF ERR "..tostring(TT))task.wait(5)end
end end)task.spawn(function()task.wait(10)while j.alive do local TU,TV=pcall(F.tick)if not TU then K("FUSE ERR "..tostring(TV))task.wait(10)end
task.wait(4)end end)task.spawn(function()while j.alive do local TW,TX=pcall(J.tick)if not TW then K("TEAM ERR "..tostring(TX))task.wait(3)end
task.wait(0.25)end end)task.spawn(function()local mN=aq:WaitForChild("Remotes",30)local FY=mN and mN:WaitForChild("ClanEvent",30)
if FY and j.alive then aA(FY.OnClientEvent:Connect(function(TY,TZ)if TY=="call"then pcall(N.onCall,TZ)end end))
end local FZ=mN and mN:FindFirstChild("RollConfirmAsk")if FZ and j.alive then aA(FZ.OnClientEvent:Connect(function(T0)Q.asked=T0 or"butter"end))end
end)task.spawn(function()while j.alive do task.wait(20)if y.Calm then pcall(o.calmScan)pcall(o.walkPatch,true)end
end end)task.spawn(function()local t9=aq:WaitForChild("Remotes",30)if not(t9 and j.alive)then return end local function mO(T1,T2)
local t_=t9:FindFirstChild(T1)if t_ and t_:IsA("RemoteEvent")then aA(t_.OnClientEvent:Connect(function(...)pcall(T2,...)end))end
end mO("NewSquishyDiscovered",function(ua,F0)if type(ua)~="string"then return end E.disc=E.disc or{}E.disc[aa(ua)]=true
K(("INDEX: %s%s is in your Index now"):format(ax(aa(ua)),F0 and(" ("..tostring(F0)..")")or""))end)mO("IndexRefresh",E.loadDisc)
mO("IndexRowComplete",function(T3)K("INDEX: the whole "..tostring(T3).." row is complete")end)mO("AdminShow",E.admin)
local F1=t9:FindFirstChild("AdminShowSync")if F1 then local T4,F2=pcall(function()return F1:InvokeServer()end)
if T4 and type(F2)=="table"then for Yn,T5 in pairs(F2)do pcall(ac.add,T5)end end end while j.alive do local T6,T7=pcall(E.tick)
if not T6 then E.msg="index error: "..tostring(T7)task.wait(10)end task.wait(2)end end)task.spawn(function()task.wait(8)
while j.alive do local T8,T9=pcall(Q.tick)if not T8 then K("QUEST ERR "..tostring(T9))task.wait(30)end task.wait(3)
end end)task.spawn(function()while j.alive do task.wait(20)pcall(iT)end end)pcall(M.watchCache)j.ncRec=function(T_,mP,...)
if j.alive and(mP=="InvokeServer"or mP=="FireServer")then local F3,F4=pcall(function()return T_.Name end)if F3 and F4=="CrateAction"and not A.replaying then pcall(A.saw,mP,...)
elseif F3 and F4=="AutoRollAction"and not M.replaying then pcall(M.saw,mP,...)end end end function j.ncInstall()
local ub=(type(getgenv)=="function"and getgenv())or _G if type(hookmetamethod)~="function"or type(getnamecallmethod)~="function"then return false end
local dj=ub.SAB_NC if type(dj)=="table"and dj.old then return true end dj={BLOCK={}}ub.SAB_NC=dj local F9=pcall(function()
local Ub=(type(newcclosure)=="function")and newcclosure or function(Ua)return Ua end local F5=(type(setnamecallmethod)=="function")and setnamecallmethod or nil
dj.old=hookmetamethod(game,"__namecall",Ub(function(F6,...)local F7=dj.h if F7 then local F8=getnamecallmethod()
local Uc,Ud=pcall(F7,F6,F8,...)if Uc and Ud==dj.BLOCK then return nil end if F5 then F5(F8)end end return dj.old(F6,...)
end))end)if not F9 then ub.SAB_NC=nil end return F9 end if y.NcHook then pcall(j.ncInstall)end pcall(function()
local uc=(type(getgenv)=="function"and getgenv())or _G if type(uc.SAB_NC)=="table"then uc.SAB_NC.h=function(Ue,Uf,...)if j.alive then pcall(j.ncRec,Ue,Uf,...)end return nil end
j.ncH=uc.SAB_NC.h end end)pcall(function()local dk=getgenv and getgenv()or _G j.robuxBlocked=0 dk.SAB_NOROBUX=dk.SAB_NOROBUX or{n=0,last=""}
if type(hookmetamethod)=="function"and type(getnamecallmethod)=="function"then local a6=dk.SAB_NOROBUX local eu=game:GetService("MarketplaceService")
local Ug={PromptGift=true,PromptLimitedSquishy=true,PromptMultMoneyGamepass=true,PromptServerLuck=true,PromptShopCrate=true,PromptTimeSkip=true,PromptDoubleOfflineEarnings=true,FinishWaxOffer=true}
pcall(function()local iI=dk.SAB_NC if type(iI)~="table"then return end iI.h=function(ud,fY,...)if not j.alive then return nil end
pcall(j.ncRec,ud,fY,...)if ud==eu and type(fY)=="string"and fY:sub(1,6)=="Prompt"then a6 .n,a6 .last=a6 .n+1,fY
return iI.BLOCK end if fY=="FireServer"or fY=="InvokeServer"then local ue,dl=pcall(function()return ud.Name end)
local mQ,Yo,Uh=...if ue and dl=="ClanRequest"and(mQ=="refresh"or(mQ=="create"and Uh=="robux"))then dl="ClanRequest "..mQ end
if ue and dl=="DiceAction"and mQ=="buy"then dl="ClanRequest refresh"end if ue and(Ug[dl]or dl=="ClanRequest refresh"or dl=="ClanRequest create")and j.alive then
a6 .n,a6 .last=a6 .n+1,dl return iI.BLOCK end end return nil end j.ncH=iI.h end)a6 .on,a6 .err=0,nil local F_=setthreadidentity or setidentity
local function iJ(uf,Ui)task.spawn(function()if F_ then pcall(F_,8)end local Uk,Ul=pcall(function()aA(eu[uf]:Connect(function(Uj,ug)
a6 .n,a6 .last=a6 .n+1,uf..(ug~=nil and(" #"..tostring(ug))or"")pcall(Ui,Uj,ug)end))end)if Uk then a6 .on=a6 .on+1 else a6 .err=uf..": "..tostring(Ul)end
end)end iJ("PromptProductPurchaseRequested",function(uh,Um)eu:SignalPromptProductPurchaseFinished(typeof(uh)=="Instance"and uh.UserId or uh,Um,false)
end)iJ("PromptGamePassPurchaseRequested",function(Un,Uo)eu:SignalPromptGamePassPurchaseFinished(Un,Uo,false)end)
iJ("PromptPurchaseRequested",function(Up,Uq)eu:SignalPromptPurchaseFinished(Up,Uq,false)end)iJ("PromptBundlePurchaseRequested",function(Ur,Us)eu:SignalPromptBundlePurchaseFinished(Ur,Us,false)end)
iJ("PromptPremiumPurchaseRequested",function()eu:SignalPromptPremiumPurchaseFinished(false)end)end local function Ga()
local Ut,Uu=pcall(function()local iK=game:GetService("CoreGui"):FindFirstChild("PurchasePromptApp")if iK and iK:IsA("ScreenGui")then
j.hidPurchaseApp=iK if iK.Enabled then iK.Enabled=false end end end)if not Ut then j.hideErr=tostring(Uu)end end
task.spawn(function()local Gb=setthreadidentity or setidentity if Gb then pcall(Gb,8)end Ga()local Gc=dk.SAB_NOROBUX.n
task.delay(20,function()if j.alive and dk.SAB_NOROBUX.err then K("ROBUX GUARD: a purchase event is not watched - "..dk.SAB_NOROBUX.err:sub(1,100))end end)
while j.alive do task.wait(5)Ga()local fZ=dk.SAB_NOROBUX if fZ and fZ.n>Gc then j.robuxBlocked,Gc=fZ.n,fZ.n K(("ROBUX PROMPT BLOCKED (%s) - %d so far"):format(fZ.last,fZ.n))
end end end)end)if mT then aA(O.Idled:Connect(function()pcall(function()mT:CaptureController()mT:ClickButton2(Vector2 .new())end)end))
end task.spawn(function()for Yp=1,90 do if not j.alive then return end if O:GetAttribute("AutoRollOn")~=nil and aG()and(j.plot or dn())then break end
task.wait(1)end task.wait(2)if y.AutoRoll then M.apply("joined")end while j.alive do task.wait(30)local mR=b7()
if mR and E.on()and not a0(mR.name)then mR=nil end if j.alive and y.AutoRoll and j.running and not M.isOn()and not mR and not al()
and not A.waiting and not A.on and not j.busy then M.apply("it was off")end end end)task.spawn(function()if not y.AutoStart then return end
j.reason,j.level="waiting for the game to load, then starting","wait"for Yq=1,120 do if not j.alive then return end
if j.running then return end j.plot=j.plot or dn()if aG()and j.plot and E.any()then e_(true,true)K("started by itself")
return end task.wait(1)end if j.alive and not j.running then K("gave up waiting to start - tap START")end end)
function j.farmLoop()j.gen=(j.gen or 0)+1 local Uv=j.gen while j.alive and j.gen==Uv do j.loopAt=H()if j.running then
local Uw,Gd=pcall(Od)if not Uw and Gd~=mU then K("LOOP ERR "..tostring(Gd))end end task.wait(0.1)end end task.spawn(function()
j.plot=dn()j.lastCollect=H()j.farmLoop()end)task.spawn(function()while j.alive do task.wait(10)if j.alive and j.loopAt and H()-j.loopAt>240 and aB.SAB_LOOPDOG~=false then
j.hangs=(j.hangs or 0)+1 K(("the farm loop hung in \"%s\" for 4 min - started again"):format(j.busyText~=""and j.busyText or"a step"))
j.busy,j.busyText=false,""task.spawn(j.farmLoop)end end end)mS("Ready. The butter button hides and shows the window.")
end local Uy,ui=xpcall(Gh,function(Ux)return tostring(Ux).."\n"..debug.traceback()end)if not Uy then pcall(function()warn("SAB "..ev.." ERROR: "..tostring(ui))end)
mS("It could not start: see the red box")pcall(function()setclipboard("SAB "..ev.." ERROR: "..tostring(ui))end)
pcall(function()local Ge=(type(getgenv)=="function"and getgenv())or _G if type(Ge.SAB_KILL)=="function"then Ge.SAB_KILL()end
for Yr,Uz in ipairs({"SABFarmGui","SABToggle"})do local Gf=O.PlayerGui:FindFirstChild(Uz)if Gf then Gf:Destroy()end
end end)pcall(function()local iL=Instance.new("ScreenGui")iL.Name="SABError"iL.ResetOnSpawn=false iL.DisplayOrder=1000
local bJ=Instance.new("TextBox")bJ.Size=UDim2 .new(0,340,0,170)bJ.Position=UDim2 .new(0,10,0,50)bJ.BackgroundColor3=Color3 .fromRGB(90,20,20)
bJ.TextColor3=Color3 .new(1,1,1)bJ.TextSize=11 bJ.TextWrapped=true bJ.ClearTextOnFocus=false bJ.TextXAlignment=Enum.TextXAlignment.Left
bJ.TextYAlignment=Enum.TextYAlignment.Top bJ.Text="SAB "..ev.." failed to start. Send this text:\n"..tostring(ui)
bJ.Parent=iL iL.Parent=O:WaitForChild("PlayerGui")end)end
