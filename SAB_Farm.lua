local eK="v45"local uH=game:GetService("Players")local O=uH.LocalPlayer or uH.PlayerAdded:Wait()local function m3(GB)
pcall(function()game:GetService("StarterGui"):SetCore("SendNotification",{Title="Churn "..eK,Text=GB,Duration=6})
end)end m3("Starting")local function GC()local aq=game:GetService("ReplicatedStorage")local aw=game:GetService("Workspace")
local m4=game:GetService("UserInputService")local aB=(type(getgenv)=="function"and getgenv())or _G if type(aB.SAB_KILL)=="function"then pcall(aB.SAB_KILL)end
local H=(type(tick)=="function")and tick or os.clock local m5=(function()local GD,GE=pcall(function()return game:GetService("VirtualUser")end)return GD and GE or nil end)()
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
ours=false,byYou=false,openedAt=0,win=nil}local D,J,o,F,N,P,Q={},{},{},{},{},{},{}local E,ad={},{}local m6={}
local m7,gd,ge,gf={},{},{},{}local function aA(uI)m7[#m7+1]=uI return uI end local function ar(GF)task.wait(GF)
if not j.alive then error(m6,0)end end local function K(iW)iW=os.date("%H:%M:%S").." "..tostring(iW)table.insert(gd,1,iW)
if#gd>6 then table.remove(gd)end j.logN=(j.logN or 0)+1 ge[#ge+1]=iW if#ge>80 then table.remove(ge,1)end end local function b7(uJ)
if type(uJ)~="string"then return""end return(uJ:lower():gsub("[^%w]",""))end local function ab(GG)local uK=b7(GG)
local m8=uK:gsub("butter$","")if m8==""then m8=uK end return m8 end local function a3(m9)if type(m9)~="string"then return false end
local m_=ab(m9)if m_==""then return false end if E.isLimited and E.isLimited(m9)then return E.limitedHere()end
if E.want then return E.want(m_)end return y.Targets[m_]==true end local function GH(gg)gg=gg:lower()return gg:find("squishy",1,true)~=nil or gg:match("butter$")~=nil or gg:match("butter[^%a]")~=nil
end local eL={"","K","M","B","T","Qa","Qi","Sx","Sp","Oc","No","Dc"}local function aS(gh)if type(gh)~="number"then return"?"end
local iX=1 while math.abs(gh)>=1000 and iX<#eL do gh=gh/1000 iX=iX+1 end local GI=string.format("%.2f",gh):gsub("%.?0+$","")
return GI..eL[iX]end local function GJ(uL)if type(uL)~="string"then return nil end local GK,gi=uL:gsub(",",""):match("([%d%.]+)%s*(%a*)")
local na=tonumber(GK)if not na then return nil end if gi==""then return na end local GL={qd="qa",qn="qi"}gi=GL[gi:lower()]or gi
for GM,GN in ipairs(eL)do if GN:lower()==gi:lower()then return na*1000^(GM-1)end end return nil end local function bw()
local nb=O:FindFirstChild("MoneyValue")if nb and type(nb.Value)=="number"then return nb.Value end local uM=O:GetAttribute("BoardValueMoney")
if type(uM)=="number"then return uM end local uN=O:FindFirstChild("leaderstats")if uN then for U9,GO in ipairs({"Cash","Money","Coins"})do
local nc=uN:FindFirstChild(GO)if nc and type(nc.Value)=="number"then return nc.Value end end end end local function iY(GP)
local nd=GP:GetFullName()if j.plot then local ne=j.plot:GetFullName()if nd:sub(1,#ne)==ne then return nd:sub(#ne+2)end
end return nd end local function aH()local iZ=O.Character if iZ and iZ:FindFirstChild("HumanoidRootPart")then
local uO=iZ:FindFirstChildOfClass("Humanoid")if uO and uO.Health>0 then return iZ end end end local function dz()
local nf=aw:FindFirstChild("Plots")if not nf then return nil end local function uP(GQ)local uQ=GQ:FindFirstChild("Plate")
return uQ~=nil and uQ:FindFirstChild("EditStackAttachment",true)~=nil end local uR=O:GetAttribute("PlotNumber")
if uR~=nil then local ng=nf:FindFirstChild(tostring(uR))if ng and uP(ng)then return ng end end for U_,uS in ipairs(nf:GetChildren())do
if uP(uS)then return uS end end end local function gj(uT)local cF=uT and uT.Parent for Va=1,6 do if not cF then return nil end
if cF:IsA("BasePart")then return cF end if cF:IsA("Model")then return cF.PrimaryPart or cF:FindFirstChildWhichIsA("BasePart",true)end
cF=cF.Parent end end local function uU(uV)local nh=uV.Parent if nh and nh:IsA("Attachment")then return nh.WorldPosition end
local uW=gj(uV)return uW and uW.Position end local function uX()local eM=j.plot and j.plot:FindFirstChild("Plate")
if not eM then return nil end if eM:IsA("BasePart")then return eM.Position end if eM:IsA("Model")then return eM:GetPivot().Position end
local uY=eM:FindFirstChildWhichIsA("BasePart",true)return uY and uY.Position end local function uZ()local ni={}
local u0=j.plot and j.plot:FindFirstChild("WaxStations")if u0 then for Vb,GR in ipairs(u0:GetChildren())do local u1=GR:FindFirstChild("SquishyPlaceHolder")
local nj=u1 and u1:FindFirstChild("PlacePrompt")if nj and nj:IsA("ProximityPrompt")then ni[#ni+1]=nj end end end
return ni end local function gk()local u2,nk=uZ(),0 for Vc,GS in ipairs(u2)do if GS.Enabled then nk=nk+1 end end
local nl=#u2 local nm=O:GetAttribute("WaxStations")if type(nm)=="number"and nm>nl then nl=nm end return nk,nl
end local function GT()local u3=aH()local u4=u3 and u3 .HumanoidRootPart.Position local nn,u5 for Vd,no in ipairs(uZ())do
if no.Enabled then local u6=uU(no)local u7=(u6 and u4)and(u6-u4).Magnitude or 1e9 if not nn or u7<u5 then nn,u5=no,u7 end
end end return nn end local function i0()local i1=j.plot and j.plot:FindFirstChild("RolledSquishyPlaceHolder")
if not i1 then return nil end local u8=i1:FindFirstChild("BuyPromptAttachment")local i2=(u8 and u8:FindFirstChild("BuyPrompt"))or i1:FindFirstChild("BuyPrompt",true)
if i2 and i2:IsA("ProximityPrompt")and i2:IsDescendantOf(i1)then return i2 end end local u9={"Common","Rare","Epic","Legendary","Mythic","Celestial","Divine","Dream","Sugar Rush","Picnic"}
local GU={["Sugar Rush"]={"CherryButter","StrawberryCrepeButter","CreamPuffButter","CheesecakeButter","TiramisuButter"},
["Picnic"]={"CantaloupeButter","CinnamonRollButter","StrawberryShortcakeButter","BreakfastButter","ApplePieButter"},
}local ay={order={},price={},dirty=false}local W={seen={},at=0,boxes={},built=0}local ac={rar={},pretty={},members={},rarOrder={},n=0,at=0}
local np="SAB_order.txt"local function i3()if not ay.dirty or type(writefile)~="function"then return end local a9={}
for GV,GW in pairs(ay.price)do a9[#a9+1]="P|"..GV.."|"..string.format("%.0f",GW)end for GX,GY in pairs(ay.order)do a9[#a9+1]="O|"..GX.."|"..table.concat(GY,",")end
if A.learned and A.enc then a9[#a9+1]="M|mode|"..tostring(A.learned.mode or"")for GZ,i4 in ipairs(A.learned.seq)do
local u_={}for va=1,i4 .n do u_[va]=A.enc(i4 .args[va])end a9[#a9+1]=("A|%d|%s|%d|%s"):format(GZ,i4 .m,i4 .n,table.concat(u_,";"))
end end local function nq(G0,G1,i5)local vb={}for vc=1,i5 .n do vb[vc]=A.enc(i5 .args[vc])end a9[#a9+1]=("R|%d|%s|%s|%d|%s"):format(G1,G0,i5 .m,i5 .n,table.concat(vb,";"))
end if A.enc then for G2,G3 in ipairs(M.rec.rules)do nq("rules",G2,G3)end if M.rec.on then nq("on",0,M.rec.on)end
if M.rec.off then nq("off",0,M.rec.off)end end for Ve,gl in pairs(W.seen)do a9[#a9+1]=("K|%s|%s|%s|%s"):format(gl.name,gl.title or"",gl.rar or"",gl.price and string.format("%.0f",gl.price)or"")
end if pcall(writefile,np,table.concat(a9,"\n"))then ay.dirty=false end end local function G4()if type(isfile)~="function"or type(readfile)~="function"then return end
local G5,G6=pcall(isfile,np)if not(G5 and G6)then return end local G7,vd=pcall(readfile,np)if not(G7 and type(vd)=="string")then return end
for G8 in vd:gmatch("[^\n]+")do local eN,eO,b8=G8:match("^(%a)|([^|]+)|(.*)$")if eN=="P"then ay.price[eO]=tonumber(b8)
elseif eN=="M"then A.loadMode=(b8~=""and b8~="nil")and b8 or nil elseif eN=="A"and A.dec then local ve=tonumber(eO)
local vf,i6,G9=b8:match("^([^|]+)|(%d+)|(.*)$")if ve and vf then i6=tonumber(i6)local vg,i7={},0 for G_ in(G9 ..";"):gmatch("([^;]*);")do
i7=i7+1 if i7<=i6 then vg[i7]=A.dec(G_)end end A.loadSeq=A.loadSeq or{}A.loadSeq[ve]={m=vf,n=i6,args=vg}end elseif eN=="R"and A.dec then
local vi=tonumber(eO)local i8,Ha,i9,Hb=b8:match("^([^|]+)|([^|]+)|(%d+)|(.*)$")if vi and i8 then i9=tonumber(i9)
local vj,i_={},0 for Hc in(Hb..";"):gmatch("([^;]*);")do i_=i_+1 if i_<=i9 then vj[i_]=A.dec(Hc)end end local nr={m=Ha,n=i9,args=vj}
if i8=="rules"then M.rec.rules[vi]=nr elseif i8=="on"then M.rec.on=nr elseif i8=="off"then M.rec.off=nr end end
elseif eN=="K"then local vk,vl,Hd=b8:match("^([^|]*)|([^|]*)|(.*)$")W.seen[W.key(eO)]={name=eO,title=vk~=""and vk or nil,
rar=vl~=""and vl or nil,price=tonumber(Hd)}elseif eN=="O"and b8~=""then local ja={}for He in b8:gmatch("[^,]+")do ja[#ja+1]=He end
if#ja>0 then ay.order[eO]=ja end end end end local function Hf(jb)if type(jb)~="table"then return end local dA,vm=jb.rarity,jb.contents
if type(dA)~="string"or dA==""or type(vm)~="table"then return end local gm={}for Vf,jc in ipairs(vm)do if type(jc)=="table"and type(jc.butter)=="string"then
gm[#gm+1]={n=jc.butter,ch=tonumber(jc.chance)or 0}end end if#gm==0 then return end table.sort(gm,function(Hg,Hh)return Hg.ch>Hh.ch end)
local gn,gp={},false for Hi,Hj in ipairs(gm)do gn[Hi]=Hj.n end local ns=ay.order[dA]if not ns or#ns~=#gn then gp=true end
if not gp then for vn=1,#gn do if ns[vn]~=gn[vn]then gp=true break end end end ay.order[dA]=gn local nt=tonumber(jb.price)
if nt and ay.price[dA]~=nt then ay.price[dA]=nt gp=true end if gp then ay.dirty=true ac.at=0 K("learned the "..dA.." order from its crate")
end end local function eP(Hk,Hl)local Hm=Hk:FindFirstChild(Hl,true)local Hn,nu=pcall(function()return Hm.Text end)
return(Hn and type(nu)=="string"and nu~="")and nu or nil end local function ax(vo)return ac.pretty[vo]or vo end
W.base={{"SnackCrate","Snack Crate","Common"},{"BerryCrate","Berry Crate","Rare"},{"BakeryCrate","Bakery Crate","Epic"},{"GourmetCrate","Gourmet Crate","Legendary"},
{"RoyalCrate","Royal Crate","Mythic"},{"CelestialCrate","Celestial Crate","Celestial"},{"DivineCrate","Divine Crate","Divine"},{"DreamCrate","Dream Crate","Dream"},
{"SugarRushCrate","Sugar Rush Crate","Sugar Rush"},{"PicnicCrate","Picnic Crate","Picnic"}}function W.key(Ho)return b7(Ho or"")end
function W.learn(b9)if type(b9)~="table"or type(b9 .name)~="string"then return end local nv=W.key(b9 .name)local b_=W.seen[nv]or{}
local Hp=(W.seen[nv]==nil)or(tonumber(b9 .price)and b_.price~=tonumber(b9 .price))b_.name,b_.title=b9 .name,b9 .title or b_.title
b_.rar,b_.price=b9 .rarity or b_.rar,tonumber(b9 .price)or b_.price W.seen[nv]=b_ if Hp then W.at,ay.dirty=H(),true end
end function W.wanted(vp)if vp==nil then return false end local nw=W.key(vp)return y.CrateTicks[nw]==true or(y.BestCrate and E.bestCrate~=nil and(nw==E.bestCrate or nw==E.bestCrateTitle))
end function W.list()local eQ={}for Hq,jd in ipairs(W.base)do eQ[W.key(jd[1])]={name=jd[1],title=jd[2],rar=jd[3],i=Hq}end
for Vg,gq in ipairs(ac.rarOrder)do local vq=false for Vh,Hr in pairs(eQ)do if Hr.rar==gq then vq=true break end end
if not vq and gq~="?"then local vr=gq:gsub("[^%w]","").."Crate"eQ[W.key(vr)]={name=vr,title=gq.." Crate",rar=gq,i=50,guess=true}
end end for vs,je in pairs(W.seen)do local bO=eQ[vs]or{i=100}bO.name,bO.title,bO.rar=je.name or bO.name,je.title or bO.title,je.rar or bO.rar
bO.price,bO.guess=je.price or bO.price,nil eQ[vs]=bO end local gr,jf={},{}for Hs,Ht in ipairs(u9)do gr[Ht]=Hs end
for Hu,vt in ipairs(ac.rarOrder)do gr[vt]=gr[vt]or(20+Hu)end for Hv,gs in pairs(eQ)do gs.k=Hv gs.price=gs.price or ay.price[gs.rar or""]
jf[#jf+1]=gs end table.sort(jf,function(dB,dC)if dB.price and dC.price and dB.price~=dC.price then return dB.price<dC.price end
local vu,vv=gr[dB.rar or""]or 99,gr[dC.rar or""]or 99 if vu~=vv then return vu<vv end if(dB.i or 100)~=(dC.i or 100)then return(dB.i or 100)<(dC.i or 100)end
return dB.k<dC.k end)return jf end local function Hw()local vx=aq:FindFirstChild("Assets")local vy=vx and vx:FindFirstChild("Squishies")
if not vy then return false end local nx,vz,eR={},{},{}local jg=0 for Vi,jh in ipairs(vy:GetChildren())do local gt=ab(jh.Name)
if gt~=""and not nx[gt]then local ji=eP(jh,"RarityText")or"?"nx[gt]=ji vz[gt]=eP(jh,"NameText")or jh.Name eR[ji]=eR[ji]or{}
table.insert(eR[ji],gt)jg=jg+1 end end if jg==0 then return false end for vA,Hx in pairs(eR)do local vB=ay.order[vA]or GU[vA]
local ny={}if vB then for Hy,Hz in ipairs(vB)do ny[ab(Hz)]=Hy end end table.sort(Hx,function(vC,vD)local nz,nA=ny[vC],ny[vD]
if nz and nA then return nz<nA end if nz then return true end if nA then return false end return ax(vC)<ax(vD)
end)end local nB={}for HA,HB in ipairs(u9)do nB[HB]=HA end local jj,dD={},{}for HC in pairs(eR)do jj[#jj+1]=HC end
pcall(function()for HD,HE in ipairs(require(aq.Modules.SquishyRNG).Keys)do dD[HE]=HD end end)table.sort(jj,function(eS,eT)
if dD[eS]and dD[eT]and dD[eS]~=dD[eT]then return dD[eS]<dD[eT]end local nC,nD=ay.price[eS],ay.price[eT]if nC and nD and nC~=nD then return nC<nD end
local nE,nF=nB[eS],nB[eT]if nE and nF then return nE<nF end if nE then return true end if nF then return false end
return eS<eT end)ac.rar,ac.pretty,ac.members,ac.rarOrder,ac.n,ac.at=nx,vz,eR,jj,jg,H()return true end local function gu()
if ac.at==0 or(H()-ac.at)>120 then pcall(Hw)end return ac.n>0 end local function HF(HG)local vE=ab(HG)return ac.rar[vE]or(am.name and ab(am.name)==vE and am.rar)or"?"
end local function HH()local jk={}local HI=((y.Best or 0)>0 and next(E.best or{}))and E.best or y.Targets for HJ,HK in pairs(HI)do if HK then jk[#jk+1]=ax(HJ)end end
table.sort(jk)return jk end local aD={dir="SAB",cfg="SAB/configs",auto="SAB/autoload_"..O.Name..".txt",autoOld="SAB/autoload.txt",
exec="autoexec/SAB_autoload.lua"}local function vF()return type(writefile)=="function"and type(readfile)=="function"and type(isfile)=="function"end
local function jl(vG)if type(makefolder)~="function"then return end local HL,HM=pcall(isfolder,vG)if not(HL and HM)then pcall(makefolder,vG)end
end local function eU(vH)if type(isfile)~="function"or type(readfile)~="function"then return nil end local HN,HO=pcall(isfile,vH)
if not(HN and HO)then return nil end local HP,HQ=pcall(readfile,vH)return HP and HQ or nil end local function jm(HR,HT)
if type(writefile)~="function"then return false end return(pcall(writefile,HR,HT))end local function vI(HU)local gv={}
if type(listfiles)~="function"then return gv end local HV,vJ=pcall(listfiles,HU)if not HV or type(vJ)~="table"then return gv end
for Vj,HW in ipairs(vJ)do gv[#gv+1]=tostring(HW)end return gv end local function vK()local jn={}for Vk,HY in ipairs(vI(aD.cfg))do
local vL=HY:match("([^/\\]+)%.txt$")if vL then jn[#jn+1]=vL end end table.sort(jn)return jn end local function HZ()
local ak={"V|1"}ak[#ak+1]="N|Every|"..tostring(y.Every)ak[#ak+1]="N|GlazeLead|"..tostring(y.GlazeLead)ak[#ak+1]="N|FpsCap|"..tostring(y.FpsCap)
ak[#ak+1]="N|MemLimit|"..tostring(y.MemLimit)ak[#ak+1]="N|Best|"..tostring(y.Best or 0)for Vl,vM in ipairs({"TeamNormal","TeamFull","TeamGlaze","TeamWax"})do ak[#ak+1]="S|"..vM.."|"..y[vM]end
do local jo={}for H0,jp in pairs(y.Pets)do local vN=(jp.b and"b"or"")..(jp.g and"g"or"")..(jp.w and"w"or"")..(tonumber(jp.f)==-1 and"k"or"")
if vN~=""then jo[#jo+1]=H0 .."|"..vN end end table.sort(jo)ak[#ak+1]="P|-"for Vm,H1 in ipairs(jo)do ak[#ak+1]="P|"..H1 end
end for Vn,vO in ipairs({"Collect","SellJunk","Crates","Rejoin","AutoStart","AutoRoll","PetBuy","PetWish","Teams","Lite","HideHud","NoRender","AutoFuse","AutoBuild","Help","HelpGuild","GuildXpBuy","Campfire","Ghost","GhostHelps","Quests","HideBases","HideMine","AutoIndex","BestCrate","Shower","Calm","SnapGlaze"})do
ak[#ak+1]="B|"..vO.."|"..(y[vO]and"1"or"0")end local nG=O:GetAttribute("AutoRollRules")if type(nG)=="string"and nG~=""then y.ARrules,y.ARstop=nG,tostring(O:GetAttribute("AutoRollStop")or"")end
if y.ARrules~=""then ak[#ak+1]="S|rules|"..y.ARrules ak[#ak+1]="S|stop|"..y.ARstop end ak[#ak+1]="S|WinSize|"..j.winSize
if j.winPos then ak[#ak+1]=("W|%d|%d"):format(j.winPos[1],j.winPos[2])end if j.togPos then ak[#ak+1]=("G|%d|%d"):format(j.togPos[1],j.togPos[2])end
for Vo,nH in ipairs({{"T",y.Targets},{"K",y.CrateTicks}})do local jq={}for H2,H3 in pairs(nH[2])do if H3 then jq[#jq+1]=H2 end end
table.sort(jq)ak[#ak+1]=nH[1].."|-"for Vp,H4 in ipairs(jq)do ak[#ak+1]=nH[1].."|"..H4 end end return table.concat(ak,"\n")
end local function H5(jr)if type(jr)~="string"or jr==""then return false end local vP,vQ,vR,vS,gw={},false,{},false,nil
local vT=not jr:find("S|WinSize|",1,true)for H6 in jr:gmatch("[^\n]+")do local a4,ao,aE=H6:match("^(%a)|([^|]*)|?(.*)$")
if a4=="N"and ao=="Every"then local nI=tonumber(aE)if nI and nI>=1 then y.Every=math.floor(nI)end elseif a4=="N"and(ao=="FpsCap"or ao=="MemLimit")then
local nJ=tonumber(aE)if nJ and nJ>=0 then y[ao]=math.floor(nJ)end elseif a4=="N"and ao=="Best"then local js=tonumber(aE)
if js and js>=0 and js<=4 then y.Best=math.floor(js)end elseif a4=="N"and ao=="GlazeLead"then local jt=tonumber(aE)
if jt and jt>=5 and jt<=600 then y.GlazeLead=math.floor(jt)end elseif a4=="S"and(ao=="TeamNormal"or ao=="TeamFull"or ao=="TeamGlaze"or ao=="TeamWax")then
y[ao]=aE elseif a4=="P"and ao~=""then if not gw then gw={}end if ao~="-"and aE~=""then gw[ao]={b=aE:find("b",1,true)and true or nil,g=aE:find("g",1,true)and true or nil,
w=aE:find("w",1,true)and true or nil,f=aE:find("k",1,true)and-1 or nil}end elseif a4=="B"then if y[ao]~=nil then y[ao]=(aE=="1")end
elseif a4=="S"and ao=="WinSize"then if aE=="Compact"or aE=="Normal"or aE=="Large"then j.winSize=aE end elseif a4=="S"and ao=="rules"then
y.ARrules=aE elseif a4=="S"and ao=="stop"then y.ARstop=aE elseif a4=="W"and not vT then j.winPos={tonumber(ao)or 10,tonumber(aE)or 44}
elseif a4=="G"and not vT then j.togPos={tonumber(ao)or 10,tonumber(aE)or 300}elseif a4=="T"and ao~=""then if ao~="-"then vP[ao]=true end
vQ=true elseif a4=="K"and ao~=""then if ao~="-"then vR[ao]=true end vS=true end end if vQ then y.Targets=vP end
if vS then y.CrateTicks=vR end if gw then y.Pets=gw end return true end local function eV(eW)if not vF()then return false,"this executor cannot write files"end
eW=(eW or"default"):gsub("[^%w_%- ]",""):gsub("^%s+",""):gsub("%s+$","")if eW==""then return false,"give the config a name"end
jl(aD.dir)jl(aD.cfg)if not jm(aD.cfg.."/"..eW..".txt",HZ())then return false,"could not write the file"end j.config=eW
return true,eW end local function nK(ju)local vU=eU(aD.cfg.."/"..ju..".txt")if not vU then return false,"no config called "..tostring(ju)end
if not H5(vU)then return false,"that config looks empty"end j.config=ju return true,ju end local function nL(vV)
jl(aD.dir)jm(aD.auto,vV or"")j.autoload=vV end local function H7()if j.selfPath then return j.selfPath end local jv
for Vq,H8 in ipairs({"","scripts","Scripts","Delta","Delta/Scripts",aD.dir})do for Vr,vW in ipairs(vI(H8))do local nM=vW:lower()
if nM:sub(-4)==".lua"and(nM:find("sab_farm",1,true)or nM:find("sab farm",1,true))then jv=jv or vW end end end
j.selfPath=jv return jv end aD.stub=[[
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
local function H9()if not vF()then return false,"this executor cannot write files"end jl("autoexec")if not jm(aD.exec,aD.stub)then return false,"could not write to the autoexec folder"end
return true,"it loads the newest version from GitHub on every join"end local jw=(function()local H_,Ia=pcall(function()return game:GetService("TeleportService")end)return H_ and Ia or nil end)()
local function vX()if type(queueonteleport)~="function"and type(queue_on_teleport)~="function"then return false end
local Ib=queueonteleport or queue_on_teleport return(pcall(Ib,aD.stub))end local function gx(Ic)if j.rejoining then return end
j.rejoining=true K("REJOIN ("..Ic..")")pcall(i3)if j.autoload then pcall(eV,j.autoload)end local Ie=vX()K(Ie and"queued the script for the new server"or"this executor cannot queue scripts - set up autoexec for a clean restart")
task.spawn(function()for Vs=1,30 do if not jw then break end pcall(function()jw:Teleport(game.PlaceId,O)end)task.wait(10)
end end)end local function If()local Ig,vY=pcall(function()return game:GetService("GuiService")end)if Ig and vY then
pcall(function()aA(vY.ErrorMessageChanged:Connect(function()if y.Rejoin then gx("roblox error message")end end))
end)end pcall(function()local vZ=game:GetService("CoreGui")local v0=vZ and vZ:WaitForChild("RobloxPromptGui",15)
local v1=v0 and v0:WaitForChild("promptOverlay",15)if v1 then aA(v1 .ChildAdded:Connect(function(Ih)if y.Rejoin and tostring(Ih.Name):lower():find("errorprompt",1,true)then gx("disconnect prompt")end
end))end end)if jw then pcall(function()aA(jw.TeleportInitFailed:Connect(function()j.rejoining=false if y.Rejoin then task.delay(5,function()gx("teleport retry")end)end
end))end)end end local function v2(Ii)local v3=j.plot and j.plot:FindFirstChild(Ii)if not v3 then return nil,false end
for Vt,nN in ipairs(v3:GetChildren())do if nN:IsA("Model")or nN:IsA("BasePart")then return nN,true end end return nil,true
end local function ca()local cG=v2("RolledSquishy")if not cG then return nil end return{model=cG,name=cG.Name,pretty=eP(cG,"NameText")or ax(ab(cG.Name)),
rar=eP(cG,"RarityText")or HF(cG.Name),price=eP(cG,"PriceText")}end local function v4(nO)return type(nO)=="string"and(ac.rar[ab(nO)]~=nil or GH(nO))
end local function al()local nP=v2("SquishyEquipped")if nP then j.carrySrc,A.heldAt="model",H()return nP.Name,nP end
local v5=O.Character if v5 then for Vu,gy in ipairs(v5:GetDescendants())do if(gy:IsA("Model")or gy:IsA("Tool"))and v4(gy.Name)then
j.carrySrc,A.heldAt="character",H()return gy.Name,gy end end end local jx=O:GetAttribute("SquishyEquipped")if type(jx)=="string"and jx~=""and v4(jx)and H()>=(j.carryBlind or 0)then
j.carrySrc="attribute"return jx,nil end j.carrySrc=nil end local function Vv()local Vw,Ij=al()return Ij end local function cH()
local gz=ca()local jy=gz and GJ(gz.price)local jz=bw()if jy and jz and jz<jy then return jz,jy end if gz and type(gz.price)=="string"and gz.price:find("%d")and not jy then return jz or 0,math.huge end
end local function dE(Ik)gf[#gf+1]=os.date("%H:%M:%S").." "..Ik if#gf>40 then table.remove(gf,1)end end local function Il(dF,jA)
if type(dF)~="string"then return end dE(("Roll(%s,%s)"):format(dF,tostring(jA)))if dF:lower():find("crate",1,true)then
A.rolled,A.rolledAt=dF,H()return end am.seq=am.seq+1 am.name,am.at=dF,H()am.rar=type(jA)=="string"and jA or nil
j.rolls=j.rolls+1 if a3(dF)then K(("ROLL %s [%s] = TARGET"):format(dF,tostring(jA)))end end local function Im(dG)
if type(dG)~="table"then return end local jB=dG.butter or dG.itemName if type(jB)~="string"then return end j.gifts=j.gifts+1
am.gift,am.giftAt=jB,H()if type(dG.giftId)=="string"then local v6=aq:FindFirstChild("Remotes")local v7=v6 and v6:FindFirstChild("GiftThanks")
if v7 then pcall(function()v7:FireServer(dG.giftId)end)end end dE("Gift("..jB.." from "..tostring(dG.fromName)..")")
K(("GIFT from %s: %s - it will not be waxed"):format(tostring(dG.fromName),jB))end local function In()local v8=aq:WaitForChild("Remotes",30)
if not j.alive then return end if not v8 then K("Remotes folder missing - no roll events")return end aA(O:GetAttributeChangedSignal("SquishyEquipped"):Connect(function()
local v9=O:GetAttribute("SquishyEquipped")if type(v9)=="string"and v9~=""then A.heldAt=H()end end))local It={
SquishyRollAnimation=Il,InitSquishy=function(v_)am.init,am.initAt=tostring(v_),H()dE("Init("..tostring(v_)..")")end,
CrateUpdate=function(eX,wa)pcall(Hf,eX)pcall(W.learn,eX)if type(eX)=="table"then local Io=wa==true or(A.rolled~=nil and H()-A.rolledAt<15)or A.waiting
if not Io then return end local Ip=not A.waiting local Iq=A.on A.waiting,A.data,A.at=true,eX,H()A.on=(wa==true)
A.title=tostring(eX.title or eX.name or"crate")if A.on and not Iq then A.openedAt,A.byYou=H(),not A.ours if A.onShow then task.spawn(A.onShow)end
end if A.on then dE("CrateWindow open("..A.title..")")elseif Ip then dE("Crate waiting("..A.title..")")K(A.title.." is waiting on your stand")
end else if A.waiting then dE("Crate gone")end A.on,A.waiting,A.data,A.prompt=false,false,nil,nil local Ir=A.byYou
A.summonFails,A.ours,A.byYou=0,false,false if A.onGone then task.spawn(A.onGone,Ir)end if A.classify then local Is=H()
task.spawn(function()pcall(A.classify,Is)end)end end end,GiftReceived=Im,}for jC,Iu in pairs(It)do local nQ=v8:FindFirstChild(jC)
if nQ and nQ:IsA("RemoteEvent")then aA(nQ.OnClientEvent:Connect(Iu))elseif jC~="CrateUpdate"and jC~="GiftReceived"then K("remote "..jC.." missing")end
end end local function nR()local dH=ca()if dH then if a3(dH.name)then return{state="match",shown=dH.pretty,src="pad",info=dH}
end return{state="skip",info=dH,level="idle",text=("on pad: %s [%s] - not ticked"):format(dH.pretty,tostring(dH.rar))}
end if am.name and(H()-am.at)<4 then if a3(am.name)then return{state="match",shown=ax(ab(am.name)),src="roll event"}
end return{state="skip",level="idle",text=("rolled %s [%s] - not ticked"):format(ax(ab(am.name)),tostring(am.rar))}
end return{state="none",level="wait",text="no result on pad (auto-roll running)"}end local function jD(Iv,Iw,Ix,Iy)
local jE=RaycastParams.new()jE.FilterType=Enum.RaycastFilterType.Exclude local nS={O.Character}for Vx,Iz in ipairs(Iy or{})do nS[#nS+1]=Iz end
jE.FilterDescendantsInstances=nS pcall(function()jE.RespectCanCollide=true end)local wb=aw:Raycast(Vector3 .new(Iv,Iw+4,Ix),Vector3 .new(0,-30,0),jE)
return wb and wb.Position or nil end local function eY(wc)local wd=wc:FindFirstChildOfClass("Humanoid")return((wd and wd.HipHeight)or 2)+wc.HumanoidRootPart.Size.Y/2+0.2
end local function nT(IA,IB)local nU=IA:FindFirstChildOfClass("Humanoid")local IC=H()while H()-IC<IB do if nU and(nU.FloorMaterial~=Enum.Material.Air or nU.SeatPart)then return true end
ar(0.05)end return false end local function a5(ID,nV,nW)local we=ID.HumanoidRootPart we.AssemblyLinearVelocity=Vector3 .new(0,0,0)
we.CFrame=nW and CFrame.new(nV,Vector3 .new(nW.X,nV.Y,nW.Z))or CFrame.new(nV)end local function dI(cb,wf)local dJ=aH()
if not dJ or not cb then return false end local cI=cb.Position local jF=math.clamp(math.max(cb.Size.X,cb.Size.Z)/2+2.2,3,7)
local wg=(wf and wf.MaxActivationDistance)or 10 if jF>wg-2 then jF=math.max(2.5,wg-2)end local gA={}local function dK(gB)
gB=Vector3 .new(gB.X,0,gB.Z)if gB.Magnitude>0.05 then gA[#gA+1]=gB.Unit end end local wh=uX()if wh then dK(wh-cI)end
dK(cb.CFrame.LookVector)dK(-cb.CFrame.LookVector)dK(cb.CFrame.RightVector)dK(-cb.CFrame.RightVector)dK(dJ.HumanoidRootPart.Position-cI)
if#gA==0 then dK(Vector3 .new(0,0,1))end local IE,jG=eY(dJ),false for Vy,IF in ipairs(gA)do local jH=cI+IF*jF
local nX=jD(jH.X,cI.Y,jH.Z,{cb})if nX and math.abs(nX.Y-cI.Y)<14 then a5(dJ,Vector3 .new(jH.X,nX.Y+IE,jH.Z),cI)
if nT(dJ,0.7)then jG=true break end end end if not jG then a5(dJ,cI+gA[1]*jF+Vector3 .new(0,3,0),cI)jG=nT(dJ,1)
end ar(0.12)return jG end local function wi(gC)if not gC.Parent or not gC.Enabled then return false end pcall(function()gC:InputHoldBegin()end)
ar(math.max(gC.HoldDuration,0)+0.08)pcall(function()gC:InputHoldEnd()end)return true end local function aF(wj,IG)
local IH=H()while H()-IH<IG do if wj()then return true end ar(0.05)end return wj()end local function gD(eZ,II,wk,IJ)
local IK=j.zapFirst and{"zap","hold"}or{"hold","zap"}for IL,nY in ipairs(IK)do if IL==2 and(IJ or not(eZ.Parent and eZ.Enabled and(not wk or wk())))then break end
local nZ if nY=="hold"then nZ=wi(eZ)else nZ=type(fireproximityprompt)=="function"and eZ.Parent~=nil and eZ.Enabled and pcall(fireproximityprompt,eZ)end
if nZ and aF(II,1.2)then j.zapFirst=(nY=="zap")return true,nY end end return false end local function wl(n0)local cJ=i0()
if not cJ or not cJ.Enabled then K("buy: nothing on the pad")return false end do local wm,wn=cH()if wm then j.cashFails=(j.cashFails or 0)+1
j.noCashUntil=H()+math.min(8*2^(j.cashFails-1),60)K(("not buying: have $%s, price %s"):format(aS(wm),wn==math.huge and"unreadable"or("$"..aS(wn))))
return false end end local n1=gj(cJ)if not n1 then K("buy: pad part missing")return false end j.lastBuyAt=H()
local IM,wo=am.seq,bw()local wp=aH()local IN=wp and(wp.HumanoidRootPart.Position-n1 .Position).Magnitude>12 dI(n1,cJ)
if IN then ar(0.4)end if not cJ.Enabled then K("buy aborted: pad emptied")return false end local e0=nR()if not n0 and e0 .state~="match"then
K("buy aborted: "..(e0 .text or"pad changed"))j.matchSince=nil return false end local n2=e0 .info and e0 .info.name or(e0 .state=="match"and am.name)or nil
local function IO()return cJ.Enabled and al()==nil and(n0 or nR().state=="match")end local IP,IQ=gD(cJ,function()
return al()~=nil or((not cJ.Enabled)and(n0 or am.seq==IM))end,IO,cH()~=nil)if IP then aF(function()return al()~=nil end,0.8)
local gE=al()local wq=bw()j.holding,j.bought,j.cashFails,j.buyMiss=true,j.bought+1,0,0 j.matchSince=nil am.name,am.rar,am.at=nil,nil,H()
K(("BOUGHT %s%s via %s"):format(gE and ax(ab(gE))or(e0 .shown or"?"),(wo and wq)and(" for $"..aS(wo-wq))or"",IQ))
if gE and n2 and ab(gE)~=ab(n2)then K(("note: picked up %s, not %s"):format(gE,n2))end return true end local jI=ca()
if cH()then j.cashFails=j.cashFails+1 j.noCashUntil=H()+math.min(8*2^(j.cashFails-1),60)K(("BUY REFUSED: cash short - have $%s, price %s"):format(aS(bw()),(jI and jI.price)or"?"))
else j.buyMiss=(j.buyMiss or 0)+1 j.noCashUntil=H()+(j.buyMiss<=3 and 1 or 6)K(("buy did not go through (%s, try %d) - again in %ds"):format(jI and jI.price or"?",j.buyMiss,j.buyMiss<=3 and 1 or 6))
end return false end local function wr()local gF=al()if not gF then j.holding=false K("place: hands are empty")
return false end if not a3(gF)then K(("REFUSED TO WAX %s - it is not ticked"):format(ax(ab(gF))))return false
end for Vz=1,y.PlaceTries do local cK=GT()if not cK then K("place: no free station")break end local ws=gj(cK)
if ws then dI(ws,cK)local wt=al()if not wt then j.holding=false K("place: hands emptied on the way")return false end
if not a3(wt)then K("place: what I carry changed, not waxing it")return false end if cK.Enabled then local IR,IS=gD(cK,function()return not cK.Enabled end,function()return cK.Enabled end)
if IR then j.holding,j.placed,j.placeFails=false,j.placed+1,0 j.carryBlind,j.attrStale=H()+2.5,0 am.name,am.rar,am.at=nil,nil,H()
K(("WAXED %s #%d at %s via %s"):format(ax(ab(gF)),j.placed,cK.Parent.Parent.Name,IS))if E.placed then pcall(E.placed,gF)end
return true end end end ar(0.25)end j.placeFails=j.placeFails+1 if al()==nil then j.holding=false end K("PLACE FAILED ("..j.placeFails..")")
if j.placeFails>=2 then j.capHit,j.running,j.capAt=true,false,H()j.capMsg=("STOPPED: waxing %s failed twice with free stations (plate full at 100?)"):format(
tostring(al()))K(j.capMsg)end return false end function J.place()local IT=H()while j.alive and J.editing and H()-IT<25 do ar(0.2)end
if y.Teams and J.placeTeam()~=""then J.placing=true local IU=H()local IV=J.current(nil,J.placeTeam())==J.placeTeam()
while j.alive and J.current(nil,J.placeTeam())~=J.placeTeam()and H()-IU<5 do ar(0.1)end if J.current(nil,J.placeTeam())==J.placeTeam()then
if not(IV and aB.SAB_EARLYWAX~=false)then ar(0.3)end else K("wax team did not come on in time - placing anyway")
end end local IW,wu=pcall(wr)J.placing=false if not IW then error(wu,0)end return wu end local function wv(ww)
return type(ww)=="string"and ww:lower():find("crate",1,true)~=nil end local IY={SABFarmGui=1,SABToggle=1,SABError=1}
local function n3(IZ)local cL=IZ while cL do if IY[cL.Name]then return false end if cL:IsA("ScreenGui")then local I0,I1=pcall(function()return cL.Enabled end)
return(not I0)or I1~=false end if cL:IsA("GuiObject")and not cL.Visible then return false end cL=cL.Parent end
return false end local function jJ(jK)local e1=""pcall(function()if jK:IsA("TextButton")then e1=jK.Text end end)
if not e1:find("%a")then for VA,jL in ipairs(jK:GetDescendants())do if(jL:IsA("TextLabel")or jL:IsA("TextButton"))and jL.Text:find("%a")then e1=jL.Text break end
end end if not e1:find("%a")then e1=jK.Name end return(e1:lower():gsub("[^%a]",""))end local function I2()local gG,gH
local wx=O:FindFirstChildOfClass("PlayerGui")if not wx then return nil,nil end for VB,gI in ipairs(wx:GetDescendants())do
if gI:IsA("GuiButton")and n3(gI)then local n4=jJ(gI)if n4:sub(1,4)=="open"and not n4:find("shop",1,true)then gG=gG or gI end
if n4:sub(1,7)=="discard"then gH=gH or gI end end end if gG and gH then return gG,gH end if A.on then return gG,gH end
return nil,nil end local n5=(function()local I3,I4=pcall(function()return game:GetService("VirtualInputManager")end)return I3 and I4 or nil end)()
local function wy(cc,n6)local n7={}local function wz(I5)n7[#n7+1]=I5 end if j.tapWay then wz(j.tapWay)end for VC,wA in ipairs({"touch","conn","signal"})do
if wA~=j.tapWay then wz(wA)end end local function wB(I6,...)local I7,n8=pcall(getconnections,I6)if not(I7 and type(n8)=="table"and#n8>0)then return false end
local wC,I8,I9=false,{...},select("#",...)for VD,I_ in ipairs(n8)do if pcall(function()I_:Fire(table.unpack(I8,1,I9))end)then wC=true end
end return wC end local function wD()local wE=Vector3 .new(0,0,0)pcall(function()local wF,wG=cc.AbsolutePosition,cc.AbsoluteSize
wE=Vector3 .new(wF.X+wG.X/2,wF.Y+wG.Y/2,0)end)local n9={Position=wE,Delta=Vector3 .new(0,0,0),KeyCode=Enum.KeyCode.Unknown}
pcall(function()n9 .UserInputType=Enum.UserInputType.Touch end)pcall(function()n9 .UserInputState=Enum.UserInputState.End end)
return n9 end for VE,cd in ipairs(n7)do local gJ=false if cd=="conn"and type(getconnections)=="function"then if wB(cc.MouseButton1Click)then
gJ=true if aF(n6,1.5)then j.tapWay=cd return true,cd end end gJ=wB(cc.Activated,wD(),1)elseif cd=="signal"and type(firesignal)=="function"then
if pcall(firesignal,cc.MouseButton1Click)then if aF(n6,1.5)then j.tapWay=cd return true,cd end end gJ=pcall(firesignal,cc.Activated,wD(),1)
elseif cd=="touch"and n5 then gJ=pcall(function()local wH,wI=cc.AbsolutePosition,cc.AbsoluteSize local wJ=0 local wK=cc:FindFirstAncestorWhichIsA("ScreenGui")
local Ja,Jb=pcall(function()return wK and wK.IgnoreGuiInset end)if not(Ja and Jb)then pcall(function()wJ=game:GetService("GuiService"):GetGuiInset().Y end)
end local wL,wM=wH.X+wI.X/2,wH.Y+wI.Y/2+wJ n5:SendMouseButtonEvent(wL,wM,0,true,game,1)task.wait(0.06)n5:SendMouseButtonEvent(wL,wM,0,false,game,1)
end)end if gJ and aF(n6,1.5)then j.tapWay=cd return true,cd end end return false end A.NOT={LimitedSquishyPlaceHolder=1,Lever=1,WaxStations=1,RolledSquishyPlaceHolder=1,SquishyStack=1}
local function n_(wN)local gK=wN.Parent while gK and gK~=j.plot do if A.NOT[gK.Name]then return false end gK=gK.Parent
end local oa=(wN.ActionText or""):lower()if oa:find("roll",1,true)or oa:find("place",1,true)or oa:find("sell",1,true)then return false end
return true end local function wO()if A.prompt and A.prompt.Parent and A.prompt.Enabled then return A.prompt end
if not j.plot then return nil end local wP=j.plot:FindFirstChild("CrateStand")local gL if wP then for VF,jM in ipairs(wP:GetDescendants())do
if jM:IsA("ProximityPrompt")and jM.Enabled and n_(jM)then gL=jM break end end end if not gL then for VG,cM in ipairs(j.plot:GetDescendants())do
if cM:IsA("ProximityPrompt")and cM.Enabled and n_(cM)then local wQ=cM:FindFirstAncestorWhichIsA("Model")local Jc=((cM.ActionText or"").." "..(cM.ObjectText or"").." "..cM.Name.." "..(wQ and wQ.Name or"")):lower()
if Jc:find("crate",1,true)then gL=cM break end end end end A.prompt=gL return gL end local function ob()if A.on then return true end
local gM=wO()if not gM then A.summonFails=A.summonFails+1 A.lastFail=H()K("crate: cannot find where to open "..A.title.." - open it once by hand")
return false end local wR=gj(gM)if wR then dI(wR,gM)end A.ours=true gD(gM,function()return A.on end)if aF(function()return A.on end,3)then
A.summonFails=0 return true end A.ours=false A.summonFails=A.summonFails+1 A.lastFail=H()K("crate: pressed "..iY(gM).." but no window came up")
return false end do local function Jd(wS)local e2=wS.Parent while e2 and e2:IsA("GuiObject")do local wT,wU=false,false
for VH,gN in ipairs(e2:GetDescendants())do if gN~=wS and gN:IsA("GuiButton")and jJ(gN):sub(1,7)=="discard"then wT=true end
if gN:IsA("TextLabel")then local oc=gN.Text:lower()if oc:find("crate",1,true)or oc:find("can contain",1,true)or oc:find("cost",1,true)then wU=true end
end if wT and wU then return e2 end end e2=e2 .Parent end end function A.findWin()if A.win and A.win.Parent then return A.win end
local wV=O:FindFirstChildOfClass("PlayerGui")if not wV then return nil end for VI,jN in ipairs(wV:GetDescendants())do
if jN:IsA("GuiButton")and not jN:FindFirstAncestor("SABFarmGui")and jJ(jN):sub(1,4)=="open"then local od=Jd(jN)
if od then A.win=od return od end end end end local function Je(Jf)for VJ,jO in ipairs(Jf:GetDescendants())do
if jO:IsA("GuiButton")then local wW,oe=jJ(jO),jO.Name:lower()if wW=="x"or wW=="close"or oe=="x"or oe:find("close",1,true)or oe:find("exit",1,true)then return jO end
end end end A.onShow=function()A.win=nil A.findWin()end A.onGone=function(Jg)task.wait(Jg and 4 or 1.2)if A.on or A.waiting then return end
local jP=A.findWin()if not jP or not n3(jP)then return end local wX=Je(jP)if wX and wy(wX,function()return not n3(jP)end)then return end
K("the crate window is still open - tap its X")end end local function e3(jQ)if not ob()then return false end local wY=H()-(A.openedAt or 0)
if wY<0.6 then ar(0.6-wY)end local of=A.title local Jh,Ji=I2()local wZ=jQ and Jh or Ji if not wZ then A.lastFail=H()
j.crateFails=j.crateFails+1 K(("crate: no %s button found in %s"):format(jQ and"Open"or"Discard",of))return false
end local Jj=al()local Jk,VK=wy(wZ,function()return(not A.on)or(al()~=nil and al()~=Jj)end)if not Jk then A.lastFail=H()
j.crateFails=j.crateFails+1 K("crate: could not press "..(jQ and"Open"or"Discard").." (no working tap method)")
return false end j.crateFails=0 if jQ then j.crates=j.crates+1 aF(function()return al()~=nil end,1.5)local w0=al()
K(("OPENED %s -> %s"):format(of,w0 and ax(ab(w0))or"?"))else K("discarded "..of.." (nothing ticked in it)")end
return true end A.calls={}function A.saw(Jl,...)local Jm=select("#",...)A.calls[#A.calls+1]={t=H(),m=Jl,n=Jm,args={...},data=A.data,
crate=A.data and A.data.name,title=A.title,rar=A.data and A.data.rarity}if#A.calls>12 then table.remove(A.calls,1)end
end function A.slot(a_,ce)local cN=type(a_)if(cN=="string"or cN=="number")and type(ce.data)=="table"then for w1,og in pairs(ce.data)do
if og==a_ and type(w1)=="string"and(type(og)=="string"or type(og)=="number")then return{__slot="f:"..w1}end end
end if cN=="string"then if ce.crate and a_==ce.crate then return{__slot="crate"}end if ce.title and a_==ce.title then return{__slot="title"}end
if ce.rar and a_==ce.rar then return{__slot="rarity"}end return a_ end if cN=="number"or cN=="boolean"or cN=="nil"then return a_ end
if cN=="table"then local w2={}for Jn,w3 in pairs(a_)do if type(w3)=="table"then return nil,"nested table"end local Jo,w4=A.slot(w3,ce)
if w4 then return nil,w4 end w2[Jn]=Jo end return w2 end local Jp,Jq=pcall(function()return a_:IsA("Instance")end)
if Jp and Jq then if a_==O then return{__slot="player"}end if j.plot and a_==j.plot then return{__slot="plot"}end
local jR=j.plot and j.plot:FindFirstChild("CrateStand")if jR and a_==jR then return{__slot="stand"}end if jR and a_.Parent==jR then return{__slot="model"}end
end return nil,"a value it cannot rebuild ("..cN..")"end function A.resolve(jS)if type(jS)~="table"then return jS end
local bx=jS.__slot if bx and bx:sub(1,2)=="f:"then return A.data and A.data[bx:sub(3)]end if bx=="crate"then return A.data and A.data.name end
if bx=="title"then return(A.data and A.data.title)or A.title end if bx=="rarity"then return A.data and A.data.rarity end
if bx=="player"then return O end if bx=="plot"then return j.plot end if bx=="stand"or bx=="model"then local oh=j.plot and j.plot:FindFirstChild("CrateStand")
if bx=="stand"or not oh then return oh end for VL,w5 in ipairs(oh:GetChildren())do if wv(w5 .Name)then return w5 end end
return nil end local w6={}for Jr,Js in pairs(jS)do w6[Jr]=A.resolve(Js)end return w6 end function A.classify(oi)
if A.directOff then return end local jT={}for VM,oj in ipairs(A.calls)do if oj.t<=oi+0.05 and oi-oj.t<=6 then jT[#jT+1]=oj end
end if#jT==0 then return end if not aF(function()return(A.heldAt or 0)>=oi-1 end,2.5)then return end local gO={}
for VN,gP in ipairs(jT)do local w7={}for w8=1,gP.n do local Jt,w9=A.slot(gP.args[w8],gP)if w9 then K("crate call has "..w9 .." - keeping the button method")
return end w7[w8]=Jt end gO[#gO+1]={m=gP.m,n=gP.n,args=w7}end local ol=A.learned A.learned={seq=gO,mode=ol and ol.mode or nil}
ay.dirty=true if not ol then K(("learned how to open crates directly (%d call%s)"):format(#gO,#gO==1 and""or"s"))end
end function A.replay()local w_=A.learned local xa=aq:FindFirstChild("Remotes")local om=xa and xa:FindFirstChild("CrateAction")
if not(w_ and om)then return false end local xb=table.unpack or unpack A.replaying=true for VO,gQ in ipairs(w_.seq)do
local oo={}for xc=1,gQ.n do oo[xc]=A.resolve(gQ.args[xc])end task.spawn(function()pcall(function()if gQ.m=="InvokeServer"then om:InvokeServer(xb(oo,1,gQ.n))
else om:FireServer(xb(oo,1,gQ.n))end end)end)task.wait(0.2)end A.replaying=false return true end function A.esc(Ju)return(Ju:gsub("[%%|;=,\n]",function(Jv)return("%%%02X"):format(Jv:byte())end))end
function A.enc(dL)local jU=type(dL)if jU=="string"then return"s"..A.esc(dL)end if jU=="number"then return"n"..tostring(dL)end
if jU=="boolean"then return dL and"b1"or"b0"end if jU=="nil"then return"z"end if dL.__slot then return"k"..dL.__slot end
local op={}for Jw,Jx in pairs(dL)do op[#op+1]=A.enc(Jw).."="..A.enc(Jx)end return"t"..table.concat(op,",")end
function A.dec(xd)local gR,gS=xd:sub(1,1),xd:sub(2)local function Jy(Jz)return(Jz:gsub("%%(%x%x)",function(JA)return string.char(tonumber(JA,16))end))end
if gR=="s"then return Jy(gS)end if gR=="n"then return tonumber(gS)end if gR=="b"then return gS=="1"end if gR=="k"then return{__slot=gS}end
if gR=="t"then local xe={}for JB in gS:gmatch("[^,]+")do local xf,JC=JB:match("^(.-)=(.*)$")if xf then local xg=A.dec(xf)
if xg~=nil then xe[xg]=A.dec(JC)end end end return xe end return nil end function A.goneOrNew(JD)return function()
if not A.waiting then return true end local xh=al()return xh~=nil and xh~=JD end end function A.near()local xi=aq:FindFirstChild("Remotes")
local oq=xi and xi:FindFirstChild("CrateAction")local jV=aH()local ot=j.plot and j.plot:FindFirstChild("CrateStand")
local ou=ot and ot:FindFirstChild("Spot")if not(oq and jV and ou)then K(("crate: cannot open %s right now (%s)"):format(tostring(A.title),
not oq and"no CrateAction remote"or not jV and"no character (respawning?)"or"no crate stand"))return false,"no crate stand or remote"
end local ov=jV.HumanoidRootPart local jW=ov.CFrame local xj,ow=A.title,"no answer"local JE=al()local xk=ot:FindFirstChild("Holder")
local function xl()if not xk then return A.waiting or A.on end for VP,JF in ipairs(xk:GetChildren())do if JF:IsA("Model")then return true end end
return false end for JG=1,3 do if not(A.waiting or A.on)or not xl()then A.waiting,A.on,A.quietUntil=false,false,H()+4
return true,"already gone"end if(ov.Position-ou.Position).Magnitude>8 then dI(ou,A.prompt)end ar(0.12+0.15*JG)
local bP={}A.replaying=true task.spawn(function()bP.ok,bP.v=pcall(function()return oq:InvokeServer("open")end)
bP.done=true end)aF(function()return bP.done end,6)A.replaying=false local dM=bP.v if bP.done and bP.ok and type(dM)=="table"and dM.ok then
j.crates,A.fails,A.nearFails=j.crates+1,0,0 A.waiting,A.on,A.quietUntil=false,false,H()+4 K(("OPENED %s -> %s (no window)"):format(xj,dM.prize and ax(ab(tostring(dM.prize)))or"?"))
aF(function()local xm=al()return xm~=nil and xm~=JE end,1.5)if(ov.Position-jW.Position).Magnitude>8 then pcall(function()a5(jV,jW.Position,jW.Position+jW.LookVector)end)end
return true,"opened"end ow=(bP.done and bP.ok and type(dM)=="table")and tostring(dM.reason or"refused, no reason given")
or(bP.done and("error: "..tostring(dM))or"no answer in 6s")ar(0.3)if not xl()then A.waiting,A.on,A.quietUntil=false,false,H()+4
return true,"already gone"end end A.nearFails=(A.nearFails or 0)+1 K(("crate: the server would not open %s next to the stand (%s)"):format(xj,ow))
return false,ow end A.GIVEUP=600 function A.drop()local xn=aq:FindFirstChild("Remotes")local xo=xn and xn:FindFirstChild("CrateAction")
local xp=j.plot and j.plot:FindFirstChild("CrateStand")local ox=xp and xp:FindFirstChild("Spot")local xq=aH()
if ox and xq and(xq.HumanoidRootPart.Position-ox.Position).Magnitude>8 then dI(ox,A.prompt)ar(0.3)end local oy,cf=false,nil
if xo then oy,cf=pcall(function()return xo:InvokeServer("discard")end)end K(("DISCARDED %s after %d min of failed opens (%s)"):format(tostring(A.title),math.floor(A.GIVEUP/60),(oy and type(cf)=="table"and cf.ok)and"done"or("answer: "..tostring(type(cf)=="table"and(cf.reason or cf.ok)or cf))))
A.waiting,A.on,A.quietUntil=false,false,H()+4 A.summonFails,A.nearFails,A.lastFail,A.at,A.prompt=0,0,0,nil,nil
if not(oy and type(cf)=="table"and cf.ok)then e3(false)end end function A.smart()local oz=A.title if(A.nearFails or 0)<3 then
local JH=A.near()if JH then return true end if A.nearFails>=3 then K("opening next to the stand failed 3 times - trying the older ways")end
end local dN=A.learned if dN then local oA=al()if A.on then A.replay()if aF(A.goneOrNew(oA),3.5)then j.crates=j.crates+1
K("OPENED "..oz.." (direct)")return true end else if dN.mode~="window"then A.replay()if aF(A.goneOrNew(oA),3.5)then
j.crates,A.fails=j.crates+1,0 if dN.mode~="direct"then dN.mode,ay.dirty="direct",true K("crates now open directly - the window never comes up")
end K("OPENED "..oz.." (direct, no window)")return true end end if ob()then A.replay()if aF(A.goneOrNew(oA),3.5)then
j.crates,A.fails=j.crates+1,0 if dN.mode~="window"then dN.mode,ay.dirty="window",true K("crates need their window up first - it shows briefly")
end K("OPENED "..oz.." (direct, window up)")return true end end end A.fails=(A.fails or 0)+1 A.lastBad,A.learned,ay.dirty=dN,nil,true
if A.fails>=3 then A.directOff=true K("direct crate opening failed 3 times - using the button for now")else K("the learned crate call did not work - back to pressing Open")
end end return e3(true)end function M.snap()return{rules=O:GetAttribute("AutoRollRules"),stop=O:GetAttribute("AutoRollStop"),
on=O:GetAttribute("AutoRollOn"),main=O:GetAttribute("AutoRoll")}end M.cache={}function M.watchCache()M.cache=M.snap()
for JI,xr in pairs({rules="AutoRollRules",stop="AutoRollStop",on="AutoRollOn",main="AutoRoll"})do aA(O:GetAttributeChangedSignal(xr):Connect(function()M.cache[JI]=O:GetAttribute(xr)end))
end end function M.isOn()return O:GetAttribute("AutoRollOn")==true end function M.saw(JJ,...)local jX=M.cache
local JK={m=JJ,n=select("#",...),args={...},before={rules=jX.rules,stop=jX.stop,on=jX.on,main=jX.main}}task.delay(1.5,function()
if j.alive then pcall(M.learnOne,JK)end end)end function M.learnOne(gT)local aX,gU=M.snap(),gT.before local jY=(aX.rules~=gU.rules)or(aX.stop~=gU.stop)
local xs=(aX.on~=gU.on)or(aX.main~=gU.main)if not jY and not xs then return end local xt={}for xu=1,gT.n do local bh=gT.args[xu]
local dO=type(bh)if dO=="string"and bh~=""and bh==aX.rules then bh={__slot="rules"}elseif dO=="string"and bh~=""and jY and bh==aX.stop and aX.stop~=gU.stop then bh={__slot="stop"}
elseif dO=="table"then local xv={}for JL,e4 in pairs(bh)do if type(e4)=="table"or(type(e4)=="userdata")then M.msg="Auto Roll sends something I cannot repeat"return
end xv[JL]=(type(e4)=="string"and e4~=""and e4==aX.rules)and{__slot="rules"}or e4 end bh=xv elseif dO~="string"and dO~="number"and dO~="boolean"and dO~="nil"then
if bh==O then bh={__slot="player"}else M.msg="Auto Roll sends something I cannot repeat"return end end xt[xu]=bh
end local e5={m=gT.m,n=gT.n,args=xt}if jY then local oB=false for JM=1,e5 .n do local gV=e5 .args[JM]if type(gV)=="table"and gV.__slot=="rules"then oB=true end
if type(gV)=="table"and not gV.__slot then for VQ,xw in pairs(gV)do if type(xw)=="table"and xw.__slot=="rules"then oB=true end end
end end if oB then M.rec.rules={e5}else table.insert(M.rec.rules,e5)if#M.rec.rules>60 then table.remove(M.rec.rules,1)end
end end if xs then if aX.on==true then M.rec.on=e5 else M.rec.off=e5 end y.AutoRoll=(aX.on==true)end if aX.rules and aX.rules~=""then y.ARrules,y.ARstop=aX.rules,aX.stop or""end
ay.dirty=true M.msg=""K(("learned an Auto Roll %s message"):format(jY and"choices"or(aX.on and"on"or"off")))end
function M.resolve(e6)if type(e6)~="table"then return e6 end if e6 .__slot=="rules"then return y.ARrules~=""and y.ARrules or O:GetAttribute("AutoRollRules")end
if e6 .__slot=="stop"then return y.ARstop~=""and y.ARstop or O:GetAttribute("AutoRollStop")end if e6 .__slot=="player"then return O end
local xx={}for JN,JO in pairs(e6)do xx[JN]=M.resolve(JO)end return xx end function M.replay(xy,JP)local xz=table.unpack or unpack
for VR,gW in ipairs(JP)do local oC={}for xA=1,gW.n do oC[xA]=M.resolve(gW.args[xA])end M.replaying=true pcall(function()
if gW.m=="InvokeServer"then task.spawn(function()pcall(function()xy:InvokeServer(xz(oC,1,gW.n))end)end)else xy:FireServer(xz(oC,1,gW.n))end
end)M.replaying=false task.wait(0.25)end end function M.apply(xC,JQ)if M.busy or not j.alive then return end M.busy=true
pcall(function()local xD=aq:FindFirstChild("Remotes")local oD=xD and xD:FindFirstChild("AutoRollAction")if not oD then M.msg="this game has no AutoRollAction"return end
local cO=y.AutoRoll if cO and y.ARrules~=""and O:GetAttribute("AutoRollRules")~=y.ARrules then if#M.rec.rules==0 then
M.msg="pick your Auto Roll choices once in the game's menu so I can learn them"K(M.msg)else M.replay(oD,M.rec.rules)
if aF(function()return O:GetAttribute("AutoRollRules")==y.ARrules end,4)then K("Auto Roll choices put back")else
M.msg="Auto Roll choices did not come out the same - set them in the game, then SAVE"K(M.msg)end end end if cO==M.isOn()or(not cO and not JQ)then return end
local jZ=cO and M.rec.on or M.rec.off if not jZ then local gX=cO and M.rec.off or M.rec.on local xE=gX~=nil for JR=1,gX and gX.n or 0 do
if type(gX.args[JR])=="boolean"then xE=false end end if xE then jZ=gX end end if not jZ then M.msg=("switch Auto Roll %s once in the game's menu so I can learn it"):format(cO and"on"or"off")
K(M.msg)return end M.replay(oD,{jZ})if aF(function()return M.isOn()==cO end,4)then M.msg=""K(("Auto Roll switched %s%s"):format(cO and"ON"or"OFF",xC and(" ("..xC..")")or""))
else M.msg="Auto Roll did not switch - do it once in the game so I can relearn it"K(M.msg)end end)M.busy=false
end D.HS=game:GetService("HttpService")D.uid=(function()local JS,JT=pcall(function()return O.UserId end)return JS and JT or 0 end)()
D.buyMsg,D.wishMsg,D.wishN="","",0 function D.info()if D.I then return D.I end local JU,oE=pcall(function()return require(aq:WaitForChild("Modules",5):WaitForChild("PetInfo",5))end)
if JU and type(oE)=="table"and type(oE.Pets)=="table"then D.I=oE end return D.I end function D.order()if D.list then return D.list end
local cP=D.info()if not cP then return{}end local dP={}if type(cP.Order)=="table"and#cP.Order>0 then for VS,xF in ipairs(cP.Order)do if cP.Pets[xF]then dP[#dP+1]=xF end end
else for JV in pairs(cP.Pets)do dP[#dP+1]=JV end table.sort(dP,function(JW,JX)return(cP.Pets[JW].price or 0)<(cP.Pets[JX].price or 0)end)
end D.list=dP return dP end function D.nice(xG,oF)local xH=D.info()local xI=xH and xH.Pets[xG]return((oF and oF~="")and(oF.." ")or"")..(xI and xI.displayName or tostring(xG))
end function D.data()local j0=O:GetAttribute("PetsData")if type(j0)~="string"then return nil end if j0==D.rawD then return D.lastD end
local JY,gY=pcall(function()return D.HS:JSONDecode(j0)end)gY=(JY and type(gY)=="table")and gY or nil D.rawD,D.lastD=j0,gY
return gY end function D.pen()return aq:FindFirstChild("PetMeadowSpawns")end function D.srv()return aw:GetServerTimeNow()end
function D.money()local oG=O:FindFirstChild("MoneyValue")if oG and type(oG.Value)=="number"then return oG.Value end
return bw()or 0 end function D.wishes()local xJ=D.pen()local xK=xJ and xJ:GetAttribute("Wishes")local oH,xL={},D.srv()
if type(xK)~="string"then return oH end local JZ,xM=pcall(function()return D.HS:JSONDecode(xK)end)if JZ and type(xM)=="table"then
for J0,oI in pairs(xM)do if type(oI)=="number"and oI>xL then oH[J0]=oI-xL end end end return oH end function D.call(...)
local xN=aq:FindFirstChild("Remotes")local xO=xN and xN:FindFirstChild("PetRequest")if not xO then return nil end
local xP=table.pack(...)local dQ={}task.spawn(function()dQ.ok,dQ.v=pcall(function()return xO:InvokeServer(table.unpack(xP,1,xP.n))end)
dQ.done=true end)local J1=H()while not dQ.done and H()-J1<6 do task.wait(0.05)end if dQ.done and dQ.ok then return dQ.v end
return nil end function D.want(J2)return y.Pets[J2]end function D.closeNaming(oJ)local xR=pcall(function()local xQ=O:FindFirstChild("PlayerScripts")
local J3=xQ and xQ:FindFirstChild("Naming",true)require(J3).close()end)ar(0.5)if oJ.Visible then pcall(function()local xS=oJ:FindFirstChild("NameBox",true)if xS then xS:ReleaseFocus()end end)
oJ.Visible=false xR=false end return xR end function D.skipNaming()D.namingUntil=H()+10 if D.namingOn then return end
D.namingOn=true task.spawn(function()while j.alive and H()<D.namingUntil do local xT=O:FindFirstChildOfClass("PlayerGui")
local xU=xT and xT:FindFirstChild("MainGui")local j1=xU and xU:FindFirstChild("PetNameGui")if j1 and j1 .Visible then
ar(0.4)if j1 .Visible then D.namingShut=(D.namingShut or 0)+1 pcall(D.closeNaming,j1)break end end ar(0.25)end
D.namingOn=false end)end function D.buyTick()if not y.PetBuy then D.buyMsg="auto adopt is off"return end local oK,xV,j2=D.info(),D.pen(),D.data()
if not(oK and xV and j2)then D.buyMsg="pet data not loaded yet"return end D.tryAt=D.tryAt or{}local gZ,oL=#(j2 .pets or{}),tonumber(j2 .maxOwned)or 60
local J4,xW,g0=D.srv(),{},nil for VT,by in ipairs(xV:GetChildren())do xW[by.Name]=true local dR,j3=by:GetAttribute("Pet"),by:GetAttribute("Variant")or""
local oM=dR and D.want(dR)if oM and oM.b and oK.Pets[dR]and(not oM.g or j3=="Big")and F.wantMore(dR,j3,j2)and not by:GetAttribute("A_"..D.uid)
and(tonumber(by:GetAttribute("ExpiresAt"))or 0)>J4+1 and H()>=(D.tryAt[by.Name]or 0)then local g1,xX=D.nice(dR,j3),oK.Pets[dR].price or 0
if gZ>=oL then g0=("%s is in the pen, but you have %d/%d pets"):format(g1,gZ,oL)D.tryAt[by.Name]=H()+15 elseif D.money()<xX then
g0=("%s is in the pen - need $%s"):format(g1,aS(xX))D.tryAt[by.Name]=H()+5 else D.tryAt[by.Name]=H()+8 local cQ=D.call("adopt",by.Name)
if type(cQ)=="table"and cQ.ok then gZ=gZ+1 D.buys=(D.buys or 0)+1 D.recent=D.recent or{}local J5=type(cQ.pet)=="table"and cQ.pet or{}
table.insert(D.recent,{id=tostring(J5 .id or("?"..H())),name=dR,variant=j3,at=H()})if#D.recent>30 then table.remove(D.recent,1)end
K("ADOPTED "..g1)D.skipNaming()g0="adopted "..g1 else local xY=type(cQ)=="table"and tostring(cQ.reason or"no reason given")or"no answer"
K(("adopt %s failed: %s"):format(g1,xY))g0="adopt failed: "..xY if type(cQ)=="table"and cQ.bagFull then D.tryAt[by.Name]=H()+60 end
end end end end for xZ in pairs(D.tryAt)do if not xW[xZ]then D.tryAt[xZ]=nil end end D.buyMsg=g0 or("watching the pen (%d/%d pets)"):format(gZ,oL)
end function D.stacks()local x0=D.pen()local J6=x0 and x0:GetAttribute("WishStacks")local J7,x1=pcall(function()return D.HS:JSONDecode(J6)end)
return(J7 and type(x1)=="table")and x1 or{}end function D.stackTick(J8,J9)local j4=D.info()local x2=(type(j4 .Wish)=="table"and tonumber(j4 .Wish.maxStacks))or 1
if x2<=1 then return end local J_=D.stacks()D.stackTry=D.stackTry or{}for VU,bz in ipairs(D.order())do local x3=D.want(bz)
local j5=tonumber(J_[bz])or 1 if x3 and x3 .w and J8[bz]and j5<x2 and F.wantMore(bz,"",J9)and H()>=(D.stackTry[bz]or 0)then
local Ka,j6=pcall(j4 .wishPrice,bz,j5+1)j6=Ka and tonumber(j6)or((j4 .Pets[bz].price or 0)*2*3^j5)D.stackTry[bz]=H()+5
if j6<=D.money()*0.01 then local x4=D.call("wish",bz)if type(x4)=="table"and x4 .ok then D.wishN=D.wishN+1 K(("WISH x%d on %s ($%s)"):format(j5+1,D.nice(bz),aS(j6)))
else D.stackTry[bz]=H()+60 end return end end end end function D.wishTick()if not y.PetWish then D.wishMsg="auto wish is off"return end
local j7=D.info()if not(j7 and D.pen())then D.wishMsg="pet data not loaded yet"return end D.wishTry,D.wishWhy=D.wishTry or{},D.wishWhy or{}
local cR,oN,cS=D.wishes(),0,nil local Kb=(type(j7 .Wish)=="table"and j7 .Wish.cashShare)or 2 local x5=D.data()
for VV,a6 in ipairs(D.order())do local x6=D.want(a6)if x6 and x6 .w and F.wantMore(a6,"",x5)then oN=oN+1 if not cR[a6]and H()>=(D.wishTry[a6]or 0)then
local oO=tonumber(O:GetAttribute("PetWishCredits"))or 0 local oP=math.floor((j7 .Pets[a6].price or 0)*Kb)if oO<=0 and D.money()<oP then
D.wishTry[a6]=H()+10 cS=("need $%s to wish for %s"):format(aS(oP),D.nice(a6))D.wishWhy[a6]=cS else D.wishTry[a6]=H()+3
local Kc=oO>0 and"wishCredit"or"wish"local j8=D.call(Kc,a6)if type(j8)=="table"and j8 .ok then D.wishN,D.wishWhy[a6]=D.wishN+1,nil
K(("WISHED for %s (%s)"):format(D.nice(a6),oO>0 and"free wish"or("$"..aS(oP))))else local oQ=type(j8)=="table"and tostring(j8 .reason or"no reason given")or"no answer"
if oQ:lower():find("already",1,true)then D.wishTry[a6]=H()+2 else K(("wish %s failed: %s"):format(D.nice(a6),oQ))cS="wish failed: "..oQ end
end end end end end pcall(D.stackTick,cR,x5)if not cS then for VW,j9 in ipairs(D.order())do local x7=D.want(j9)
if x7 and x7 .w and not cR[j9]and D.wishWhy[j9]then cS=D.wishWhy[j9]break end end end if not cS then local e7={}
for VX,g2 in ipairs(D.order())do local x8=D.want(g2)local x9=tonumber(D.stacks()[g2])or 1 if x8 and x8 .w and cR[g2]then e7[#e7+1]=("%s%s %dm"):format(D.nice(g2),x9>1 and(" x"..x9)or"",math.ceil(cR[g2]/60))end
end local j_ for VY,ka in ipairs(D.order())do local x_=D.want(ka)if x_ and x_.w and cR[ka]and(not j_ or cR[ka]<j_)then j_=cR[ka]end
end cS=oN==0 and"no pet has WISH ticked"or(#e7==0 and"running: none yet")or(#e7<=3 and("running: "..table.concat(e7,", ")))
or("%d running, the next one ends in %dm"):format(#e7,math.ceil((j_ or 0)/60))end D.wishMsg=cS end J.switches,J.glazed,J.finished=0,0,0
J.done,J.doneN,J.later={},0,{}function J.teams()local oR=D.data()return(oR and oR.teams)or{},oR end function J.current(e8,ya)
e8=e8 or D.data()if not e8 then return""end local oS local yb={}for VZ,Kd in ipairs(e8 .equipped or{})do yb[tostring(Kd)]=true end
for V0,kb in ipairs(e8 .teams or{})do local yc=kb.pets or{}local oT=#yc==#(e8 .equipped or{})if oT then for V1,Ke in ipairs(yc)do if not yb[tostring(Ke)]then oT=false break end end end
if oT then if ya==nil or kb.name==ya then return kb.name end oS=oS or kb.name end end return oS or""end function J.equip(kc)
local Kf,Kg=J.teams()local oU for Kh,Ki in ipairs(Kf)do if Ki.name==kc then oU=Kh break end end if not oU then J.msg="no saved team called "..tostring(kc)return false end
if J.current(Kg,kc)==kc then return true end for V2=1,4 do local yd=D.call("teamEquip",oU)if type(yd)=="table"and yd.ok then
J.switches=J.switches+1 return true end task.wait(0.4)end return false end function J.left(Kj)local ye=Kj:FindFirstChild("SquishyPlaceHolder")
local yf=ye and ye:FindFirstChild("TimerGui")local yg=yf and yf:FindFirstChildWhichIsA("TextLabel",true)local oV=yg and yg.Text
if type(oV)~="string"or oV:find("-",1,true)then return nil end local oW,yh,yi=oV:match("^%s*(%d+):(%d+):?(%d*)%s*$")
if not oW then return nil end local yj=yi~=""and(tonumber(oW)*3600+tonumber(yh)*60+tonumber(yi))or(tonumber(oW)*60+tonumber(yh))
return yj>0 and yj or nil end function J.waxes()local g3={}local yk=j.plot and j.plot:FindFirstChild("WaxStations")
if not yk then return g3 end local yl=D.srv()for V3,bQ in ipairs(yk:GetChildren())do local oX=tonumber(bQ:GetAttribute("PourEnd"))
local ym=bQ:GetAttribute("PourOwner")if bQ:GetAttribute("HasSquishy")and bQ:GetAttribute("PourId")and(ym==nil or ym==D.uid)then
local oY=J.left(bQ)local yn=oY and(yl+oY)or((oX and oX>yl)and oX or nil)if yn then local yo,yp=bQ:FindFirstChild("SquishyPlaceHolder"),"?"
if yo then for V4,yq in ipairs(yo:GetChildren())do if yq:IsA("Model")then yp=yq.Name break end end end local Kk=tostring(bQ:GetAttribute("Helpers")or"")
local oZ=0 for V5 in Kk:gmatch("%d+")do oZ=oZ+1 end g3[#g3+1]={st=bQ,ends=yn,sure=oY~=nil,id=bQ:GetAttribute("PourId"),name=yp,helps=oZ,
long=bQ:GetAttribute("PourLong")==true}end end end table.sort(g3,function(Kl,Km)return Kl.ends<Km.ends end)return g3
end function J.glazeCount()local yr=aq:FindFirstChild("Remotes")local ys=yr and yr:FindFirstChild("EditStack")
if not ys then return nil end local Kn,g4=pcall(function()return ys:InvokeServer("State",nil)end)if not(Kn and type(g4)=="table"and type(g4 .state)=="table")then return nil end
local o0,o1=0,{}for V6,kd in ipairs(g4 .state.entries or{})do if kd.glaze and kd.glaze~=""then o0=o0+1 o1[kd.glaze]=(o1[kd.glaze]or 0)+1 end
end return o0,o1,#(g4 .state.entries or{}),g4 .state.capacity end function J.finishedOne(ke,g5)J.finished=J.finished+1
task.wait(6)local g6,Ko,yt,Kp=J.glazeCount()if g5 and J.gSeen and J.gSeen>g5 then g5=J.gSeen end if g6 then J.gSeen=g6 end
if g6 and g5 and g6>g5 then J.glazed=J.glazed+1 local o2={}for Kq,Kr in pairs(Ko)do o2[#o2+1]=Kq.." "..Kr end
K(("GLAZED! %s on station %s finished glazed (%s glazed now: %s)"):format(ax(ab(ke.name)),ke.st.Name,g6,table.concat(o2,", ")))
else K(("wax done on station %s: %s, no glaze%s"):format(ke.st.Name,ax(ab(ke.name)),yt and(" (stack "..yt.."/"..tostring(Kp)..")")or""))
end end function J.tail()return tonumber(aB.SAB_GLAZETAIL)or 7 end function J.placeTeam()if aB.SAB_GLAZEPLACE==true and y.TeamGlaze~=""then return y.TeamGlaze end
return y.TeamWax end function J.lead()local yu=aB.SAB_GLAZELEAD if yu==false then return y.GlazeLead end return math.min(y.GlazeLead,tonumber(yu)or 4)
end function J.tick()J.list=J.waxes()if J.editing and H()-(J.editingSince or H())>120 then J.editing=false end
if J.editing then J.msg="rebuilding teams..."return end if not y.Teams then J.want,J.msg="","auto teams is off"return end
local dS=D.srv()local ba=J.glazeFor if ba then local g7=ba.st local yv=g7 .Parent and g7:GetAttribute("HasSquishy")and g7:GetAttribute("PourId")==ba.id
local yw=yv and J.left(g7)if yw then ba.ends=dS+yw end if not yv then J.glazeFor,J.afterUntil=nil,H()+J.tail()
if not J.done[ba.id or"?"]then J.done[ba.id or"?"],J.doneN=true,J.doneN+1 if J.doneN>400 then J.done,J.doneN={[ba.id or"?"]=true},1 end
local Ks=ba.before task.spawn(function()pcall(J.finishedOne,ba,Ks)end)end elseif ba.ends-dS>J.lead()*3+60 or dS>ba.ends+90 then
J.glazeFor,J.afterUntil=nil,H()+1.5 J.later[ba.id or"?"]=H()+120 K(("station %s is not finishing yet (%s left) - glaze team off again"):format(g7 .Name,J.clock(ba.ends-dS)))
end end if y.TeamGlaze~=""and aB.SAB_GLAZEANY~=false then local g8={}for V7,yx in ipairs(J.list)do g8[yx.id or"?"]=yx.st end
for kf,kg in pairs(J.running or{})do if not g8[kf]and kg.Parent and kg:GetAttribute("PourId")==kf then g8[kf]=kg
elseif not g8[kf]and kg.Parent then J.afterUntil=math.max(J.afterUntil or 0,H()+J.tail())end end J.running=g8
end if y.TeamGlaze~=""and not J.glazeFor then local Kt=J.speedRatio(y.TeamGlaze)for V8,dT in ipairs(J.list)do
if dT.sure and(dT.ends-dS)*Kt[dT.long and 2 or 1]<=J.lead()and H()>=(J.later[dT.id or"?"]or 0)and not J.done[dT.id or"?"]then
J.glazeFor=dT task.spawn(function()dT.before=J.glazeCount()end)break end end end local aY,g9="",""local e9=y.SnapGlaze~=false and E.snapAt and(E.snapAt-dS)
if e9 and e9<-8 then E.snapAt,e9=nil,nil end if y.TeamGlaze~=""and e9 and e9<=20 then aY,g9=y.TeamGlaze,(" - the admin snap finishes every wax in %ds"):format(math.max(0,math.floor(e9)))
elseif y.TeamGlaze~=""and(J.glazeFor or H()<(J.afterUntil or 0))then aY,g9=y.TeamGlaze,J.glazeFor and(" - station "..J.glazeFor.st.Name.." finishes soon")or""
elseif J.placeTeam()~=""and(J.placing or J.aboutToPlace())then aY,g9=J.placeTeam()," - placing a butter"elseif y.TeamFull~=""and J.allBusy()then
aY,g9=y.TeamFull," - every station is busy"else aY=y.TeamNormal end J.want=aY local g_=J.current(nil,aY~=""and aY or nil)
J.cur=g_ if aY~=""and g_~=aY and H()>=(J.nextTry or 0)then J.nextTry=H()+1.1 if J.equip(aY)then K("team: "..aY..g9)
else J.nextTry=H()+3 end end local o3=J.list[1]J.msg=("on: %s%s | next wax done %s"):format(g_~=""and g_ or"(not a saved team)",(aY~=""and aY~=g_)and(" -> "..aY)or"",
o3 and("in "..J.clock(o3 .ends-dS).." (st "..o3 .st.Name..")")or"- none running")end function J.clock(cT)cT=math.max(0,math.floor(cT))
if cT>=3600 then return("%d:%02d:%02d"):format(math.floor(cT/3600),math.floor((cT%3600)/60),cT%60)end return("%d:%02d"):format(math.floor(cT/60),cT%60)
end function J.allBusy()local Ku,Kv=gk()return Kv>0 and Ku==0 end function J.aboutToPlace()if not j.running then return false end
local dU=al()if not dU and j.matchSince and aB.SAB_EARLYWAX~=false then local yy=ca()dU=yy and yy.name or nil
end if not(dU and a3(dU))then return false end if(y.NoWax and not E.isLimited(dU)and not(type(y.WaxOk)=="table"and y.WaxOk[ab(dU)]))or(E.isLimited(dU)and not E.limitedHere())then return false end
local Kw=gk()return Kw>0 end function J.mult(yz,Kx,yA)return{(1+yz)*(1+yA),(1+yz+Kx)*(1+yA)}end function J.speedNow()
local function o4(Ky)return tonumber(O:GetAttribute(Ky))or 0 end return J.mult(o4("PetWaxSpeed"),o4("PetLongWax"),o4("PetSocialWax"))
end function J.speedOf(Kz)local KA,yB=J.teams()if not yB then return nil end for V9,yC in ipairs(KA)do if yC.name==Kz then
local o5={}for V_,KB in ipairs(yC.pets or{})do for Wa,yD in ipairs(yB.pets or{})do if tostring(yD.id)==tostring(KB)then o5[#o5+1]=yD break end end
end local yE=F.caps()local yF,KC=F.stats(o5)return J.mult(math.min(yF.waxSpeed or 0,yE.waxSpeed or 0.25),math.min(yF.longWax or 0,yE.longWax or 0.3),KC.socialWax or 0)
end end return nil end function J.speedRatio(KD)local yG,o6=J.speedNow(),J.speedOf(KD)if not o6 then return{1,1}end
return{yG[1]/o6[1],yG[2]/o6[2]}end function J.glazeSoon()return y.Teams and y.TeamGlaze~=""and(J.glazeFor~=nil or H()<(J.afterUntil or 0))
end F.CAPS={income=0.5,price=0.25,waxSpeed=0.25,offline=1,luck=3,waxStirPerMinute=30,cratePulls=4,glaze=0.25,glazeUp=0.5,headStart=0.4,cashGiftPerMinute=9,newFind=2,longWax=0.3}
F.ROUND={luck=true,luckyPull=true,crate=true,waxStir=true,socialLuck=true,cashGift=true}F.buildMsg,F.fuseMsg,F.fused,F.builds="","",0,0
function F.needFor(KE)local o7=D.info()if o7 and type(o7 .fuseNeed)=="function"then local KF,o8=pcall(o7 .fuseNeed,O,KE or"")
if KF and tonumber(o8)and tonumber(o8)>=2 then return tonumber(o8)end end if O:GetAttribute("FusePass")==true or O:GetAttribute("FusePass4")==true then return 3 end
if O:GetAttribute("FusePass5")==true then return 5 end return 7 end function F.need()return F.needFor("")end function F.unit(yH)
if yH=="Huge"then return F.needFor("")*F.needFor("Big")end if yH=="Big"then return F.needFor("")end return 1 end
function F.nextOf(yI)return(yI==""and"Big")or(yI=="Big"and"Huge")or nil end F.HCAPS={income=0.6,price=0.3,waxSpeed=0.3,offline=1.25,luck=4,waxStirPerMinute=36,cratePulls=3,glaze=0.3,
glazeUp=0.6,headStart=0.5,cashGiftPerMinute=11,newFind=2.5,longWax=0.4,rollSpeed=0.5}F.CAPKEY={luckyPull="luck",waxStir="waxStirPerMinute",cashGift="cashGiftPerMinute",crate="cratePulls"}
function F.hcaps()local o9=D.info()return(o9 and type(o9 .HugeCaps)=="table")and o9 .HugeCaps or F.HCAPS end function F.cosmic()local o_=D.info()return(o_ and type(o_.CosmicCaps)=="table")and o_.CosmicCaps or{StarWhale=0.1}end
function F.slots()local yJ=D.data()return tonumber(yJ and yJ.slots)or(3+(tonumber(O:GetAttribute("PetEquipBought"))or 0))
end function F.caps()local pa=D.info()return(pa and type(pa.Caps)=="table")and pa.Caps or F.CAPS end function F.value(yK,dV)
local kh=D.info()local dW=kh and kh.Pets[yK]if not(dW and type(dW.boost)=="table")then return nil end local dX
if type(kh.boostValue)=="function"then local KG,KH=pcall(kh.boostValue,yK,(dV~=""and dV)or nil)dX=KG and tonumber(KH)or nil
end if not dX then local ha=dW.boost.value or 0 dX=ha if dV=="Big"or dV=="Huge"then local yL=ha*(dV=="Huge"and 1.75 or 1.5)
dX=F.ROUND[dW.boost.kind]and math.max(ha+(dV=="Huge"and 2 or 1),math.floor(yL+0.5))or yL if dV=="Huge"and F.ROUND[dW.boost.kind]then dX=math.max(dX,math.max(ha+1,math.floor(ha*1.5+0.5))+1)end
end end return dW.boost.kind,dX,dW.boost.every end function F.stats(KI)local dY,pb,yM,hb={},{},{},{}local KJ=F.cosmic()
for Wb,e_ in ipairs(KI)do local aL,hc,yN=F.value(e_.name,e_.variant or"")if aL then if e_.variant=="Huge"then yM[F.CAPKEY[aL]or aL]=true end
if aL:sub(1,6)=="social"then pb[aL]=math.max(pb[aL]or 0,hc)elseif aL=="waxStir"or aL=="cashGift"then dY[aL]=(dY[aL]or 0)+hc*60/(yN or 60)
elseif aL=="luckyPull"then dY.luckyPull=(dY.luckyPull or 0)+hc/(yN or 10)else dY[aL]=(dY[aL]or 0)+hc if KJ[e_.name]then hb[aL]=hb[aL]or{}hb[aL][e_.name]=(hb[aL][e_.name]or 0)+hc end
end end end return dY,pb,yM,hb end function F.glazeGain(KK,ki)local hd,pc,Wc={0.003,0.0005,0.0002},{1.5,2,2.5},nil
local KL=hd[1]+hd[2]+hd[3]local KM=tonumber(O:GetAttribute("GuildUpGlaze"))or 0 local fa={}for kj=1,3 do fa[kj]=hd[kj]+KK*hd[kj]/KL+(kj==1 and KM or 0)end
local pd={fa[1]*(1-ki),fa[2]*(1-ki)+fa[1]*ki,fa[3]+fa[2]*ki}return pd[1]*(pc[1]-1)+pd[2]*(pc[2]-1)+pd[3]*(pc[3]-1)
end function F.score(kk,KN)local KO,KP,KQ=F.caps(),F.hcaps(),F.cosmic()local kl,km,KR,yO=F.stats(KN)local function pe(pf)return(KR[pf]and KP[pf])or KO[pf]or math.huge end
local function cg(kn)local pg,ph=kl[kn]or 0,pe(kn)local pj=math.min(pg,ph)if yO[kn]and pg>ph then local pk=0 for KS,KT in pairs(yO[kn])do pk=pk+math.min(KT,KQ[KS]or 0)end
pj=pj+math.min(pg-ph,pk)end return pj end local KU=(1+cg("income"))*(1+(km.socialIncome or 0))*(1+math.min(kl.cashGift or 0,pe("cashGiftPerMinute"))/60)
local KV=1+cg("luck")+(kl.luckyPull or 0)+(km.socialLuck or 0)local yP=KV*(1+cg("newFind"))*(1+cg("rollSpeed"))
local he=math.log(KU)local KW=math.max(tonumber(O:GetAttribute("WaxStations"))or 18,1)local pl=(1+cg("waxSpeed")+cg("longWax"))*(1+(km.socialWax or 0))
+math.min(kl.waxStir or 0,pe("waxStirPerMinute"))/60/KW local KX=1-(1-cg("headStart"))*(1-(km.socialHeadStart or 0))
if kk=="farm"then return he+0.7*math.log(yP)+(tonumber(y.FarmSpeed)or 0.1)*math.log(pl)end if kk=="full"then return he+0.4*math.log(pl)+0.02*math.log(yP)end
if kk=="glaze"then return F.glazeGain(cg("glaze"),cg("glazeUp"))+0.001*he end if kk=="wax"then return-math.log(1-0.5*KX)+0.001*he+0.001*math.log(pl)end
return he end function F.kinds(KY)local yQ,pm={},{}for Wd,hf in ipairs(KY)do local yR=hf.name.."|"..(hf.variant or"")
local cU=yQ[yR]if not cU then cU={name=hf.name,variant=hf.variant or"",n=0,ids={}}yQ[yR]=cU pm[#pm+1]=cU end cU.n=cU.n+1
cU.ids[#cU.ids+1]=hf.id end return pm end F.SIZE={[""]=0,Big=1,Huge=2}function F.sizeSum(KZ)local pn=0 for We,K0 in ipairs(KZ)do pn=pn+(F.SIZE[K0 .variant or""]or 0)end return pn end
function F.bestKinds(yS,cj,K1,yT,po)local aZ,cV={},{}local K2=not po and y.HugeFirst~=false local function pp(K3)
local yU,hg={},{}for K4,pq in ipairs(K3)do yU[K4]=cj[pq]hg[pq]=(hg[pq]or 0)+1 end local dZ=F.score(yS,yU)if yT then for K5,K6 in pairs(hg)do dZ=dZ+1e-7*math.min(K6,yT[K5]or 0)end end
if K2 then for K7,K8 in pairs(hg)do dZ=dZ+3e-7*K8*(F.SIZE[cj[K7].variant]or 0)end end if po then for K9,K_ in pairs(hg)do dZ=dZ-1e-8*K_*po[cj[K9].variant]end end
return dZ end for Wf=1,K1 do local hh,ps for ko=1,#cj do if(cV[ko]or 0)<cj[ko].n then aZ[#aZ+1]=ko local yV=pp(aZ)
aZ[#aZ]=nil if not ps or yV>ps+1e-12 then hh,ps=ko,yV end end end if not hh then break end cV[hh]=(cV[hh]or 0)+1
aZ[#aZ+1]=hh if#cj>40 then task.wait()end end for Wg=1,6 do task.wait()local yW,yX=false,pp(aZ)for pt=1,#aZ do
for fb=1,#cj do local kp=aZ[pt]if fb~=kp and(cV[fb]or 0)<cj[fb].n then aZ[pt]=fb local yY=pp(aZ)if yY>yX+1e-9 then cV[kp],cV[fb],yX,yW=cV[kp]-1,(cV[fb]or 0)+1,yY,true
else aZ[pt]=kp end end end end if not yW then break end end local yZ={}for La,Lb in ipairs(aZ)do yZ[La]=cj[Lb]end
return aZ,F.score(yS,yZ)end function F.best(Lc,Ld,Le,kq)kq=kq or{}local pu=F.kinds(Ld)local pv={}for y0,Lf in ipairs(pu)do for Wh,Lg in ipairs(Lf.ids)do if kq[tostring(Lg)]then pv[y0]=(pv[y0]or 0)+1 end end end
local Lh,Li=F.bestKinds(Lc,pu,Le,pv)local pw,px={},{}for Wi,Lj in ipairs(Lh)do local y1,hi=pu[Lj],nil for Wj,py in ipairs(y1 .ids)do if kq[tostring(py)]and not pw[py]then hi=py break end end
if not hi then for Wk,y2 in ipairs(y1 .ids)do if not pw[y2]then hi=y2 break end end end pw[hi]=true px[#px+1]=tostring(hi)
end return px,Li end function F.dream()local y3=D.info()if not(y3 and type(y3 .Pets)=="table")then return nil end
local pz=F.slots()local y4=F.needFor("").."|"..F.needFor("Big").."|"..pz.."|"..y.TeamNormal..y.TeamFull..y.TeamGlaze..y.TeamWax..tostring(y.DreamAllHuge).."|"..tostring(y.FarmSpeed)
if F.dreamSig==y4 and F.dreamT then return F.dreamT end if F.dreaming then return F.dreamT end F.dreaming=true
local Lp=pcall(function()local kr={}for Wl,Lk in ipairs(D.order())do for Wm,Ll in ipairs(y.DreamAllHuge~=false and{"Huge"}or{"","Big","Huge"})do kr[#kr+1]={name=Lk,variant=Ll,n=pz,ids={}}end
end local hj,pA={},{}for Wn,kt in ipairs(F.ROLES)do if y[kt[1]]~=""then local Lm,Ln=F.bestKinds(kt[2],kr,pz,nil,{[""]=1,Big=F.unit("Big"),Huge=F.unit("Huge")})
local pB,ku={},{}for Wo,y5 in ipairs(Lm)do pB[y5]=(pB[y5]or 0)+1 end for Lo,pC in pairs(pB)do local cW=kr[Lo]
hj[cW.name]=hj[cW.name]or{[""]=0,Big=0,Huge=0}hj[cW.name][cW.variant]=math.max(hj[cW.name][cW.variant],pC)ku[#ku+1]=(pC>1 and(pC.."x ")or"")..D.nice(cW.name,cW.variant)
end table.sort(ku)pA[#pA+1]={role=kt[2],team=y[kt[1]],names=ku,score=Ln}end end F.dreamT,F.dreamTeams,F.dreamSig=hj,pA,y4
end)F.dreaming=false if not Lp then F.dreamSig=nil end return F.dreamT end function F.owned(kv)local y6,pD={},{}
for Wp,Lq in ipairs(kv and kv.arriving or{})do y6[tostring(Lq)]=true end for Wq,cX in ipairs(kv and kv.pets or{})do
if not y6[tostring(cX.id)]then pD[#pD+1]={id=tostring(cX.id),name=cX.name,variant=cX.variant or"",named=cX.named or cX.locked or(cX.nickname and cX.nickname~="")}
end end return pD end function F.have(y7,Lr,Ls)local bR={[""]=0,Big=0,Huge=0}local y8={}for Wr,hl in ipairs(F.owned(Lr))do
y8[hl.id]=true if hl.name==y7 and bR[hl.variant]then bR[hl.variant]=bR[hl.variant]+1 end end if Ls then for Ws,fc in ipairs(D.recent or{})do
if fc.name==y7 and not y8[fc.id]and H()-fc.at<20 and bR[fc.variant or""]then bR[fc.variant or""]=bR[fc.variant or""]+1 end
end end return bR,bR[""]+bR.Big*F.unit("Big")+bR.Huge*F.unit("Huge")end function F.goal(y9)local y_=y.Pets[y9]
if y_ and tonumber(y_.f)==-1 then return nil,0 end local za=F.dream()local hm=za and za[y9]if not hm then return nil,0 end
return hm,hm[""]+hm.Big*F.unit("Big")+hm.Huge*F.unit("Huge")end function F.wantMore(pE,Wt,zb)if not zb then return true end
local pF=y.Pets[pE]if pF and(tonumber(pF.f)==-1 or pF.s)then return true end local Lt,Lu=F.goal(pE)if not Lt then return true end
local Wu,Lv=F.have(pE,zb,true)return Lv<Lu+F.need()end function F.status(hn,zc)if not zc then return nil end local zd=y.Pets[hn]
if zd and tonumber(zd.f)==-1 then return"KEEP: never fused"end local d0,ze=F.goal(hn)if not d0 then return F.dream()and"in no best team: bought as ticked"or nil end
local pG,Lw=F.have(hn,zc)local d1={}if d0 .Huge>0 then d1[#d1+1]=("Huge %d/%d"):format(pG.Huge,d0 .Huge)end if d0 .Big>0 then d1[#d1+1]=("Big %d/%d"):format(pG.Big,d0 .Big)end
if d0[""]>0 then d1[#d1+1]=("plain %d/%d"):format(pG[""],d0[""])end local Lx=F.blocked and F.blocked[hn]and(" | "..F.blocked[hn])or""
return("%s | %d/%d copies%s"):format(table.concat(d1," "),math.min(Lw,ze),ze,Lx)end function F.wear(pH)local pI={}
for Wv,Ly in ipairs(pH)do pI[tostring(Ly)]=true end for Ww=1,3 do local fd=D.data()if not fd then return false end
for Wx,zf in ipairs(fd.equipped or{})do if not pI[tostring(zf)]then D.call("unequip",zf)task.wait(0.3)end end
fd=D.data()local zg={}for Wy,Lz in ipairs(fd.equipped or{})do zg[tostring(Lz)]=true end for Wz,zh in ipairs(pH)do
if not zg[tostring(zh)]then D.call("equip",zh)task.wait(0.3)end end task.wait(0.4)fd=D.data()local pJ,zi=0,true
for WA,LA in ipairs(fd.equipped or{})do pJ=pJ+1 if not pI[tostring(LA)]then zi=false end end if zi and pJ==#pH then return true end
end return false end function F.saveTeam(zj,zk)if not F.wear(zk)then return false,"could not put the pets on"end
local LB=J.teams()local d2 for LC,LD in ipairs(LB)do if LD.name==zj then d2=LC break end end local fe if d2 then
fe=D.call("teamSave",d2)else fe=D.call("teamNew")if type(fe)=="table"and fe.ok and fe.index then d2=fe.index task.wait(0.3)
D.call("teamRename",{index=d2,name=zj})end end task.wait(0.4)local pK=D.data()local zl=pK and pK.teams and d2 and pK.teams[d2]
if not zl then return false,"the game did not save it"end local zm={}for WB,LE in ipairs(zl.pets or{})do zm[tostring(LE)]=true end
for WC,LF in ipairs(zk)do if not zm[tostring(LF)]then return false,"saved, but not with these pets"end end return true
end F.ROLES={{"TeamNormal","farm"},{"TeamFull","full"},{"TeamGlaze","glaze"},{"TeamWax","wax"}}function F.quiet()
if J.placing or J.glazeSoon()then return false end local LG=D.srv()for WD,LH in ipairs(J.list or{})do if LH.ends-LG<(y.GlazeLead or 45)+90 then return false end end
return true end function F.plan()local ho=D.data()if not ho then return{}end local zn={}for WE,LI in ipairs(ho.arriving or{})do zn[tostring(LI)]=true end
local hp={}for WF,kw in ipairs(ho.pets or{})do if not zn[tostring(kw.id)]then hp[#hp+1]={id=tostring(kw.id),name=kw.name,variant=kw.variant or""}end
end local pL={}for WG,zo in ipairs(hp)do pL[zo.id]=zo end local zp=tonumber(ho.slots)or 3 local pM,zq={},{}for WH,kx in ipairs(F.ROLES)do
local hq=y[kx[1]]if hq~=""and not zq[hq]then zq[hq]=true local pN,ff,zr={},{},false for WI,zs in ipairs(ho.teams or{})do
if zs.name==hq then for WJ,LJ in ipairs(zs.pets or{})do local pO=pL[tostring(LJ)]if pO then pN[pO.id]=true ff[#ff+1]=pO else zr=true end
end end end local ky,pP=F.best(kx[2],hp,zp,pN)local pQ=F.score(kx[2],ff)local zt=#ky==#ff for WK,LK in ipairs(ky)do if not pN[LK]then zt=false end end
local pR={}for WL,LL in ipairs(ky)do pR[#pR+1]=pL[tostring(LL)]end local LM=y.HugeFirst~=false and F.sizeSum(pR)>F.sizeSum(ff)and pP>=pQ-1e-6
if not zt and(zr or#ff<math.min(zp,#hp)or pP>pQ+1e-4 or LM)then pM[#pM+1]={team=hq,role=kx[2],ids=ky,gain=pP-pQ}
end end end return pM end function F.rebuild(LN)local zu=F.plan()if#zu==0 then F.buildMsg="teams are already the best your pets allow"return true end
if not F.quiet()then F.buildMsg="a wax finishes soon - rebuilding the teams after it"return false end J.editing,J.editingSince=true,H()
local kz=true local LR,LS=pcall(function()for WM,hr in ipairs(zu)do local LO,LP=F.saveTeam(hr.team,hr.ids)local zv=D.data()
local pS={}for WN,LQ in ipairs(hr.ids)do for WO,pT in ipairs(zv and zv.pets or{})do if tostring(pT.id)==LQ then pS[#pS+1]=D.nice(pT.name,pT.variant)end
end end if LO then K(("TEAM %s rebuilt (%s): %s"):format(hr.team,LN or"pets changed",table.concat(pS,", ")))else kz=false K(("TEAM %s: %s"):format(hr.team,tostring(LP)))end
end end)J.editing,J.nextTry=false,0 if not LR then kz=false K("TEAM BUILD ERR "..tostring(LS))end F.builds=F.builds+1
F.buildMsg=kz and("teams rebuilt "..os.date("%H:%M"))or"a team could not be saved - see the log"return kz end
function F.roleScores(zw)local cY={}for WP,zx in ipairs(zw)do cY[#cY+1]=zx.name..zx.variant end table.sort(cY)
cY=table.concat(cY,",")F.rsCache=F.rsCache or{}if F.rsCache[cY]then return F.rsCache[cY]end local LT,LU,pU=F.kinds(zw),F.slots(),{}
for WQ,pV in ipairs(F.ROLES)do if y[pV[1]]~=""then local WR,LV=F.bestKinds(pV[2],LT,LU)pU[pV[2]]=LV end end F.rsN=(F.rsN or 0)+1
if F.rsN>40 then F.rsCache,F.rsN={},0 end F.rsCache[cY]=pU return pU end function F.noLoss(zy,LW,LX,LY)local zz,hs={},{}
for WS,LZ in ipairs(LW)do zz[LZ]=true end for WT,zA in ipairs(zy)do if not zz[zA.id]then hs[#hs+1]=zA end end
hs[#hs+1]={id="new",name=LX,variant=LY}local L0,zB=F.roleScores(zy),F.roleScores(hs)local zC=false for pW,zD in pairs(L0)do
if(zB[pW]or-math.huge)<zD-1e-6 then return false,pW end if(zB[pW]or 0)>zD+1e-6 then zC=true end end return true,zC
end F.ROLENAME={farm="farm",full="full",glaze="glaze",wax="wax"}function F.fuseTick()if not y.AutoFuse or J.editing then return end
local ht=D.data()if not ht then return end local zE=F.owned(ht)local kA,hu={},{}for WU,L1 in ipairs(ht.teams or{})do for WV,L2 in ipairs(L1 .pets or{})do kA[tostring(L2)]=true end end
for WW,L3 in ipairs(ht.equipped or{})do hu[tostring(L3)]=true end F.failUntil,F.blocked=F.failUntil or{},{}for WX,bc in ipairs(D.order())do
local kB=F.goal(bc)if kB then local pX=F.have(bc,ht)for WY,ck in ipairs({"Big",""})do local fg,pY=F.nextOf(ck),F.needFor(ck)
local L4=(ck=="Big"and pX.Huge<kB.Huge)or(ck==""and pX.Big<kB.Big+F.needFor("Big")*math.max(0,kB.Huge-pX.Huge))
local hv={}for WZ,pZ in ipairs(zE)do if pZ.name==bc and pZ.variant==ck then hv[#hv+1]=pZ end end if L4 and#hv>=pY and H()>=(F.failUntil[bc..ck]or 0)then
table.sort(hv,function(kC,kD)local zF=(hu[kC.id]and 4 or 0)+(kA[kC.id]and 2 or 0)+(kC.named and 1 or 0)local zG=(hu[kD.id]and 4 or 0)+(kA[kD.id]and 2 or 0)+(kD.named and 1 or 0)
if zF~=zG then return zF<zG end return kC.id<kD.id end)local d3,p0,zH={},{},false for fh=1,pY do d3[fh]=hv[fh].id
if hu[d3[fh]]then p0[#p0+1]=d3[fh]end if hu[d3[fh]]or kA[d3[fh]]then zH=true end end local L5,zI=F.noLoss(zE,d3,bc,fg)
if not L5 then F.blocked[bc]=("%s waits: it would weaken the %s team now"):format(fg,F.ROLENAME[zI]or tostring(zI))
elseif zH and not F.quiet()then F.blocked[bc]=fg.." fuse waits for a quiet moment"F.fuseMsg=("%s %s waits: a wax finishes soon"):format(fg,D.nice(bc))
return else J.editing,J.editingSince=true,H()for W0,L6 in ipairs(p0)do D.call("unequip",L6)task.wait(0.3)end local kE=D.call("fuse",{ids=d3})
J.editing,J.nextTry=false,0 if type(kE)=="table"and kE.ok then F.fused=F.fused+1 F.dirtyAt=H()K(("FUSED %d %s -> %s"):format(pY,D.nice(bc,ck),D.nice(bc,fg)))
F.fuseMsg=("fused a %s %s"):format(D.nice(bc,fg),os.date("%H:%M"))else F.failUntil[bc..ck]=H()+120 K(("fuse %s failed: %s"):format(D.nice(bc,ck),type(kE)=="table"and tostring(kE.reason or"no reason given")or"no answer"))
end return end end end end end end function F.tick()pcall(F.fuseTick)if not y.AutoBuild or not y.Teams then return end
local zJ=D.data()if not zJ then return end local d4={}for W1,L7 in ipairs(zJ.pets or{})do d4[#d4+1]=tostring(L7 .id)end
table.sort(d4)d4=table.concat(d4,",")if d4~=F.sig then F.sig,F.dirtyAt=d4,H()end local L8=(F.dirtyAt and H()-F.dirtyAt>8)or H()-(F.lastBuild or 0)>900
if L8 and not J.editing then local L9=F.rebuild(F.dirtyAt and"pets changed"or"check")if L9 then F.dirtyAt,F.lastBuild=nil,H()end
end end o.bb,o.fx,o.post,o.hud=setmetatable({},{__mode="k"}),setmetatable({},{__mode="k"}),{},{}o.watch=setmetatable({},{__mode="k"})
o.mem,o.memPeak,o.fps=0,0,0 function o.isFx(d5)return d5:IsA("ParticleEmitter")or d5:IsA("Trail")or d5:IsA("Beam")or d5:IsA("Fire")or d5:IsA("Smoke")
or d5:IsA("Sparkles")or d5:IsA("Light")end function o.muteOne(cl)if not y.Lite or not cl.Parent then return end
local kF=(cl:IsA("BillboardGui")and o.bb)or(o.isFx(cl)and o.fx)or nil if not kF or kF[cl]~=nil then return end
if kF==o.fx and o.gameLow and not cl:IsA("Beam")then return end kF[cl]=cl.Enabled if cl.Enabled then cl.Enabled=false end
end function o.sweep()if o.sweeping then return end o.sweeping=true pcall(o.sweepRun)o.sweeping=false end function o.sweepRun()
local p1={}for W2,L_ in ipairs({o.bb,o.fx})do for Ma in pairs(L_)do p1[#p1+1]=Ma end end local zK=os.clock()for Mb,hw in ipairs(p1)do
if y.Lite and hw.Parent and hw.Enabled then local Mc=o.bb[hw]~=nil and o.bb or o.fx Mc[hw]=true hw.Enabled=false
end if Mb%200==0 and os.clock()-zK>0.002 then task.wait()zK=os.clock()end end end function o.lite(zL)y.Lite=zL
if zL then task.spawn(function()for Md,Me in ipairs(aw:GetDescendants())do if not y.Lite then return end pcall(o.muteOne,Me)
if Md%600==0 then task.wait()end end end)if not o.addConn then o.queue,o.muteI={},1 o.addConn=aA(aw.DescendantAdded:Connect(function(p2)
if y.Lite and(p2:IsA("BillboardGui")or o.isFx(p2))then o.queue[#o.queue+1]=p2 end end))end local p3=game:GetService("Lighting")
for W3,hx in ipairs(p3:GetChildren())do if hx:IsA("PostEffect")and hx.Enabled and o.post[hx]==nil then o.post[hx]=true hx.Enabled=false end
end pcall(function()o.oldShadows=o.oldShadows==nil and p3 .GlobalShadows or o.oldShadows p3 .GlobalShadows=false end)
pcall(function()o.oldDeco=o.oldDeco==nil and aw.Terrain.Decoration or o.oldDeco aw.Terrain.Decoration=false end)
task.spawn(o.extras,true)else o.extras(false)for W4,Mf in pairs(o.watch)do pcall(function()Mf:Disconnect()end)end
for zM,Mg in pairs(o.bb)do pcall(function()if zM.Parent then zM.Enabled=Mg end end)end for zN,Mh in pairs(o.fx)do pcall(function()if zN.Parent then zN.Enabled=Mh end end)end
for zO in pairs(o.post)do pcall(function()if zO.Parent then zO.Enabled=true end end)end o.bb,o.fx=setmetatable({},{__mode="k"}),setmetatable({},{__mode="k"})
o.watch,o.post,o.queue,o.muteI=setmetatable({},{__mode="k"}),{},{},1 local Mi=game:GetService("Lighting")if o.oldShadows~=nil then pcall(function()Mi.GlobalShadows=o.oldShadows end)o.oldShadows=nil end
if o.oldDeco~=nil then pcall(function()aw.Terrain.Decoration=o.oldDeco end)o.oldDeco=nil end end end function o.fxPatch(zP)
local Mj,p4=pcall(function()return require(aq:FindFirstChild("Packages"):FindFirstChild("ClientEffects"))end)
if not Mj or type(p4)~="table"then return end if zP and not o.ceOld then o.ceOld={}for W5,zQ in ipairs({"Fireworks","Confetti"})do
local kG=p4[zQ]if type(kG)=="table"and type(kG.Play)=="function"then o.ceOld[zQ]=kG.Play pcall(function()kG.Play=function()return{Pieces={},Destroyed=true,Destroy=function()end}end end)
end end elseif not zP and o.ceOld then for Mk,Ml in pairs(o.ceOld)do pcall(function()p4[Mk].Play=Ml end)end o.ceOld=nil
end end function o.topsFind()if o.tc then return o.tc end if type(getgc)~="function"or type(hookfunction)~="function"then return nil end
local p5,kH for W6,hy in ipairs(getgc(false))do if type(hy)=="function"and(type(islclosure)~="function"or islclosure(hy))then
local Mm,zR,zS=pcall(debug.info,hy,"sn")if Mm and type(zR)=="string"and zR:find("ToppingCullHandler",1,true)then
if zS=="poll"then p5=hy elseif zS=="retarget"then kH=hy end end end end if not(p5 and kH)then return nil end local Mn,kI=pcall(debug.getupvalues,kH)
local zT=Mn and type(kI)=="table"and kI[3]if type(zT)~="function"or debug.info(zT,"n")~="targetFor"or(kI[1]~=nil and type(kI[1])~="number")then return nil end
o.tc={poll=p5,re=kH}return o.tc end function o.tops(zU)local bi=o.topsFind()if not bi then return false end if zU and not bi.old then
local Mo,Mp=pcall(hookfunction,bi.poll,function()end)if not Mo then return false end bi.old=Mp pcall(debug.setupvalue,bi.re,1,-1000)
pcall(bi.re)elseif not zU and bi.old then local Mq=type(restorefunction)=="function"and pcall(restorefunction,bi.poll)
if not Mq then pcall(hookfunction,bi.poll,bi.old)end bi.old=nil pcall(bi.poll)end return true end o.lit,o.boardsOff={},{}
function o.lights(Mr)local zV=aw:FindFirstChild("Plots")local zW=os.clock()if Mr then for W7,Ms in ipairs(zV and zV:GetChildren()or{})do
local zX=Ms:FindFirstChild("SkinProps")local zY=zX and zX:FindFirstChild("FairyLights")for W8,zZ in ipairs(zY and zY:GetChildren()or{})do
for W9,hz in ipairs(zZ:GetChildren())do if hz:IsA("BasePart")and(hz.Name=="Bulb"or hz.Name=="Wire")then o.lit[hz]=zZ hz.Parent=nil end
end if os.clock()-zW>0.002 then task.wait()zW=os.clock()end end end for W_,Mt in ipairs({"Leaderboards","ClanBoard"})do
local p6=aw:FindFirstChild(Mt)if p6 then o.boardsOff[p6]=true p6 .Parent=nil end end else for Mu,z0 in pairs(o.lit)do pcall(function()if z0 .Parent then Mu.Parent=z0 end end)end
for z1 in pairs(o.boardsOff)do pcall(function()if not z1 .Parent then z1 .Parent=aw end end)end o.lit,o.boardsOff={},{}
end end o.reel={}function o.rollFx(Mv)if Mv then local z2=aq:FindFirstChild("Remotes")if not z2 or type(getconnections)~="function"then return end
for Xa,Mw in ipairs({"SquishyRollAnimation","CountSquishyStack"})do local z3=z2:FindFirstChild(Mw)local z4,z5=false,nil
if z3 then z4,z5=pcall(getconnections,z3 .OnClientEvent)end for Xb,kJ in ipairs(z4 and z5 or{})do local p7=""
pcall(function()p7=debug.info(kJ.Function,"s")end)if type(p7)=="string"and p7:find("SquishyHandler",1,true)and not o.reel[kJ]then
if pcall(function()kJ:Disable()end)then o.reel[kJ]=true end end end end else for Mx in pairs(o.reel)do pcall(function()Mx:Enable()end)end
o.reel={}end end o.quiet={}function o.quietPlots(My)if not My then for Xc,Mz in pairs(o.quiet)do pcall(function()Mz:Enable()end)end
o.quiet={}return end if type(getconnections)~="function"then return end local function p8(MA,MB)local MC,MD=pcall(getconnections,MA)
for Xd,kK in ipairs(MC and MD or{})do local p9=""pcall(function()p9=debug.info(kK.Function,"s")end)local p_=kK.Function
if p_ and type(p9)=="string"and p9:find(MB,1,true)and not o.quiet[p_]then if pcall(function()kK:Disable()end)then o.quiet[p_]=kK end
end end end local z6=aw:FindFirstChild("Plots")for Xe,kL in ipairs(z6 and z6:GetChildren()or{})do if kL~=j.plot then
p8(kL:GetAttributeChangedSignal("StackBandScale"),"ToppingCullHandler")local z7,z8=kL:FindFirstChild("WaxStations"),kL:FindFirstChild("SquishyStack")
if z7 then p8(z7 .DescendantAdded,"LocalToppingsHandler")end if z8 then p8(z8 .ChildAdded,"LocalToppingsHandler")end
end end end function o.litPrune()for z9,ME in pairs(o.lit)do if not ME:IsDescendantOf(game)then o.lit[z9]=nil pcall(function()z9:Destroy()end)end
end end function o.passText()local aM=function(MF)return O:GetAttribute(MF)end local qa={}local function cZ(MG,MH)qa[#qa+1]=(MG and"[x] "or"[  ] ")..MH end
cZ(aM("VIP")==true,"VIP: money x1.5, offline +50%")cZ(aM("AutoRoll")==true,"Auto Roll: the farm sets what it stops on"..(aM("AutoRoll")==true and""or" (without it nothing rolls: the farm never pulls)"))
local MI=aM("SuperFastWax")==true and"Super Fast Wax: waxes take half the time"or(aM("FastWax")==true and"Fast Wax: waxes take 2/3 of the time")or"Fast Wax / Super Fast Wax: no"
cZ(aM("FastWax")==true or aM("SuperFastWax")==true,MI.." (the farm times by the game's own timers)")local z_=(aM("FusePass")==true and"Fuse Pass")or(aM("FusePass4")==true and"Fuse Pass 4")or(aM("FusePass5")==true and"Fuse Pass 5")or nil
cZ(z_~=nil,("%s: %d per fuse, %d Bigs -> Huge"):format(z_ or"Fuse pass",F.needFor(""),F.needFor("Big")))local kM=D.data()
local MJ=tonumber(kM and kM.maxOwned)or 60 cZ(aM("PetInventory50")==true or aM("PetInventory100")==true,("Pet bag: %d / %d pets%s"):format(kM and#(kM.pets or{})or 0,MJ,(aM("PetInventory50")==true and aM("PetInventory100")==true)and" (both bag passes)"or""))
local Aa=tonumber(aM("PetEquipBought"))or 0 cZ(Aa>0,("Pet slots: %d worn (%d of 3 extra slots bought)"):format(F.slots(),Aa))
local Ab=tonumber(aM("PetWishCredits"))or 0 if Ab>0 then cZ(true,("%d free wishes: used before cash"):format(Ab))end
local Ac=tonumber(aM("FinishAllCredits"))or 0 if Ac>0 then cZ(true,("%d finish-all credits (yours to use)"):format(Ac))end
return table.concat(qa,"\n")end function o.extras(kN)pcall(o.quietPlots,kN and j.plot~=nil)pcall(o.fxPatch,kN)
pcall(o.tops,kN)pcall(o.lights,kN)end o.MINE={SABFarmGui=true,SABToggle=true,SABError=true,SAB_Bridge=true,SABBlack=true}
function o.hideHud(Ad)y.HideHud=Ad local qb=O:FindFirstChildOfClass("PlayerGui")if not qb then return end if Ad then
for Xf,hA in ipairs(qb:GetChildren())do if hA:IsA("ScreenGui")and not o.MINE[hA.Name]and hA.Enabled then o.hud[hA]=true hA.Enabled=false end
end if not o.hudConn then o.hudConn=aA(qb.ChildAdded:Connect(function(hB)if y.HideHud and hB:IsA("ScreenGui")and not o.MINE[hB.Name]then
task.defer(function()if y.HideHud and hB.Enabled then o.hud[hB]=true hB.Enabled=false end end)end end))end else
for Ae in pairs(o.hud)do pcall(function()if Ae.Parent then Ae.Enabled=true end end)end o.hud={}end end o.CAPS={0,30,15,10}
function o.cap(qc)y.FpsCap=qc local Af=(type(setfpscap)=="function"and setfpscap)or(type(set_fps_cap)=="function"and set_fps_cap)
if not Af then return false end return pcall(Af,qc==0 and 60 or qc)end o.unseen=setmetatable({},{__mode="k"})
function o.hideOne(aG)if aG:IsA("BasePart")or aG:IsA("Decal")or aG:IsA("Texture")then if aG.Transparency<1 then o.unseen[aG]=aG.Transparency aG.Transparency=1 end
elseif aG:IsA("BillboardGui")or aG:IsA("SurfaceGui")or aG:IsA("ParticleEmitter")or aG:IsA("Beam")or aG:IsA("Trail")or aG:IsA("Light")or aG:IsA("Fire")or aG:IsA("Smoke")or aG:IsA("Sparkles")then
if aG.Enabled then o.unseen[aG]=true aG.Enabled=false end end end function o.notMine(MK)return y.HideMine or(j.plot and not MK:IsDescendantOf(j.plot))end
o.hideQ,o.hideI={},1 o.dropQ,o.dropI,o.dropped,o.dropSeen={},1,0,setmetatable({},{__mode="k"})function o.dropIt(kO)
local qe=kO.Parent local qf=qe and qe.Name=="SquishyStack"and qe.Parent if qf and qf~=j.plot and j.plot and qf.Parent==j.plot.Parent and not o.dropSeen[kO]then
o.dropSeen[kO]=true o.dropQ[#o.dropQ+1]={kO,H()+3}end end function o.dropScan()local Ag=j.plot and j.plot.Parent
if not(y.HideBases and Ag)then return end for Xg,Ah in ipairs(Ag:GetChildren())do local Ai=Ah~=j.plot and Ah:FindFirstChild("SquishyStack")
for Xh,ML in ipairs(Ai and Ai:GetChildren()or{})do o.dropIt(ML)end end end function o.dropStep(MM)local qg=o.dropQ
while o.dropI<=#qg and os.clock()-MM<0.003 do local qh=qg[o.dropI]if qh[2]>H()then break end o.dropI=o.dropI+1
if y.HideBases and qh[1].Parent then pcall(function()qh[1]:Destroy()end)o.dropped=o.dropped+1 end end if o.dropI>#qg then o.dropQ,o.dropI={},1 end
end function o.hideStep()local qi=os.clock()local hC=o.queue if y.Lite and hC and#hC>0 then o.muteI=o.muteI or 1
while o.muteI<=#hC and os.clock()-qi<0.0015 do pcall(o.muteOne,hC[o.muteI])o.muteI=o.muteI+1 end if o.muteI>#hC then o.queue,o.muteI={},1 end
end if o.dropI<=#o.dropQ then pcall(o.dropStep,qi)end local kP=o.hideQ if o.hideI>#kP then return end while o.hideI<=#kP and os.clock()-qi<0.004 do
local qj=kP[o.hideI]o.hideI=o.hideI+1 if y.HideBases and qj.Parent and o.notMine(qj)then pcall(o.hideOne,qj)end
end if o.hideI>#kP then o.hideQ,o.hideI={},1 end end o.BASES={[0]="BASES: ALL DRAWN","BASES: OTHERS HIDDEN","BASES: ALL HIDDEN"}
function o.basesMode()return y.HideBases and(y.HideMine and 2 or 1)or 0 end function o.setBases(Aj)if y.HideBases then o.bases(false)end
y.HideMine=Aj==2 if Aj>0 then o.bases(true)end end function o.bases(Ak)y.HideBases=Ak local qk=aw:FindFirstChild("Plots")
if not qk then return end if Ak then task.spawn(function()local ql=0 for Xi,kQ in ipairs(qk:GetChildren())do local Al=kQ~=j.plot and j.plot and kQ:FindFirstChild("SquishyStack")
for Xj,MN in ipairs(Al and Al:GetChildren()or{})do o.dropIt(MN)end if kQ~=j.plot or y.HideMine then for Xk,MO in ipairs(kQ:GetDescendants())do
if not y.HideBases then return end pcall(o.hideOne,MO)ql=ql+1 if ql%600==0 then task.wait()end end end end end)
if not o.basesConn then o.basesConn=aA(qk.DescendantAdded:Connect(function(fi)if y.HideBases and o.notMine(fi)then
pcall(o.hideOne,fi)o.hideQ[#o.hideQ+1]=fi if fi.Parent and fi.Parent.Name=="SquishyStack"then o.dropIt(fi)end
end end))end else for qm,Am in pairs(o.unseen)do pcall(function()if not qm.Parent then return end if type(Am)=="number"then qm.Transparency=Am else qm.Enabled=true end
end)end o.unseen=setmetatable({},{__mode="k"})end end function o.blackOn(MP)local qo=O:FindFirstChildOfClass("PlayerGui")
local bS=qo and qo:FindFirstChild("SABBlack")if not MP then if bS then bS:Destroy()end return end if bS then return end
bS=Instance.new("ScreenGui")bS.Name,bS.ResetOnSpawn,bS.IgnoreGuiInset,bS.DisplayOrder="SABBlack",false,true,-1000
local fj=Instance.new("Frame")fj.Name,fj.Size,fj.BorderSizePixel="Black",UDim2 .fromScale(1,1),0 fj.BackgroundColor3,fj.BackgroundTransparency=Color3 .new(0,0,0),0
fj.Parent=bS bS.Parent=qo end function o.render(qp)y.NoRender=qp pcall(function()game:GetService("RunService"):Set3dRenderingEnabled(not qp)end)
pcall(o.blackOn,qp and y.RenderBlack~=false)end o.CALM={"LocalScript.SquishyHandler","LocalScript.GlazeHandler","LocalScript.ConveyorHandler","LocalScript.DeckHandler",
"PetHandler.Walker","PetHandler.Animator","PetHandler.Meadow","FloorTeleportHandler.SignDodge","BaseSkinHandler.Cannon","BaseSkinHandler.TeleportPads"}
o.calmed,o.calmedF={},setmetatable({},{__mode="k"})function o.calmScan()if not y.Calm or type(getconnections)~="function"then return 0 end
local MQ=game:GetService("RunService")local qq=0 for Xl,MR in ipairs({"RenderStepped","PreRender","Heartbeat","Stepped"})do
local MS,An=pcall(function()return MQ[MR]end)local Ao,qr=false,nil if MS and An then Ao,qr=pcall(getconnections,An)end
if Ao and type(qr)=="table"then for Xm,kR in ipairs(qr)do local qs=""pcall(function()local Ap=getfenv(kR.Function).script qs=Ap and Ap:GetFullName()or""end)
if qs~=""then for Xn,MT in ipairs(o.CALM)do if qs:find(MT,1,true)then local qt=kR.Function if qt and not o.calmedF[qt]and pcall(function()kR:Disable()end)then
o.calmedF[qt]=true o.calmed[#o.calmed+1]=kR qq=qq+1 end break end end end end end end if#o.calmed>200 then local qu={}for MU=#o.calmed-49,#o.calmed do qu[#qu+1]=o.calmed[MU]end o.calmed=qu
end return qq end function o.walker()local MV,qv=pcall(function()return require(O.PlayerScripts.LocalScript.PetHandler.Walker)end)
return(MV and type(qv)=="table"and type(qv.walkTo)=="function")and qv or nil end function o.walkers(MW)local Aq={}
local MX,MY=pcall(debug.getupvalues,MW.destroy)for Xo,Ar in ipairs(MX and MY or{})do if type(Ar)=="table"then
for kS in pairs(Ar)do if type(kS)=="table"and rawget(kS,"model")~=nil and rawget(kS,"position")~=nil then Aq[kS]=true end end
end end return Aq end function o.walkPatch(As)local hD=o.walker()if not hD then return 0 end if As and not o.wkOld then
local At=hD.walkTo o.wkOld=At hD.walkTo=function(hE,hF,MZ,qw)local M0=hF~=nil and pcall(function()return hF.X+hF.Z end)
if not y.Calm or not M0 then return At(hE,hF,MZ,qw)end hE.target,hE.onArrive=nil,nil pcall(function()hE:teleport(hF)hE:render(0)end)
if qw then task.spawn(qw)end end elseif not As then if o.wkOld then hD.walkTo,o.wkOld=o.wkOld,nil end return 0
end local qx=0 for bd in pairs(o.walkers(hD))do if bd.target and not bd.destroyed then local Au=bd.model and bd.model:FindFirstChild("Body")and bd.model.Body:FindFirstChild("PetBillboard")
local Av=Au and Au:FindFirstChild("TimerLabel",true)if Av and tostring(Av.Text):find("'s plot!",1,true)then pcall(function()bd:destroy()end)
pcall(function()bd.model:Destroy()end)else local M1,Aw=bd.target,bd.onArrive bd.target,bd.onArrive=nil,nil pcall(function()bd:teleport(M1)bd:render(0)end)
if Aw then task.spawn(Aw)end end qx=qx+1 end end return qx end function o.calm(Ax)y.Calm=Ax if Ax then local M2=o.calmScan()
local qy=0 pcall(function()qy=o.walkPatch(true)end)K(("NO ANIMATIONS: %d of the game's animation loops switched off%s"):format(M2,qy>0 and(", "..qy.." stuck pet walks cleared")or""))
else for Xp,M3 in ipairs(o.calmed)do pcall(function()M3:Enable()end)end o.calmed,o.calmedF={},setmetatable({},{__mode="k"})
pcall(o.walkPatch,false)end end function o.restoreAll()pcall(o.unpin)pcall(o.calm,false)if y.HideBases then pcall(o.bases,false)end
if Q.arPaused then pcall(Q.resume,"script stopped")end pcall(o.lite,false)pcall(o.hideHud,false)pcall(function()game:GetService("RunService"):Set3dRenderingEnabled(true)end)
pcall(o.blackOn,false)if(y.FpsCap or 0)~=0 then pcall(o.cap,0)end end function o.rejoinSame(Ay)if j.rejoining then return end
K("REJOIN this server ("..Ay..")")pcall(i3)if j.autoload then pcall(eV,j.autoload)end vX()local M4=pcall(function()
game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId,game.JobId,O)end)task.delay(25,function()if j.alive then gx(Ay..", same server failed")end end)
return M4 end function o.tick()if y.Lite then task.spawn(o.sweep)end if y.HideBases and H()-(o.dropAt or 0)>5 then o.dropAt=H()pcall(o.dropScan)end
if y.Lite and H()-(o.extraAt or 0)>5 then o.extraAt=H()o.gameLow=O:GetAttribute("GraphicsLow")==true pcall(o.litPrune)
pcall(o.lights,true)pcall(o.fxPatch,true)if j.plot then pcall(o.quietPlots,true)end if not next(o.reel)then pcall(o.rollFx,true)end
if not(o.tc and o.tc.old)and H()-(o.topsTry or-100)>60 then o.topsTry=H()pcall(o.tops,true)end end local Az=y.Lite and j.plot and j.plot:FindFirstChild("WaxStations")
if Az then for Xq,M5 in ipairs(Az:GetChildren())do local AA=M5:FindFirstChild("SquishyPlaceHolder")local d6=AA and AA:FindFirstChild("TimerGui")
if d6 and d6:IsA("BillboardGui")then if o.bb[d6]==nil then pcall(o.muteOne,d6)elseif d6 .Enabled then o.bb[d6]=true d6 .Enabled=false end
end end end local M6,fk=pcall(function()return game:GetService("Stats"):GetTotalMemoryUsageMb()end)if M6 and type(fk)=="number"then
o.mem=fk o.memPeak=math.max(o.memPeak,fk)if H()-(o.memRealAt or-100)>=30 then o.memRealAt=H()pcall(function()
local M7,kT=game:GetService("Stats"),0 for Xr,M8 in ipairs(Enum.DeveloperMemoryTag:GetEnumItems())do kT=kT+M7:GetMemoryUsageMbForTag(M8)end
if kT>0 then o.memReal=kT end end)end if(y.MemLimit or 0)>0 and fk>y.MemLimit then o.over=(o.over or 0)+((fk>y.MemLimit+250)and 20 or 1)
if o.over>=20 and not j.busy then o.over=-600 o.rejoinSame(("memory %d MB > %d MB"):format(fk,y.MemLimit))end
elseif(o.over or 0)>0 then o.over=0 end end if H()-(o.noteAt or 0)>1800 then o.noteAt=H()K(("health: %d fps, %d MB (peak %d)%s"):format(math.floor(o.fps+0.5),o.mem,o.memPeak,o.memReal and(", really %.1f GB"):format(o.memReal/1024)or""))
end end j.sellWords={"sell","trash","discard","dispose","bin"}local function qz(kU)if type(kU)~="string"then return false end
kU=kU:lower()for Xs,M9 in ipairs(j.sellWords)do if kU:find(M9,1,true)then return true end end return false end
local function M_()local AB=aq:FindFirstChild("Remotes")local qA=AB and AB:FindFirstChild("SellSquishy")if not(qA and qA:IsA("RemoteEvent"))then return false end
if not pcall(function()qA:FireServer()end)then return false end return aF(function()return al()==nil end,1.5)
end local function Na()if j.sellSpot and j.sellSpot.Parent then return j.sellSpot end if H()-j.sellSearchAt<20 then return nil end
j.sellSearchAt=H()local AC=aH()local AD=AC and AC.HumanoidRootPart.Position local hG,AE for Xt,fl in ipairs((j.plot or aw):GetDescendants())do
if fl:IsA("ProximityPrompt")and(qz(fl.ActionText)or qz(fl.ObjectText)or qz(fl.Name))then local AF=uU(fl)local qB=(AF and AD)and(AF-AD).Magnitude or 1e9
if qB<=400 and(not hG or qB<AE)then hG,AE=fl,qB end end end j.sellSpot=hG j.noSellSpot=(hG==nil)return hG end
local function qC()local kV=al()if not kV then j.holding=false return false end if a3(kV)then return false end
if E.isLimited(kV)then return false end local qD=ax(ab(kV))if M_()then j.sold,j.holding,j.sellFails=j.sold+1,false,0
j.carryBlind,j.attrStale=H()+2.5,0 K("SOLD "..qD)return true end local fm=Na()if fm then local AG=gj(fm)if AG then
dI(AG,fm)local AH=al()if AH and not a3(AH)then local Nb,Nc=gD(fm,function()return al()==nil end,function()return fm.Enabled end)
if Nb then j.sold,j.holding,j.sellFails=j.sold+1,false,0 K(("SOLD %s at %s via %s"):format(qD,iY(fm),Nc))return true
end end end end j.sellFails=j.sellFails+1 K("could not sell "..qD.." ("..j.sellFails..")")return false end local Nd={"bounce","lift","lever","wheel","holder","waxstation","squishystack","shadow","crate","skin"}
local function Ne(fn)local kW=iY(fn):lower()for Xu,Nf in ipairs(Nd)do if kW:find(Nf,1,true)then return 0 end end
local bT,aI=fn.Name:lower(),0 local function bA(Ng,Nh)return Ng:find(Nh,1,true)~=nil end if bA(bT,"collect")then aI=aI+60 end
if bA(bT,"cash")or bA(bT,"money")then aI=aI+45 end if bA(bT,"income")or bA(bT,"claim")then aI=aI+35 end if bA(bT,"coin")or bA(bT,"earn")or bA(bT,"green")then aI=aI+20 end
if bT=="pad"or bT=="touch"then aI=aI+25 end if aI==0 and(bA(kW,"collect")or bA(kW,"cash")or bA(kW,"money"))then aI=25 end
if aI==0 then return 0 end local hH=fn.Color if hH.G>0.5 and hH.G>hH.R*1.4 and hH.G>hH.B*1.4 then aI=aI+15 end
if math.min(fn.Size.X,fn.Size.Y,fn.Size.Z)<2 then aI=aI+5 end return aI end local function Ni()if j.padPart and j.padPart.Parent then return j.padPart end
if not j.plot or H()-j.padSearchAt<20 then return nil end j.padSearchAt=H()local kX,hI,qE={},nil,29 for Xv,kY in ipairs(j.plot:GetDescendants())do
if kY:IsA("BasePart")then local kZ=Ne(kY)if kZ>0 then kX[#kX+1]={s=kZ,p=kY}if kZ>qE then hI,qE=kY,kZ end end end
end table.sort(kX,function(Nj,Nk)return Nj.s>Nk.s end)j.padCands,j.padPart=kX,hI if hI then K("collect pad: "..iY(hI).." (score "..qE..")")end
return hI end local qF="SAB_pad_v1.txt"local function Nl(Nm)if type(writefile)=="function"then pcall(writefile,qF,table.concat({Nm:GetComponents()},","))end
end local function Nn()if type(isfile)~="function"or type(readfile)~="function"then return nil end local No,AI=pcall(function()if isfile(qF)then return readfile(qF)end end)
if not No or type(AI)~="string"then return nil end local k0={}for Np in AI:gmatch("[^,]+")do k0[#k0+1]=tonumber(Np)end
if#k0==12 then return CFrame.new(unpack(k0))end end local function Nq(qG,k1,Nr)local Ns=eY(qG)local qH=j.plot and j.plot:FindFirstChild("RolledSquishyPlaceHolder")
local bB=(qH and qH:IsA("BasePart"))and(qH.Position-k1)or Vector3 .new(1,0,0)bB=Vector3 .new(bB.X,0,bB.Z)if bB.Magnitude<0.05 then bB=Vector3 .new(1,0,0)end
bB=bB.Unit for Nt=0,7 do local k2=Nt*math.pi/4 local Nu=Vector3 .new(bB.X*math.cos(k2)-bB.Z*math.sin(k2),0,bB.X*math.sin(k2)+bB.Z*math.cos(k2))
local k3=k1+Nu*(Nr+5)local qI=jD(k3 .X,k1 .Y,k3 .Z)if qI and math.abs(qI.Y-k1 .Y)<8 then a5(qG,Vector3 .new(k3 .X,qI.Y+Ns,k3 .Z))
if nT(qG,0.7)then return true end end end return false end local function Nv()j.lastCollect=H()local hJ=aH()if not hJ then return end
local AJ,Nw=hJ.HumanoidRootPart,eY(hJ)local hK,AK,hL,qJ=nil,4,nil,"?"local qK=j.plot and j.plot:FindFirstChild("RolledSquishyPlaceHolder")
if j.manualPad and qK and qK:IsA("BasePart")then hK,qJ=(qK.CFrame*j.manualPad).Position,"manual pad"else local cm=Ni()
if cm then hK=Vector3 .new(cm.Position.X,cm.Position.Y+cm.Size.Y/2+Nw,cm.Position.Z)AK,hL,qJ=math.max(cm.Size.X,cm.Size.Z)/2,cm,cm.Name
end end if not hK then K("COLLECT: pad not found - stand on it and tap SET PAD")return end local qL=bw()a5(hJ,hK)
if hL and type(firetouchinterest)=="function"then pcall(firetouchinterest,AJ,hL,0)end ar(y.PadDwell)if hL and type(firetouchinterest)=="function"then pcall(firetouchinterest,AJ,hL,1)end
ar(0.5)j.collected=j.collected+1 local qM=bw()K(("COLLECTED (%s) %s"):format(qJ,(qL and qM and qM>qL)and("+$"..aS(qM-qL))or"no cash change seen"))
Nq(hJ,hK,AK)end E.disc,E.need,E.best,E.waxing,E.order,E.placedAt=nil,{},{},{},{},{}E.discAt,E.modAt,E.sentAt,E.msg,E.nNeed,E.nWax,E.fails=-100,-100,-100,"",0,0,0
function E.on()return y.AutoIndex or(y.Best or 0)>0 or y.BestCrate end E.limNames={pecanpie=true,turkey=true}
function E.isLimited(AL)if type(AL)~="string"then return false end local qN=ab(AL)if E.limNames[qN]or ac.rar[qN]=="Limited"then return true end
pcall(E.mods)for Nx,AM in pairs(E.si or{})do if type(AM)=="table"and AM.rarity=="Limited"and ab(Nx)==qN then return true end
end return false end function E.limitedHere()local qO=y.MainAccount return type(qO)~="string"or qO==""or qO:lower()==O.Name:lower()
end function E.mods()if E.si and H()-E.modAt<120 then return true end local qP=aq:FindFirstChild("Modules")if not qP then return false end
local function k4(Ny)local AN=qP:FindFirstChild(Ny)if not AN then return nil end local Nz,AO=pcall(require,AN)
return(Nz and type(AO)=="table")and AO or nil end E.si,E.arm,E.ci=k4("SquishyInfo"),k4("AutoRollRules"),k4("CrateInfo")
E.modAt=H()pcall(function()for Xw,qQ in ipairs(qP:GetChildren())do if qQ:IsA("ModuleScript")and qQ.Name:match("^%u%a+Config$")then
local k5=k4(qQ.Name)for Xx,qR in ipairs({"freeButter","paidButter"})do if k5 and type(k5[qR])=="string"and k5[qR]~=""then E.limNames[ab(k5[qR])]=true end
end end end end)if not E.si then return false end local qS={}if E.arm and type(E.arm.tierOf)=="table"then for qT in pairs(E.arm.tierOf)do
local k6=E.si[qT]if type(k6)=="table"and k6 .rarity~="Limited"and not k6 .incomeType and not k6 .hiddenAfter then qS[ab(qT)]=qT end
end end E.roll=qS local k7={}for NA,NB in pairs(qS)do local hM=E.si[NB]if type(hM)=="table"and type(hM.income)=="number"and not hM.incomeType then
k7[#k7+1]={k=NA,inc=hM.income,pr=tonumber(hM.price)or 0}end end table.sort(k7,function(qU,qV)if qU.inc~=qV.inc then return qU.inc>qV.inc end return qU.pr>qV.pr end)
E.order=k7 local k8,qW,qX local NC=(E.ci and type(E.ci.crates)=="table")and E.ci.crates or{}for ND,qY in pairs(NC)do
local qZ=type(qY)=="table"and tonumber(qY.price)if qZ and(not qW or qZ>qW)then k8,qW,qX=ND,qZ,qY.title end end
E.bestCrate,E.bestCrateName=k8 and W.key(k8),k8 E.bestCrateTitle=qX and W.key(qX)or nil return true end function E.rank(NE)
local NF,NG=pcall(function()return E.arm.rankOf(NE)end)return(NF and tonumber(NG))or 0 end function E.loadDisc(AP)
if type(AP)~="table"then return end local AQ={}for NH,NI in pairs(AP)do if NI then AQ[ab(tostring(NH))]=true end end
E.disc,E.discAt=AQ,H()end function E.fetch()E.discAt=H()local AS=aq:FindFirstChild("Remotes")local AT=AS and AS:FindFirstChild("GetSquishiesDiscovered")
if not AT then return end local NJ,NK=pcall(function()return AT:InvokeServer()end)if NJ then E.loadDisc(NK)end
end function E.scanWax()local q0={}local AU=j.plot and j.plot:FindFirstChild("WaxStations")if AU then for Xy,AV in ipairs(AU:GetChildren())do
local AW=AV:FindFirstChild("SquishyPlaceHolder")if AW and AV:GetAttribute("HasSquishy")then for Xz,AX in ipairs(AW:GetChildren())do if AX:IsA("Model")then q0[ab(AX.Name)]=true end end
end end end for AY,NL in pairs(E.placedAt)do if H()-NL<20 then q0[AY]=true else E.placedAt[AY]=nil end end E.waxing=q0
end function E.compute()local AZ,q1,q2={},0,0 if E.disc then for q3 in pairs(E.roll or{})do if not E.disc[q3]then
if E.waxing[q3]then q2=q2+1 else AZ[q3],q1=true,q1+1 end end end end E.need,E.nNeed,E.nWax=AZ,q1,q2 local A0,q4={},y.Best or 0
local q5=(q4==4)and E.stackMin or nil for NM,A1 in ipairs(E.order)do if(q5 and A1 .inc>q5)or(not q5 and NM<=(q4==4 and 1 or q4))then A0[A1 .k]=true end
end E.best=A0 end function E.readStack()E.stackAt=H()local A2=aq:FindFirstChild("Remotes")local A3=A2 and A2:FindFirstChild("EditStack")
if not A3 then return end local NN,fo=pcall(function()return A3:InvokeServer("State",nil)end)if not(NN and type(fo)=="table"and type(fo.state)=="table"and type(fo.state.entries)=="table")then return end
local k9 for XA,A4 in ipairs(fo.state.entries)do local hN=type(A4)=="table"and E.si and E.si[tostring(A4 .name)]
if type(hN)=="table"and type(hN.income)=="number"and not hN.incomeType and(not k9 or hN.income<k9)then k9=hN.income end
end E.stackMin=k9 E.stackFull=#fo.state.entries>=(tonumber(fo.state.capacity)or 100)end function E.want(q6)if(y.Best or 0)>0 and(next(E.best)or(y.Best==4 and E.stackMin))then
if E.best[q6]then return true end elseif y.Targets[q6]then return true end return y.AutoIndex==true and E.need[q6]==true
end function E.any()return next(y.Targets)~=nil or((y.Best or 0)>0 and next(E.best)~=nil)or(y.AutoIndex and next(E.need)~=nil)
or y.Best==4 end function E.placed(NO)local hO=ab(NO)E.placedAt[hO],E.waxing[hO]=H(),true if E.need[hO]then E.need[hO],E.nNeed,E.nWax=nil,math.max(0,E.nNeed-1),E.nWax+1
K(("INDEX: %s is waxing - it counts once it finishes, not buying it again"):format(ax(hO)))if E.on()then task.spawn(pcall,E.sync,true)end
end end function E.rulesNow()local fp,hP={},{}for NP,NQ in pairs(E.roll or{})do if E.want(NP)then fp[NQ]=true end end
local NR=type(getgenv)=="function"and getgenv()or _G local NS=y.Campfire and next(fp)~=nil and NR.SAB_CAMP_CRATES~=true and P.seat()~=nil
for A5,q7 in pairs((not NS and E.ci and type(E.ci.crates)=="table")and E.ci.crates or{})do if W.wanted(A5)or(type(q7)=="table"and type(q7 .title)=="string"and W.wanted(q7 .title))then hP[A5]=true end
end if not next(fp)and not next(hP)then return nil end if E.arm and type(E.arm.encode)=="function"then local NT,A6=pcall(E.arm.encode,{rarities={},butters=fp,crates=hP,index=false})
if NT and type(A6)=="string"then return A6 end end local function A7(NU)local k_={}for NV in pairs(NU)do k_[#k_+1]=NV end table.sort(k_)return table.concat(k_,",")end
local hQ="adv:"if next(fp)then hQ=hQ..";butters:"..A7(fp)end if next(hP)then hQ=hQ..";crates:"..A7(hP)end return hQ
end function E.canon(NW)local la={}for A8 in tostring(NW or""):gmatch("[^;]+")do local q8,A9=A8:match("^(%a+):(.*)$")
if not q8 then q8,A9="r",A8:gsub("^adv:","")end for NX in A9:gmatch("[^,]+")do la[#la+1]=q8 .."="..NX end end
table.sort(la)return table.concat(la,"|")end function E.sync(NY)if O:GetAttribute("AutoRoll")~=true then return end
if H()<(E.pauseUntil or 0)then return end local d7=E.rulesNow()if not d7 or#d7>1900 then return end if E.canon(O:GetAttribute("AutoRollRules"))==E.canon(d7)then E.fails=0 return end
if not NY and H()-E.sentAt<4 then return end local A_=aq:FindFirstChild("Remotes")local Ba=A_ and A_:FindFirstChild("AutoRollAction")
if not Ba then return end E.fails=E.fails+1 if E.fails>4 then E.fails,E.pauseUntil=0,H()+300 K("the game did not take the Auto Roll choices - trying again in 5 min")
return end E.sentAt=H()M.replaying=true pcall(function()Ba:FireServer("Rules",d7)end)M.replaying=false y.ARrules=d7
local lb,lc=0,0 for XB in(d7:match("butters:([^;]*)")or""):gmatch("[^,]+")do lb=lb+1 end for XC in(d7:match("crates:([^;]*)")or""):gmatch("[^,]+")do lc=lc+1 end
local Bb=lb.."/"..lc if E.told~=Bb then E.told=Bb K(("auto roll now stops on %d butters and %d crates"):format(lb,lc))end
end function E.tick()if not E.mods()then E.msg="index: the game's butter list cannot be read"return end if H()-E.discAt>30 then E.fetch()end
E.scanWax()if y.Best==4 and H()-(E.stackAt or-100)>60 then E.readStack()end E.compute()if E.on()then E.sync(false)end
local bj={}if y.AutoIndex then bj[#bj+1]=not E.disc and"index: reading..."or(E.nNeed+E.nWax==0 and"index: complete"
or("index: %d to get, %d waxing"):format(E.nNeed,E.nWax))end if y.Best==4 then local hR=0 for XD in pairs(E.best)do hR=hR+1 end
bj[#bj+1]=hR==0 and"upgrades: none better than your stack - stations kept free"or("upgrades: %d butter%s"):format(hR,hR==1 and""or"s")
elseif(y.Best or 0)>0 and E.order[1]then bj[#bj+1]="best: "..ax(E.order[1].k)end if y.BestCrate and E.bestCrateName then bj[#bj+1]="crate: "..E.bestCrateName:gsub("(%l)(%u)","%1 %2")end
if ad.got>0 then bj[#bj+1]="shower: "..ad.got end E.msg=#bj>0 and table.concat(bj," | ")or"index / best: off"
end E.heard={}E.feed={}function E.feedAdd(NZ)E.feed[#E.feed+1]=os.date("%H:%M ")..NZ if#E.feed>40 then table.remove(E.feed,1)end
end function E.admin(Bc,aT,ld)if Bc~="Effect"then E.feedAdd(tostring(Bc)..(aT~=nil and(": "..tostring(aT):sub(1,80))or""))
return end if aT~="ShowerTaken"and aT~="GoalPoint"then E.feedAdd(tostring(aT))end if aT=="Shower"then ad.add(ld)return end
if aT=="ShowerTaken"then ad.gone(ld)return end if aT=="ShowerClear"then ad.drops={}return end if aT=="WaxGlow"then
local q9=type(ld)=="table"and tonumber(ld.SnapAt)if q9 then E.snapAt=q9 K(("ADMIN: every wax finishes in %ds%s"):format(math.floor(q9-D.srv()),(y.SnapGlaze~=false and y.Teams and y.TeamGlaze~="")and" - glaze team on for it"or""))
end return end aT=tostring(aT)dE("Admin "..aT)if aT~="GoalPoint"and H()-(E.heard[aT]or-100)>30 then E.heard[aT]=H()
K("ADMIN: "..aT)end end ad.drops,ad.tried,ad.got,ad.miss={},{},0,0 function ad.add(q_)if type(q_)~="table"or type(q_.Pieces)~="table"then return end
for XE,bC in pairs(q_.Pieces)do if type(bC)=="table"and bC.Id~=nil and bC.Position~=nil then ad.drops[bC.Id]={id=bC.Id,butter=tostring(bC.Butter or"?"),rar=tostring(bC.Rarity or"?"),star=bC.Star==true,
pos=bC.Position,opens=tonumber(bC.OpensAt)or 0,ends=tonumber(bC.ExpiresAt)or 0}end end end function ad.gone(hS)
if type(hS)~="table"or hS.Id==nil then return end ad.drops[hS.Id]=nil if tonumber(hS.UserId)==D.uid then ad.mine=hS.Id end
end function ad.pick()local ra=D.srv()local rb,Bd for Be,d8 in pairs(ad.drops)do if ra>=d8 .ends-0.3 then ad.drops[Be]=nil
elseif ra>=d8 .opens-0.2 and(ad.tried[Be]or 0)<3 then local Bf=(a3(d8 .butter)and 1e6 or 0)+(d8 .star and 1e5 or 0)+E.rank(d8 .rar)*100-(d8 .ends-ra)
if not rb or Bf>Bd then rb,Bd=d8,Bf end end end return rb end function ad.due()return y.Shower and j.running and next(ad.drops)~=nil and not al()and ad.pick()~=nil
end function ad.grab()local bk,rc=ad.pick(),aH()if not(bk and rc)then return end ad.tried[bk.id]=(ad.tried[bk.id]or 0)+1
if o.hold then pcall(o.unpin,true)end a5(rc,bk.pos+Vector3 .new(0,eY(rc)+0.5,0))aF(function()return ad.mine==bk.id or al()~=nil or not ad.drops[bk.id]end,1.5)
if ad.mine==bk.id or al()then ad.got,ad.drops[bk.id]=ad.got+1,nil K(("GRABBED %s [%s]%s from the admin shower"):format(ax(ab(bk.butter)),bk.rar,bk.star and" (star)"or""))
elseif not ad.drops[bk.id]then ad.miss=ad.miss+1 end end local d9 local function Bg()if j.capHit then if y.AutoStart and H()-(j.capAt or 0)>300 then
j.capHit,j.placeFails=false,0 K("trying again after being stopped for 5 minutes")d9(true,true)else return nil,j.capMsg,"bad"
end end if j.busy then return nil,j.busyText,"ok"end if not aH()then return nil,"waiting for character","wait"end
if not j.plot or not j.plot.Parent then j.plot,j.padPart,j.sellSpot=dz(),nil,nil if not j.plot then return nil,"own plot not found yet","wait"end
end if not E.any()then return nil,"nothing ticked - pick a butter in the BUTTERS tab","bad"end local rd,Bh=gk()
local d_=al()if d_ then local c0=ax(ab(d_))if E.isLimited(d_)and not E.limitedHere()then return nil,("holding %s - Limited butters go to %s, never waxed or sold here"):format(c0,y.MainAccount),"wait"
end if not a3(d_)and not E.isLimited(d_)then local rf=(am.gift and ab(am.gift)==ab(d_)and H()-am.giftAt<600)and"gift"or"not ticked"
if not y.SellJunk then return nil,("holding %s (%s) - selling is off"):format(c0,rf),"bad"end if j.sellFails>=3 then
return nil,("holding %s (%s) - selling is not working, tap SELL"):format(c0,rf),"bad"end return"sell",("selling %s (%s)"):format(c0,rf),"warn"
end if y.NoWax and not(type(y.WaxOk)=="table"and y.WaxOk[ab(d_)])then return nil,("holding %s - no waxing on this account (it is given away)"):format(c0),"wait"end
if rd<1 then return nil,("holding %s - 0 free stations"):format(c0),"wait"end if J.glazeSoon()then return nil,("holding %s - glaze team is on for a wax that is finishing, placing right after"):format(c0),"wait"end
return"place",("waxing %s (%d free)"):format(c0,rd),"ok"end j.holding=false if y.Crates and not A.waiting and H()-(A.scanAt or 0)>1 and H()>(A.quietUntil or 0)then
A.scanAt=H()local rg=j.plot:FindFirstChild("CrateStand")if rg then for XF,hT in ipairs(rg:GetDescendants())do
if hT:IsA("ProximityPrompt")and hT.Enabled and n_(hT)then local cn=hT.ObjectText if cn==""then cn=eP(rg,"TitleLabel")or""end
if cn~=""and W.wanted(cn)then local N0=b7(cn):gsub("crate$","")local Bi for Bj in pairs(ac.members)do if b7(Bj)==N0 then Bi=Bj end end
A.waiting,A.at,A.title,A.prompt=true,H(),cn,hT A.data={name=(cn:gsub("%s","")),rarity=Bi,title=cn}K(cn.." found waiting on your stand")
end break end end end end local Bk=W.wanted(A.data and A.data.name)or W.wanted(A.title)if y.Crates and(A.on or A.waiting)and Bk then
local bD=A.title if H()<(A.ignoreUntil or 0)then return nil,("%s - its buttons do not respond to me, press Open yourself"):format(bD),"bad"
end if A.on then if j.crateFails>=3 then A.ignoreUntil,j.crateFails=H()+120,0 K("could not press the "..bD.." buttons 3 times - leaving it to you for 2 min")
return nil,("%s window open - press Open yourself"):format(bD),"bad"end if H()-A.lastFail<8 then return nil,("%s window open - could not press its buttons"):format(bD),"bad"
end if A.byYou and H()-A.openedAt<60 then return nil,("%s window is yours - tap Open or Discard (I step in after %ds)"):format(
bD,math.ceil(60-(H()-A.openedAt))),"idle"end return"cratesmart",("opening %s"):format(bD),"ok"end if A.at and H()-A.at>A.GIVEUP then
return"cratedrop",("%s could not be opened for %d min - discarding it so rolling goes on"):format(bD,math.floor(A.GIVEUP/60)),"bad"
end if A.summonFails>=3 then if H()-A.lastFail<45 then return nil,("%s waiting - could not open it (trying again in %ds)"):format(bD,
math.ceil(45-(H()-A.lastFail))),"bad"end A.summonFails,A.nearFails,A.prompt=0,0,nil K("trying the "..bD.." again")
end if H()-A.lastFail<8 then return nil,("%s waiting - retrying shortly"):format(bD),"wait"end return"cratesmart",("%s waiting - opening it%s"):format(bD,(A.learned and A.learned.mode~="window")and" directly"or""),"ok"
end if(A.on or A.waiting)and not Bk then local Bl=A.title..tostring(A.rolledAt)if A.told~=Bl then A.told=Bl K(A.title.." is not ticked - leaving it to the game")
end end if A.rolled and not A.waiting and H()-A.rolledAt<6 and W.wanted(A.rolled)then return nil,A.rolled.." rolled - waiting for it to land","wait"
end if rd<1 then j.matchSince=nil return nil,("0 free stations (%d/%d busy) - waiting for wax"):format(Bh,Bh),"wait"
end local rh=i0()if not rh then return nil,"BuyPrompt of RolledSquishyPlaceHolder missing","bad"end local fq=ca()
if fq and wv(fq.name)then j.matchSince=nil if not y.Crates then return nil,("%s on the pad - crate opening is off"):format(fq.name),"idle"end
if H()-A.lastFail<8 then return nil,("%s on the pad - could not open it"):format(fq.name),"bad"end if not wO()then return nil,("%s rolled - waiting for it to land on the stand"):format(fq.name),"wait"end
return"cratewin",("%s on the pad - opening its window"):format(fq.name),"ok"end local c1=nR()if c1 .state~="match"then
j.matchSince=nil if c1 .state=="skip"and not rh.Enabled then return nil,c1 .text.." (sold out)","idle"end return nil,c1 .text,c1 .level
end if not rh.Enabled then j.matchSince=nil return nil,"target on pad but Buy is off","wait"end local fr=H()if fr<j.noCashUntil then
local Bm,N1=cH()if Bm then return nil,("cash short: have $%s, price ~$%s"):format(aS(Bm),aS(N1)),"bad"end return nil,(cH()and"cash short - have $%s, retry in %ds"or"buy did not go through - have $%s, again in %ds"):format(
aS(bw()),math.ceil(j.noCashUntil-fr)),cH()and"bad"or"wait"end if fr-j.lastBuyAt<y.BuyGap then return nil,"cooldown after last buy","wait"end
do local Bn,Bo=cH()if Bn then j.noCashUntil=fr+8 return nil,("cash short: have $%s, price %s - not buying"):format(aS(Bn),Bo==math.huge and"unreadable"or("~$"..aS(Bo))),"bad"
end end j.matchSince=j.matchSince or fr local Bp=fr-j.matchSince if Bp<y.Confirm then return nil,("confirming %s (%.2fs)"):format(c1 .shown,Bp),"ok"end
return"buy",("buying %s via %s"):format(c1 .shown,c1 .src),"ok"end o.DEPTH=11 function o.pinTick()local Bq=o.hold
if not Bq then return end local ri=O.Character local rj=ri and ri:FindFirstChild("HumanoidRootPart")if not rj then return end
rj.CFrame=Bq rj.AssemblyLinearVelocity=Vector3 .new(0,0,0)for XG,le in ipairs(ri:GetChildren())do if le:IsA("BasePart")and le.CanCollide then o.noclip[le]=true le.CanCollide=false end
end end o.noclip=setmetatable({},{__mode="k"})function o.pin(N2,Br)o.hold=N2 if Br then o.surface=Br end end function o.unpin(N3)
if not o.hold then return end o.hold=nil for Bs in pairs(o.noclip)do pcall(function()if Bs.Parent then Bs.CanCollide=true end end)end
o.noclip=setmetatable({},{__mode="k"})local Bt=aH()if Bt and o.surface and not N3 then a5(Bt,o.surface.Position,o.surface.Position+o.surface.LookVector)
ar(0.1)end end function o.home()local co,Bu=j.plot and j.plot:FindFirstChild("RolledSquishyPlaceHolder"),aH()
if not(co and co:IsA("BasePart")and Bu)then return nil end local Bv=uX()or co.Position local lf=Vector3 .new(Bv.X-co.Position.X,0,Bv.Z-co.Position.Z)
lf=lf.Magnitude>0.1 and lf.Unit or Vector3 .new(0,0,1)local lg=co.Position+lf*6 local Bw=jD(lg.X,co.Position.Y,lg.Z,{co})
return CFrame.new(lg.X,(Bw and Bw.Y or co.Position.Y)+eY(Bu),lg.Z)end function o.ground(N4,Bx,N5)local rk,rl={O.Character},nil
for XH=1,12 do local rm=RaycastParams.new()rm.FilterType=Enum.RaycastFilterType.Exclude rm.FilterDescendantsInstances=rk
local lh=aw:Raycast(Vector3 .new(N4,Bx,N5),Vector3 .new(0,-2000,0),rm)if not lh then break end rl,Bx=lh,lh.Position.Y-0.05
rk[#rk+1]=lh.Instance end return rl and rl.Position.Y end function o.parkHome()local rn=o.home()if not rn then return false end
local fs=rn.Position local N6=o.ground(fs.X,fs.Y+300,fs.Z)or(fs.Y-3)o.pin(CFrame.new(fs.X,N6-8,fs.Z),rn)return true
end o.GHOST={[0]={"GHOST: OFF","G: OFF"},{"GHOST: HELPS ONLY","G: HELP"},{"GHOST: FULL","G: FULL"}}function o.ghostMode()return y.Ghost and 2 or(y.GhostHelps and 1 or 0)end
function o.setGhost(li)y.Ghost,y.GhostHelps=li==2,li==1 if li<2 then task.spawn(function()while j.busy do ar(0.1)end
if o.ghostMode()<2 and o.hold and not N.home then pcall(o.unpin)end end)end o.paintGhost()K("ghost: "..o.GHOST[li][1]:sub(8):lower())
end function o.cycleGhost()o.setGhost((o.ghostMode()+1)%3)end function o.parkTick()if not(y.Ghost and j.running)or o.hold or j.busy then return end
local N7=aH()if not N7 or P.seat()then return end o.parkHome()end P.n,P.fails,P.nextAt,P.msg,P.lost=0,0,0,"no campfire right now",0
function P.uid()local N8,N9=pcall(function()return O.UserId end)return N8 and N9 or 0 end function P.seat()local By=aw:FindFirstChild("NightSeats")
if By then for XI,ro in ipairs(By:GetChildren())do if ro.Name=="LogSeat"and ro:GetAttribute("Occupant")==P.uid()then return ro end
end end local Bz=O.Character local BA=Bz and Bz:FindFirstChildOfClass("Humanoid")local rp=BA and BA.SeatPart return(rp and rp.Name=="LogSeat")and rp or nil
end function P.logs()local BB=aw:FindFirstChild("NightSeats")local rq,rr={},{}for XJ,ea in ipairs(BB and BB:GetChildren()or{})do
local rs=ea.Name=="LogSeat"and ea:FindFirstChildOfClass("ProximityPrompt")if rs then rq[#rq+1]=ea local rt=ea:GetAttribute("Occupant")
local N_=(rt~=nil and rt~=0 and rt~="")or(ea:IsA("Seat")and ea.Occupant~=nil)if not N_ and rs.Enabled then rr[#rr+1]={st=ea,p=rs}end
end end return rq,rr end function P.due()if not(y.Campfire and j.running)or H()<P.nextAt then return false end
local Oa=aw:FindFirstChild("NightSeats")if not Oa then if P.wasOn then P.wasOn,P.fails,P.lost=false,0,0 end P.msg="no campfire now (weather events)"
return false end P.wasOn=true if P.seat()then P.sitAt=P.sitAt or H()P.msg=("at the campfire: +%s%% cash (jobs that walk wait)"):format(tostring(O:GetAttribute("CampfireBoost")or"?"))
return false end if P.sitAt then P.lost,P.sitAt=P.lost+1,nil if P.lost>=4 then P.nextAt,P.msg=H()+600,"kept losing the seat - leaving the campfire for 10 min"
K(P.msg)return false end end return true end function P.sit()local Ob,hU=aw:FindFirstChild("NightSeats"),aH()
if not Ob or not hU then return end local lj,hV=P.logs()if#lj==0 then local Oc=aw:FindFirstChild("NightCampfire")
local Od,ru=pcall(function()return Oc:GetPivot().Position end)if not Od then P.nextAt,P.msg=H()+10,"the campfire is not loaded yet"return end
o.unpin(true)pcall(function()O:RequestStreamAroundAsync(ru,3)end)a5(hU,ru+Vector3 .new(0,3,9),ru)aF(function()lj,hV=P.logs()return#lj>0 end,6)
if#lj==0 then P.nextAt,P.msg=H()+15,"the campfire's logs did not load - trying again soon"return end end local BC=hU.HumanoidRootPart.Position
if#hV==0 then P.nextAt,P.msg=H()+10,"the campfire is full - waiting for a log"return end table.sort(hV,function(Oe,Of)return(Oe.st.Position-BC).Magnitude<(Of.st.Position-BC).Magnitude end)
local rv,Og=hV[1].st,hV[1].p o.unpin(true)local ft=rv:IsA("BasePart")and rv.CFrame or CFrame.new(rv:GetPivot().Position)
a5(hU,ft.Position+ft.LookVector*2+Vector3 .new(0,2.5,0),ft.Position)ar(0.25)local Oh=gD(Og,function()return P.seat()~=nil end)
if not Oh then a5(hU,ft.Position+Vector3 .new(0,2,0),ft.Position+ft.LookVector)aF(function()return P.seat()~=nil end,1.5)
end if P.seat()then P.n,P.fails,P.sitAt=P.n+1,0,H()K(("SAT at the campfire (+%s%% cash)"):format(tostring(O:GetAttribute("CampfireBoost")or"?")))
else P.fails=P.fails+1 P.nextAt=H()+(P.fails>=3 and 60 or 5)P.msg="could not sit at the campfire"..(P.fails>=3 and" - trying again in a minute"or"")
if P.fails<=3 then K(P.msg)end end end Q.msg,Q.nextAt,Q.at,Q.pulls,Q.claims,Q.pullLeft,Q.collectLeft,Q.events="",0,0,0,0,0,0,{}
function Q.refresh()Q.at=H()local rw=aq:FindFirstChild("Remotes")if not rw then return end local hW,rx,fu=0,0,{}
local BD,fv=pcall(function()return rw.ClanRequest:InvokeServer("state")end)if BD and type(fv)=="table"and type(fv.data)=="table"then fv=fv.data end
local BE=BD and type(fv)=="table"and fv.tasks for XK,c2 in ipairs(BE and BE.list or{})do if not c2 .done and c2 .kind=="pull"then hW=math.max(hW,(c2 .goal or 0)-(c2 .progress or 0))end
if not c2 .done then fu[#fu+1]=("%s %d/%d"):format(tostring(c2 .text),c2 .progress or 0,c2 .goal or 0)end end
Q.events={}for XL,fw in ipairs(rw:GetChildren())do if fw:IsA("RemoteFunction")and fw.Name:match("^%u%a+Action$")and fw.Name~="CrateAction"and fw.Name~="AutoRollAction"then
local Oi,hX=pcall(function()return fw:InvokeServer("state")end)if Oi and type(hX)=="table"and hX.live==true and type(hX.quests)=="table"then
Q.events[#Q.events+1]={r=fw,st=hX}for XM,bl in ipairs(hX.quests)do if not bl.done and bl.kind=="pull"then hW=math.max(hW,(bl.goal or 0)-(bl.progress or 0))end
if not bl.done and bl.kind=="collect"then rx=math.max(rx,(bl.goal or 0)-(bl.progress or 0))end if not bl.done then fu[#fu+1]=("%s %d/%d"):format(tostring(bl.text),bl.progress or 0,bl.goal or 0)end
end end end end Q.pullLeft,Q.collectLeft=hW,rx Q.msg=#fu>0 and("open: "..table.concat(fu,", "))or"all quests done for today"
end function Q.claim()for XN,hY in ipairs(Q.events)do local BF=hY.r.Name:gsub("Action$","")for XO,fy in ipairs(hY.st.quests)do
if fy.done and not fy.claimed then local Oj,BG=pcall(function()return hY.r:InvokeServer("claimQuest",fy.id)end)
if Oj and not(type(BG)=="table"and BG.ok==false)then Q.claims=Q.claims+1 K(("CLAIMED %s quest: %s (+%s)"):format(BF,tostring(fy.text),tostring(fy.points or fy.treats or"?")))
end ar(0.4)end end if hY.st.bonusReady==true then local Ok=pcall(function()return hY.r:InvokeServer("claimBonus")end)
if Ok then K(("CLAIMED %s daily quest bonus"):format(BF))end ar(0.4)end end end function Q.tick()if not(y.Quests and j.running)then
if Q.arPaused then Q.resume("quests switched off")end return end if H()-Q.at<(Q.pullLeft>0 and 20 or 90)then return end
Q.refresh()pcall(Q.claim)if Q.pullLeft<=0 and Q.arPaused then Q.resume("lever quests done")end end function Q.pullDue()
return y.Quests and j.running and Q.pullLeft>0 and H()>=Q.nextAt and not M.busy end function Q.lever()local BH=j.plot and j.plot:FindFirstChild("Lever")
local ry=BH and BH:FindFirstChild("Wheel")return ry and ry:FindFirstChildWhichIsA("ProximityPrompt"),ry end function Q.resume(Ol)
Q.arPaused=false if Q.arWas then Q.arWas=false y.AutoRoll=true task.spawn(M.apply,Ol)end end function Q.pull()
local hZ,rz=Q.lever()if not hZ or not rz or not rz:IsA("BasePart")then Q.nextAt,Q.msg=H()+300,"your lever was not found"return end
if not Q.arPaused then Q.arPaused=true Q.arWas=y.AutoRoll if y.AutoRoll then y.AutoRoll=false M.apply("pulling the lever for a quest",true)
if M.isOn()then Q.nextAt=H()+30 return end end K(("QUEST: pulling the lever %d times (Auto Roll's own pulls do not count)"):format(Q.pullLeft))
end if not hZ.Enabled then Q.nextAt=H()+1 return end dI(rz,hZ)Q.asked=nil if not(type(fireproximityprompt)=="function"and pcall(fireproximityprompt,hZ))then wi(hZ)end
Q.pulls=Q.pulls+1 Q.pullLeft=Q.pullLeft-1 ar(0.6)if Q.asked then Q.nextAt=H()+600 K(("QUEST: the game asks before rolling away your %s - not pulling for 10 min"):format(tostring(Q.asked)))
Q.resume("a butter the game wants kept is on the pad")return end Q.nextAt=H()+2.5 if Q.pullLeft<=0 then Q.at=0 end
end N.skip,N.skipN,N.n,N.calls,N.fails,N.nextAt,N.msg,N.tries={},0,0,0,0,0,"off",{}function N.can(c3,Om)local rA=c3:GetAttribute("PourOwner")
if type(rA)~="number"or rA==D.uid or not c3:GetAttribute("HasSquishy")then return false end if c3:GetAttribute("PourLong")~=true or c3:GetAttribute("PourFull")==true then return false end
local rB=c3:GetAttribute("PourId")if rB==nil or N.skip[rB]then return false end local BI,rC,On=c3:GetAttribute("Helpers"),0,tostring(D.uid)
if type(BI)=="string"then for Oo in BI:gmatch("[^,%s]+")do rC=rC+1 if Oo==On then return false end end end if rC>=6 then return false end
local lk=J.left(c3)if not lk then local BJ=tonumber(c3:GetAttribute("PourEnd"))lk=BJ and(BJ-Om)end if not lk or lk<=75 then return false end
local rD=game:GetService("Players"):GetPlayerByUserId(rA)if not rD or rD:GetAttribute("WaxHelpOff")==true then return false end
return true,rD,rB end function N.list()local rE,Op={},D.srv()local BK=aw:FindFirstChild("Plots")for XP,BL in ipairs(BK and BK:GetChildren()or{})do
local BM=BL~=j.plot and BL:FindFirstChild("WaxStations")for XQ,rF in ipairs(BM and BM:GetChildren()or{})do local Oq,Or,Os=N.can(rF,Op)
local rG=Oq and rF:FindFirstChild("SquishyPlaceHolder")if rG and rG:IsA("BasePart")then rE[#rE+1]={st=rF,p=Or,id=Os,part=rG}end
end end return rE end function N.due()local BN=(y.MemLimit or 0)>0 and math.floor(y.MemLimit*0.72)or 900 if y.Help and j.running and H()>=N.nextAt and(o.mem or 0)>BN then
N.nextAt,N.msg=H()+30,("paused - memory %d MB > %d MB (helps load other bases)"):format(o.mem,BN)return false
end return y.Help and j.running and H()>=N.nextAt end function N.skipIt(BO,BP)N.skip[BO],N.skipN=BP,N.skipN+1
if N.skipN>600 then N.skip,N.skipN,N.tries={[BO]=BP},1,{}end end function N.goHome()local ll,c4=aH(),N.home N.home=nil
if not(ll and c4)then return end if y.Ghost and not P.seat()then o.unpin(true)if not o.parkHome()then pcall(a5,ll,c4 .Position,c4 .Position+c4 .LookVector)end
elseif o.hold or(ll.HumanoidRootPart.Position-c4 .Position).Magnitude>20 then o.unpin(true)pcall(a5,ll,c4 .Position,c4 .Position+c4 .LookVector)
end end function N.step()local rH,h0=N.list(),aH()if#rH==0 or not h0 then N.nextAt=H()+15 N.msg=("helped %d waxes here%s | none to help right now"):format(N.n,N.calls>0 and(", "..N.calls.." for the guild")or"")
N.goHome()return end local BQ=h0 .HumanoidRootPart local BR=BQ.Position table.sort(rH,function(Ot,Ou)return(Ot.part.Position-BR).Magnitude<(Ou.part.Position-BR).Magnitude end)
local bE=rH[1]N.home=N.home or(o.hold and o.surface)or BQ.CFrame local c5=bE.part local h1=(c5 .Position+bE.st:GetPivot().Position)/2
local lm=N.tries[bE.id]or 0 if(y.Ghost or y.GhostHelps)and lm==0 and not P.seat()then o.pin(c5 .CFrame,N.home)
else o.unpin(true)local rI=lm==0 and jD(h1 .X,c5 .Position.Y,h1 .Z,{c5})if rI and math.abs(rI.Y-c5 .Position.Y)<8 then
a5(h0,Vector3 .new(h1 .X,rI.Y+eY(h0),h1 .Z),c5 .Position)else a5(h0,c5 .Position+Vector3 .new(0,c5 .Size.Y/2+3,0),h1)
end end ar(0.3)local h2=aq:FindFirstChild("Remotes")h2=h2 and h2:FindFirstChild("ClanRequest")if not h2 then N.nextAt,N.msg=H()+60,"the game's help remote is missing"return end
local ln,cp=pcall(function()return h2:InvokeServer("help",bE.st:GetAttribute("PourOwner"),tonumber(bE.st.Name))end)
if ln and type(cp)=="table"and cp.ok then N.n,N.fails=N.n+1,0 N.skipIt(bE.id,"helped")K(("HELPED %s's wax (station %s)"):format(bE.p.DisplayName,bE.st.Name))
N.msg=("helped %d waxes here%s"):format(N.n,N.calls>0 and(", "..N.calls.." for the guild")or"")elseif ln and type(cp)=="table"and tostring(cp.reason or""):lower():find("walk up",1,true)and lm<2 then
N.tries[bE.id]=lm+1 N.nextAt=H()+0.3 elseif ln and type(cp)=="table"and tostring(cp.reason or""):lower():find("moment",1,true)then
N.waits=(N.waits or 0)+1 N.nextAt=H()+1.6 else local BS=(ln and type(cp)=="table"and tostring(cp.reason or"refused"))or("error: "..tostring(cp))
N.skipIt(bE.id,BS)N.fails=N.fails+1 if N.fails<=3 then K(("help refused for %s's wax: %s"):format(bE.p.DisplayName,BS))end
if N.fails>=5 then N.fails,N.nextAt,N.msg=0,H()+60,"the server keeps refusing helps - trying again in a minute"
N.goHome()end end N.nextAt=math.max(N.nextAt,H()+1.2)end function N.onCall(cq)if not y.HelpGuild or type(cq)~="table"or cq.p~="help"or cq.mine or cq.u==D.uid or not cq.u then return end
task.delay(1+math.random()*2,function()if not(j.alive and y.HelpGuild)then return end local h3=aq:FindFirstChild("Remotes")
h3=h3 and h3:FindFirstChild("ClanRequest")if not h3 then return end local BT,h4=pcall(function()return h3:InvokeServer("callHelp",cq.u)end)
local BU=tostring(cq.n or cq.un or cq.u)if BT and type(h4)=="table"and h4 .ok then N.calls=N.calls+1 K(("HELPED guildmate %s's wax from here (their call)"):format(BU))
else K(("guild call from %s: %s"):format(BU,(BT and type(h4)=="table"and tostring(h4 .reason or"refused"))or tostring(h4)))
end end)end local function a0(Ov,BV,...)if j.busy then return end j.busy,j.busyText=true,Ov if o.hold and BV~=N.step then pcall(o.unpin)end
local Ow=j.gen local Ox,BW=pcall(BV,...)if j.gen~=Ow then return end j.busy,j.busyText=false,""if not Ox and BW~=m6 then K("ERR "..tostring(BW))end
end local function Oy()if y.Campfire and P.seat()then if A.at and P.tickAt then A.at=A.at+(H()-P.tickAt)end P.tickAt=H()
P.due()j.reason,j.level=P.msg,"ok"return end P.tickAt=nil local bm,Oz,OA=Bg()j.reason,j.level=Oz,OA if bm=="place"then a0("waxing...",J.place)
elseif bm=="crate"then a0("opening crate...",e3,true)elseif bm=="cratesmart"then a0("opening crate...",A.smart)
elseif bm=="cratewin"then a0("opening the crate window...",ob)elseif bm=="nocrate"then a0("discarding crate...",e3,false)
elseif bm=="cratedrop"then a0("discarding a crate that would not open...",A.drop)elseif bm=="sell"then a0("selling...",qC)
elseif bm=="buy"then a0("buying...",wl,false)elseif not bm and not j.matchSince and ad.due()then a0("grabbing a butter from the admin shower...",ad.grab)
elseif not bm and not j.matchSince and P.due()then a0("sitting at the campfire...",P.sit)elseif not bm and not j.matchSince and Q.pullDue()and not al()and not(ca()and a3(ca().name))then
a0("pulling the lever for a quest...",Q.pull)elseif y.Collect and not j.matchSince and H()-j.lastCollect>=(Q.collectLeft>0 and y.Quests and math.min(y.Every,15)or y.Every)then
a0("collecting money...",Nv)elseif not bm and not j.matchSince and N.due()then a0("helping a wax...",N.step)elseif N.home and not y.Help then
a0("coming back...",N.goHome)elseif not j.busy then o.parkTick()end end function d9(lo,OB)if lo==j.running then return end
j.running=lo if not OB then y.AutoStart=lo end if lo then j.capHit,j.placeFails,j.cashFails,j.sellFails,j.crateFails=false,0,0,0,0
A.lastFail,A.summonFails,A.ignoreUntil=0,0,0 j.noCashUntil,j.matchSince=0,nil j.lastCollect=H()j.plot=dz()or j.plot
K("START")else j.reason="stopped"K("STOP")end end do local bU=eU(aD.auto)if bU==nil then bU=eU(aD.autoOld)end
if type(bU)=="string"then bU=bU:gsub("%s+$","")if bU~=""then j.autoload=bU local OC=nK(bU)K(OC and("loaded config "..bU)or("config "..bU.." could not be loaded"))
end end end local function aa(OD,OE,OF)return Color3 .fromRGB(OD,OE,OF)end local z={win=aa(28,27,25),side=aa(22,21,19),surf=aa(40,39,35),ctl=aa(54,52,47),ctl2=aa(68,65,57),
well=aa(23,22,20),hair=aa(49,47,43),t1=aa(246,243,236),t2=aa(185,180,168),t3=aa(151,146,134),butter=aa(255,214,90),butterLow=aa(233,188,63),slice=aa(255,231,154),sliceLow=aa(241,205,103),
ink=aa(43,33,6),cream=aa(168,159,137),other=aa(104,99,87),good=aa(143,214,160),warn=aa(245,174,99),bad=aa(247,138,123),black=aa(0,0,0),markOn=aa(169,134,42),markOff=aa(74,71,63),none=aa(185,190,201),
}z.bg,z.panel,z.panel2,z.raise,z.lit,z.line=z.win,z.surf,z.ctl,z.ctl,z.ctl2,z.hair z.text,z.dim,z.faint,z.accent,z.accent2,z.info,z.white=z.t1,z.t2,z.t3,z.butter,z.cream,z.cream,z.t1
local h5={Common=z.none,Rare=aa(106,169,255),Epic=aa(185,137,255),Legendary=aa(255,201,74),Mythic=aa(255,111,165),Celestial=aa(147,169,255),Divine=aa(255,155,87),Dream=aa(232,213,142),
Limited=aa(255,107,114),Exotic=aa(95,224,203),Cosmic=aa(160,143,255),["Sugar Rush"]=aa(255,118,216),Picnic=aa(255,108,96),Dotonbori=aa(80,226,255),["Night Market"]=aa(80,226,255),
Bakery=aa(240,178,122),["Bake Shop"]=aa(240,178,122),Carnival=aa(255,128,72),["Cat Cafe"]=aa(214,168,255),["Cat Café"]=aa(214,168,255),
Sleepover=aa(122,162,255),["Snack Run"]=aa(255,92,72),}local as={x=Enum.Font.GothamBold,b=Enum.Font.GothamBold,m=Enum.Font.GothamMedium,r=Enum.Font.Gotham,mono=Enum.Font.Code}
local c={shown=setmetatable({},{__mode="k"}),was=setmetatable({},{__mode="k"}),sw=setmetatable({},{__mode="k"}),
ord=setmetatable({},{__mode="k"}),nameOf=setmetatable({},{__mode="k"}),ic=setmetatable({},{__mode="k"}),kit=45,small=0,tabsAll={},
built={},conns={},locks={},lazy={},def={},pages={},paint={},gone={},lit={},tab="farm"}c.KIND={title={"b",24},num={"b",26},now={"b",19},sec={"b",18},bodyb={"b",17},body={"m",17},
smallb={"b",16},smallm={"m",16},small={"r",16},tinym={"m",15},tiny={"r",15}}c.face="BuilderSans"if not pcall(function()
local BX,BY,BZ,B0=Enum.Font.BuilderSansExtraBold,Enum.Font.BuilderSansBold,Enum.Font.BuilderSansMedium,Enum.Font.BuilderSans
if not(BX and BY and BZ and B0)then error("none")end as.x,as.b,as.m,as.r=BX,BY,BZ,B0 end)then c.face="Gotham"
for XR,B1 in pairs(c.KIND)do B1[2]=math.max(12,math.floor(B1[2]*0.83+0.5))end end pcall(function()local B2=Enum.Font.RobotoMono if B2 then as.mono=B2 end end)
pcall(function()local B3="rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json"
c.iconR,c.iconB=Font.new(B3,Enum.FontWeight.Regular),Font.new(B3,Enum.FontWeight.Bold)end)pcall(function()c.TS=game:GetService("TweenService")end)
local function V(OG,OH,OI)local OJ,rJ=pcall(Instance.new,OG)if not OJ then j.uiErrs=j.uiErrs+1 return nil end
for OK,OL in pairs(OH)do if not pcall(function()rJ[OK]=OL end)then j.uiErrs=j.uiErrs+1 end end rJ.Parent=OI return rJ
end function c.put(fz,rK)if not fz or c.shown[fz]==rK then return end c.shown[fz]=rK fz.Text=rK if c.sw[fz]then c.skin(fz)end
end function c.prop(h6,fA,rL,lp)if not h6 then return end local h7=c.was[h6]if not h7 then h7={}c.was[h6]=h7 end
if lp==nil then lp=rL end if h7[fA]==lp then return end h7[fA]=lp if c.anim and c.anim>0 and c.TS and(fA=="Position"or fA=="BackgroundTransparency")then
c.anim=c.anim-1 local OM=pcall(function()c.TS:Create(h6,TweenInfo.new(0.12),{[fA]=rL}):Play()end)if OM then return end
end h6[fA]=rL end function c.fresh(B4)for XS,ON in ipairs(c.conns[B4]or{})do pcall(function()ON:Disconnect()end)end
c.conns[B4]={}end function c.on(OO,OP)local rM=OO:Connect(OP)if c.scope then table.insert(c.conns[c.scope],rM)else aA(rM)end
return rM end function c.lockOf(OQ)local B5=c.nameOf[OQ]return B5 and c.locks[B5]or nil end local function ae(B6,OR)
c.on(B6 .MouseButton1Click,function()local B7=c.lockOf(B6)if B7 then c.toast(B7,"lock")return end OR()end)end
c.SIZES={Compact={640,460},Normal={760,540},Large={760,540}}local lq=aw.CurrentCamera local function rN()local OS,lr=pcall(function()return lq and lq.ViewportSize end)
if OS and lr and lr.X>50 and lr.Y>50 then return lr end end function c.measure()local bn=rN()or{X=1280,Y=800}
local aj={vw=bn.X,vh=bn.Y,scale=1,phone=bn.X<900 or bn.Y<500}if aj.phone then aj.w=math.min(math.clamp(math.floor(bn.X*0.75),math.min(420,bn.X-16),640),bn.X-16)
aj.h=math.clamp(bn.Y-16,200,480)aj.side,aj.top,aj.pad,aj.spad,aj.gap,aj.icons,aj.nav=52,48,14,14,10,true,8 else
local B8=c.SIZES[j.winSize]or c.SIZES.Normal aj.w,aj.h=math.min(B8[1],bn.X-24),math.min(B8[2],bn.Y-24)if j.winSize=="Large"then
aj.scale=math.clamp(math.min((bn.X-24)/aj.w,(bn.Y-24)/aj.h),1,1.2)end aj.icons=j.winSize=="Compact"aj.side,aj.top,aj.pad,aj.spad,aj.gap,aj.nav=aj.icons and 52 or 176,56,20,16,12,12
end aj.inner=aj.w-aj.side-2*aj.pad aj.sinner=aj.inner-2*aj.spad c.KIND.title[2],c.KIND.num[2]=aj.phone and 22 or 24,aj.phone and 23 or 26
c.L=aj return aj end c.ADV="2326425455845527313144572639263155355253565253485353262757575745836056626151506363234958487764655465555555636085595954313131403929485249525032535121214721755151525233462951497047494737293757"
function c.wide(B9,OT)local B_,rO=c.KIND[OT]or c.KIND.body,0 for OU=1,#B9 do local ls=B9:byte(OU)-32 rO=rO+((ls>=0 and ls<95)and tonumber(c.ADV:sub(2*ls+1,2*ls+2))or 50)/100
end return math.ceil(rO*B_[2]*(B_[1]=="b"and 1.03 or 1)*(c.face=="Gotham"and 1.32 or 1))end local function ag(Ca,OV)V("UICorner",{CornerRadius=UDim.new(0,OV or 9)},Ca)return Ca end
function c.edge(OW)return V("UIStroke",{Color=z.black,Thickness=1,Transparency=0.65,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},OW)end
function c.pad(OX,Cb,Cc,OY,OZ)return V("UIPadding",{PaddingLeft=UDim.new(0,Cb or 0),PaddingTop=UDim.new(0,Cc or 0),
PaddingRight=UDim.new(0,OY or Cb or 0),PaddingBottom=UDim.new(0,OZ or Cc or 0)},OX)end function c.list(O0,O1)
return V("UIListLayout",{Padding=UDim.new(0,O1 or 0),SortOrder=Enum.SortOrder.LayoutOrder,FillDirection=Enum.FillDirection.Vertical},O0)
end function c.nextIn(Cd)local Ce=(c.ord[Cd]or 0)+1 c.ord[Cd]=Ce return Ce end function c.box(O2,O3,O4,h8,h9,Cf,Cg)
local Ch=V("Frame",{Position=UDim2 .new(0,O3,0,O4),Size=UDim2 .new(type(h8)=="table"and h8[1]or 0,type(h8)=="table"and h8[2]or h8,
type(h9)=="table"and h9[1]or 0,type(h9)=="table"and h9[2]or h9),BackgroundColor3=Cf or z.surf,BackgroundTransparency=Cf and 0 or 1,BorderSizePixel=0},O2)
if Cg then ag(Ch,Cg)end return Ch end function c.tx(O5,O6,O7,O8,O9,O_,Pa)local Ci=c.KIND[O7]return V("TextLabel",{Text=O6 or"",Font=as[Ci[1]],TextSize=Ci[2],TextColor3=O8 or z.t1,BackgroundTransparency=1,
BorderSizePixel=0,Position=O9 or UDim2 .new(0,0,0,0),Size=O_ or UDim2 .new(1,0,1,0),TextWrapped=false,TextTruncate=Enum.TextTruncate.AtEnd,TextYAlignment=Enum.TextYAlignment.Center,
TextXAlignment=Pa and Enum.TextXAlignment.Right or Enum.TextXAlignment.Left},O5)end function c.rich(rP)if rP then rP.RichText=true end return rP end
function c.part(Pb,Pc,rQ)local rR=c.KIND[Pc]return('<font face="%s%s" size="%d" color="rgb(%d,%d,%d)">%s</font>'):format(c.face,rR[1]=="b"and"Bold"or(rR[1]=="m"and"Medium"or""),rR[2],
math.floor(rQ.R*255+0.5),math.floor(rQ.G*255+0.5),math.floor(rQ.B*255+0.5),Pb)end function c.icon(Pd,Pe,rS,Pf,Pg,Ph)
local lt=V("TextLabel",{Text=Pe,TextSize=rS,TextColor3=Pf,BackgroundTransparency=1,BorderSizePixel=0,Position=Pg,Size=UDim2 .new(0,rS,0,rS),Visible=false},Pd)
if lt and c.iconR then lt.Visible=pcall(function()lt.FontFace=Ph and c.iconB or c.iconR end)end return lt end
function c.dotAt(Pi,Pj,Pk,rT,Pl)return c.box(Pi,Pj,Pk,rT or 8,rT or 8,Pl or z.t3,math.ceil((rT or 8)/2))end function c.logo(Cj,Ck,Cl,fB)
local Cm=fB and 22 or 16 c.box(Cj,Ck,Cl,fB and 19 or 14,Cm,z.butter,fB and 5 or 4)c.box(Cj,Ck+(fB and 21 or 16),Cl,fB and 7 or 5,Cm,z.butter,fB and 3 or 2)
end function c.btn(Pm,Cn,aN)aN=aN or{}local Co=aN.small and"smallb"or"bodyb"local Cp=aN.big and 20 or(aN.small and 12 or 14)
local Cq=aN.w or(c.wide(Cn,Co)+2*Cp+(aN.icon and 26 or 0))local Cr=aN.big and 44 or(aN.small and 32 or 36)local eb=V("TextButton",{Text=Cn,Font=as.b,TextSize=c.KIND[Co][2],AutoButtonColor=true,BorderSizePixel=0,
BackgroundColor3=aN.kind=="main"and z.butter or z.ctl,BackgroundTransparency=aN.kind=="text"and 1 or 0,TextColor3=(aN.kind=="main"and z.ink)or(aN.kind=="danger"and z.bad)or(aN.kind=="text"and z.t2)or z.t1,
Size=UDim2 .new(0,Cq,0,Cr)},Pm)ag(eb,aN.big and 11 or 9)if aN.icon then eb.TextXAlignment=Enum.TextXAlignment.Left
c.pad(eb,Cp+26,0,0,0)c.ic[eb]=c.icon(eb,aN.icon,18,eb.TextColor3,UDim2 .new(0,-26,0.5,-9))end return eb,Cq,Cr
end function c.iconBtn(Pn,rU,Po,Pp,Cs)local lu=V("TextButton",{Text=c.iconR and""or(rU=="x"and"X"or(rU=="minus"and"-"or"o")),Font=as.b,TextSize=16,TextColor3=z.t2,
Position=UDim2 .new(1,Po,0,Pp),Size=UDim2 .new(0,32,0,32),BackgroundColor3=z.ctl,BackgroundTransparency=Cs and 0 or 1,
BorderSizePixel=0,AutoButtonColor=true},Pn)ag(lu,8)c.ic[lu]=c.icon(lu,rU,18,Cs and z.t1 or z.t2,UDim2 .new(0,7,0,7))
return lu end function c.field(Pq,Pr,Ps,Pt,Ct)local lv=V("TextBox",{Text=Pr,PlaceholderText=Ps or"",Size=UDim2 .new(0,Pt,0,36),BackgroundColor3=z.well,BorderSizePixel=0,
Font=as.m,TextSize=c.KIND.body[2],TextColor3=z.t1,PlaceholderColor3=z.t3,ClearTextOnFocus=false,TextTruncate=Enum.TextTruncate.AtEnd,
TextXAlignment=Enum.TextXAlignment.Left},Pq)ag(lv,9)c.pad(lv,12,0,12,0)if Ct then c.tx(lv,Ct,"small",z.t3,nil,nil,true)end
return lv end function c.put2(Cu,Pu)local Pv,Pw=pcall(function()return Cu:IsFocused()end)if not(Pv and Pw)then c.put(Cu,Pu)end
end function c.commit(bo,Px,rV)c.on(bo.FocusLost,function()if c.lockOf(bo)then c.shown[bo]=nil c.put(bo,rV())return end
local Py,Pz=Px(bo.Text)c.shown[bo]=nil if Py then c.put(bo,rV())c.saveSoon()return end c.toast(Pz or"That is not a number I can use","warn")
bo.TextColor3=z.bad task.delay(0.8,function()if j.alive and bo.Parent then bo.TextColor3=z.t1 c.shown[bo]=nil c.put(bo,rV())end
end)end)end function c.sect(Cv,Cw,Cx)local Cy=V("Frame",{Size=UDim2 .new(1,0,0,26),BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=c.nextIn(Cv)},Cv)
local rW=c.wide(Cw,"sec")+8 c.tx(Cy,Cw,"sec",z.t1,UDim2 .new(0,0,0,7),UDim2 .new(0,rW,0,19))if Cx then return c.tx(Cy,Cx,"tiny",z.t2,UDim2 .new(0,rW,0,9),UDim2 .new(1,-rW,0,16),true)end
end function c.surf(Cz,PA,PB)local lw=V("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=z.surf,BorderSizePixel=0,
LayoutOrder=c.nextIn(Cz)},Cz)ag(lw,12)c.list(lw,PB)c.pad(lw,c.L.spad,PA or 4)return lw end function c.plain(CA,PC,rX)
local CB=V("Frame",{Size=UDim2 .new(1,0,0,PC),BackgroundColor3=rX or z.win,BackgroundTransparency=rX and 0 or 1,BorderSizePixel=0,
LayoutOrder=c.nextIn(CA)},CA)if rX then ag(CB,12)end return CB end function c.hair(PD,PE)if PE>1 then c.box(PD,0,0,{1,0},1,z.hair)end end
function c.note(PG,PH,rY,PI)local rZ=c.plain(PG,18)local PJ=rY and c.icon(rZ,rY,16,z.t3,UDim2 .new(0,c.L.spad,0,1))or c.dotAt(rZ,c.L.spad,5,8,PI or z.t3)
return c.tx(rZ,PH,"small",z.t2,UDim2 .new(0,c.L.spad+17+(rY and 8 or 0),0,0),UDim2 .new(1,-(2*c.L.spad+17),1,0)),PJ
end function c.kvRow(CC,PK,ec)local CD=c.nextIn(CC)local r0=V("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,BorderSizePixel=0,
LayoutOrder=CD},CC)c.hair(r0,CD)ec=ec or 104 local CE=ec>0 and c.tx(r0,PK,"smallm",z.t1,UDim2 .new(0,0,0,9),UDim2 .new(0,ec,0,16))or nil
if not CE then ec=-12 end local fC=c.tx(r0,"","small",z.t2,UDim2 .new(0,ec+12,0,0),UDim2 .new(1,-(ec+12),0,34))
fC.AutomaticSize,fC.TextWrapped,fC.TextTruncate,fC.TextYAlignment=Enum.AutomaticSize.Y,true,Enum.TextTruncate.None,Enum.TextYAlignment.Top
c.pad(fC,0,9,0,9)return fC,CE end function c.empty(PL,PM)local CG=c.surf(PL,14)local lx=c.tx(CG,PM,"small",z.t2,nil,UDim2 .new(1,0,0,16))
lx.TextWrapped,lx.TextTruncate,lx.AutomaticSize=true,Enum.TextTruncate.None,Enum.AutomaticSize.Y return lx,CG
end function c.stats(PN,PO,CH)local CI=c.L local r1=c.plain(PN,CH and 70 or 50)local CJ,ly={},{0,0.355,0.73}for fD,PP in ipairs(PO)do
local PQ=((ly[fD+1]or 1)-ly[fD])local CK,lz=UDim2 .new(ly[fD],CI.spad*(1-ly[fD]),0,0),nil lz=function(PR)return UDim2 .new(PQ,-(fD==3 and CI.spad*0.27 or 12),0,PR)end
local function r2(PS)return UDim2 .new(CK.X.Scale,CK.X.Offset,0,PS)end local r3={k=c.tx(r1,PP,"small",z.t2,r2(2),lz(16)),v=c.rich(c.tx(r1,"-","num",z.t1,r2(20),lz(28)))}
r3 .v.TextTruncate=Enum.TextTruncate.None if CH then r3 .f=c.tx(r1,"","tiny",z.t2,r2(51),lz(16))end CJ[fD]=r3
end return CJ end function c.srow(CL,PT,PU,lA)lA=lA or{}local CM=c.nextIn(CL)local lB=V("TextButton",{Name="Row",Text="",TextTransparency=1,TextSize=8,Font=as.r,Size=UDim2 .new(1,0,0,56),
BackgroundColor3=z.surf,BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,LayoutOrder=CM},CL)c.hair(lB,CM)
local r4={b=lB,page=c.scope,ctl={},wide=lA.wide==true and c.L.phone,grow=lA.grow~=false,subText=PU,subCol=z.t2}
r4 .title=c.tx(lB,PT,"body",z.t1)c.sw[lB]=r4 return r4 end function c.add(CN,CO,PV,PW)CN.ctl[#CN.ctl+1]={CO,PV,PW}return CO end
function c.geo(ah)local lC,CP,CQ=0,#ah.ctl,ah.wide and 8 or 16 for PY,PZ in ipairs(ah.ctl)do lC=lC+PZ[2]+(PY>1 and CQ or 0)end
local r5=(ah.wide or CP==0)and c.L.sinner or c.L.sinner-lC-16 local fE=ah.locked or ah.subText local r6=ah.locked and c.iconR and 20 or 0
local lD=(fE and ah.grow and c.wide(fE,"tiny")>r5-r6)and 2 or 1 local lE=fE and(20+16*lD)or 19 local CS=ah.wide and(lE+20+(CP>0 and 44 or 0))or math.max(56,lE+20)
local h_=ah.wide and 10 or math.floor((CS-lE)/2)ah.b.Size=UDim2 .new(1,0,0,CS)ah.title.Position,ah.title.Size=UDim2 .new(0,0,0,h_),UDim2 .new(0,r5,0,19)
if fE and not ah.sub then ah.sub=c.tx(ah.b,"","tiny",z.t2)end if ah.sub then ah.sub.Visible=fE~=nil ah.sub.Position,ah.sub.Size=UDim2 .new(0,r6,0,h_+20),UDim2 .new(0,r5-r6,0,16*lD)
ah.sub.TextWrapped,ah.sub.TextYAlignment=lD>1,lD>1 and Enum.TextYAlignment.Top or Enum.TextYAlignment.Center c.put(ah.sub,fE or"")
c.prop(ah.sub,"TextColor3",ah.locked and z.t2 or ah.subCol)end if ah.locked and not ah.lockI then ah.lockI=c.icon(ah.b,"lock-closed",14,z.t2,UDim2 .new(0,0,0,h_+21))end
if ah.lockI then ah.lockI.Visible,ah.lockI.Position=ah.locked~=nil and c.iconR~=nil,UDim2 .new(0,0,0,h_+21)end
local lF=ah.wide and 0 or-lC for XT,lG in ipairs(ah.ctl)do lG[1].Position=ah.wide and UDim2 .new(0,lF,0,h_+lE+8+math.floor((36-lG[3])/2))or UDim2 .new(1,lF,0.5,-math.floor(lG[3]/2))
lF=lF+lG[2]+CQ end return ah.b end function c.sub(be,ia,r7)if not be then return end if be.subText==ia and be.subCol==(r7 or z.t2)then return end
if be.locked or(be.subText==nil)~=(ia==nil)then be.subText,be.subCol=ia,r7 or z.t2 c.geo(be)return end be.subText,be.subCol=ia,r7 or z.t2
c.put(be.sub,ia)c.prop(be.sub,"TextColor3",be.subCol)end c.OFF={OFF=true,GAME=true,["ALL DRAWN"]=true}function c.skin(CT)
local aJ=c.sw[CT]if not aJ then return end local r8=tostring(CT.Text or""):match(":%s*(.-)%s*$")or""local ed=aJ.locked and 0.45 or 0
if aJ.pill then local lH=r8~=""and not c.OFF[r8]c.prop(aJ.pill,"BackgroundColor3",lH and z.t1 or z.ctl)c.prop(aJ.knob,"BackgroundColor3",lH and z.win or z.t3)
c.prop(aJ.knob,"Position",UDim2 .new(0,lH and 19 or 3,0,3),lH)c.prop(aJ.pill,"BackgroundTransparency",ed)c.prop(aJ.knob,"BackgroundTransparency",ed)
end if aJ.opts then c.prop(aJ.track,"BackgroundTransparency",ed)for P0,r9 in pairs(aJ.opts)do local CU=P0==r8
c.prop(r9,"BackgroundTransparency",CU and ed or 1)c.prop(r9,"TextColor3",CU and z.t1 or z.t2)c.prop(r9,"TextTransparency",ed)
end end if aJ.box then c.prop(aJ.box,"BackgroundTransparency",ed)c.prop(aJ.box,"TextTransparency",ed)pcall(function()aJ.box.TextEditable=aJ.locked==nil end)
end c.prop(aJ.title,"TextColor3",aJ.locked and z.t2 or z.t1)end function c.switch(P1,P2,P3,P4,lI)local cr=c.srow(P1,P3,P4,lI)
if lI and lI.pre then lI.pre(cr)end cr.pill=c.add(cr,ag(c.box(cr.b,0,0,40,24,z.ctl),12),40,24)cr.knob=ag(c.box(cr.pill,3,3,18,18,z.t3),9)
c.geo(cr)c.put(cr.b,P2)return cr.b end function c.segs(P5,P6,P7,P8,P9,P_,Qa)local bp=c.srow(P5,P7,P8,Qa)local ib=3
bp.track,bp.opts=ag(c.box(bp.b,0,0,10,34,z.well),9),{}for Qb,lJ in ipairs(P9)do local CV=c.wide(lJ[1],"smallm")+22
local r_=V("TextButton",{Text=lJ[1],Font=as.m,TextSize=c.KIND.smallm[2],TextColor3=z.t2,BackgroundColor3=z.ctl2,
BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=true,Position=UDim2 .new(0,ib,0,3),Size=UDim2 .new(0,CV,0,28)},bp.track)
ag(r_,7)bp.opts[lJ[2]]=r_ ib=ib+CV c.on(r_.MouseButton1Click,function()local CW=c.lockOf(bp.b)if CW then c.toast(CW,"lock")return end
c.did(function()P_(Qb,lJ[2])end)end)end bp.track.Size=UDim2 .new(0,ib+3,0,34)c.add(bp,bp.track,ib+3,34)c.geo(bp)
c.put(bp.b,P6)return bp.b end function c.chip(Qc,Qd,Qe,Qf)local CX=V("TextButton",{Text=Qd,Font=as.m,TextSize=c.KIND.smallm[2],TextColor3=z.t2,BackgroundColor3=z.surf,BorderSizePixel=0,
AutoButtonColor=true,Position=UDim2 .new(1,Qe,0,2),Size=UDim2 .new(0,Qf,0,32)},Qc)ag(CX,8)return CX end function c.lit2(CY,CZ)
c.prop(CY,"BackgroundColor3",CZ and z.ctl2 or z.surf)c.prop(CY,"TextColor3",CZ and z.t1 or z.t2)end function c.sync(C0)
local C1,C2=c.def[C0],rawget(c,C0)if C1 and C2 then c.put(C2,C1 .get())end end function c.syncPage(Qg)for XU,C3 in ipairs(c.names[Qg]or{})do if c.def[C3]then c.sync(C3)end end end
function c.syncAll()for Qh in pairs(c.built)do c.syncPage(Qh)end end function c.did(Qi)c.anim=2 local C4,Qj=pcall(Qi)
if C4 then pcall(c.syncAll)end c.anim=nil if not C4 then K("UI ERR "..tostring(Qj))end if c.paintNow then pcall(c.paintNow)end
c.saveSoon()end function c.saveSoon()j.saveDue=H()+2.5 if j.savePend then return end j.savePend=true task.spawn(function()
while j.alive and H()<j.saveDue do task.wait(0.3)end j.savePend=false if not j.alive or not j.autoload or j.autoload==""then return end
local c6=c.tm()if c6 and not c.stopped(c6)and type(c6 .hk)=="table"and c6 .hk.saveAt then c6 .hk.saveAt=0 return end
local Qk,C5=j.config,y.AutoStart if C5==false and not j.autoTap then local Ql=(eU(aD.cfg.."/"..j.autoload..".txt")or""):match("B|AutoStart|(%d)")
y.AutoStart=Ql~="0"end if c6 and type(c6 .uiSave)=="function"then pcall(c6 .uiSave,j.autoload)else pcall(eV,j.autoload)end
y.AutoStart,j.config=C5,Qk end)end function c.managed(sa,C6)local lK=type(sa)=="string"and sa or c.nameOf[sa]
if not lK then return false end if c.locks[lK]==C6 then return true end c.locks[lK]=C6 c.lockShow(lK)return true
end function c.lockShow(sb)local C7=rawget(c,sb)local ie=C7 and c.sw[C7]if ie and ie.locked~=c.locks[sb]then ie.locked=c.locks[sb]c.geo(ie)c.skin(ie.b)end
end function c.tm()local sc=aB.SAB_TEAM return type(sc)=="table"and sc.alive==true and sc or nil end function c.stopped(sd)
if not sd or type(sd.userStop)~="function"then return false end local Qm,Qn=pcall(sd.userStop)return Qm and Qn==true
end function c.isOn()return j.running or(y.AutoStart and not j.capHit and c.tm()~=nil)end function c.toggleRun()
j.autoTap=nil if not c.isOn()then j.stopAsk=nil d9(true)else j.stopAsk=true if j.running then d9(false)else y.AutoStart,j.reason=false,"stopped"K("STOP")end
end if c.paintNow then pcall(c.paintNow)end end function c.holdStop()if not j.stopAsk then return end if y.AutoStart then j.stopAsk=nil elseif j.running then d9(false)end
end function c.teamSync()local fF=c.tm()local C8=c.stopped(fF)if fF==c.teamSeen and C8==c.stopSeen then return end
c.teamSeen,c.stopSeen=fF,C8 for XV,Qo in ipairs(c.copyKeys(c.locks))do c.managed(Qo,nil)end if fF and type(fF.managedUI)=="function"then pcall(fF.managedUI,c)end
end function c.copyKeys(Qp)local se={}for Qq in pairs(Qp)do se[#se+1]=Qq end return se end function c.money(fG,Qr)
if type(fG)~="number"then return"-"end local cs=1 while math.abs(fG)>=1000 and cs<#eL do fG,cs=fG/1000,cs+1 end
local fH=string.format(Qr and(fG>=100 and"%.0f"or"%.1f")or"%.2f",fG)if fH:find(".",1,true)then fH=fH:gsub("%.?0+$","")end
if fH=="1000"and cs<#eL then fH,cs="1",cs+1 end return fH..(cs>1 and((cs>4 and" "or"")..eL[cs])or"")end function c.dur(bF)
bF=math.max(0,math.floor(tonumber(bF)or 0))if bF>=86400 then return("%d d %d h"):format(math.floor(bF/86400),math.floor(bF%86400/3600))end
if bF>=3600 then return("%d h %d min"):format(math.floor(bF/3600),math.floor(bF%3600/60))end if bF>=60 then return("%d min"):format(math.floor(bF/60))end
return bF.." s"end function c.bare(Qs)return(tostring(Qs):gsub("%s*Butter$",""))end function c.nice(Qt)return((c.bare(ax(Qt)):gsub("(%l)(%u)","%1 %2")))end
c.WORDS={{"^pulling the lever.*","Pulling the lever"},{"^helping a wax.*","Helping with a wax"},{"^collecting money.*","Collecting cash"},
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
{"^running: (.*)",function(Qu)return"Wishing for "..Qu:gsub(" (%d+)m",", %1 min").."."end},{"^(%d+) running, the next one ends in (%d+)m","%1 wishes running, the next ends in %2 min."},
{"^need %$(%S+) to wish for (.*)","Needs $%1 to wish for %2."},{"^teams are already the best.*","Already the best you can have."},
{"^a wax finishes soon.*","Waits: a wax finishes soon."},{"^teams rebuilt (%S+)","Rebuilt at %1."},{"^building%.+","Working on it."},
{"^auto teams is off","Off: you keep the pets you wear."},{"^rebuilding teams.*","Rebuilding the teams."},}function c.say(fI)
fI=tostring(fI or""):gsub("^%[stopped%] ?",""):gsub("%.%.%.$","")for XW,sf in ipairs(c.WORDS)do if fI:find(sf[1])then fI=fI:gsub(sf[1],sf[2],1)break end
end return c.tidy(fI)end function c.tidy(sh)sh=tostring(sh):gsub(" %- ",", "):gsub(" | ",". "):gsub("%s%s+"," "):gsub("%f[%u](%u%u%u%u+)%f[%A]",function(Qv)return Qv:lower()end)
return(sh:gsub("^%l",string.upper))end function c.sayIndex(Qw)local sj={}for sk in(tostring(Qw).." | "):gmatch("(.-) | ")do
sk=sk:gsub("^index: complete","Complete"):gsub("^index: (%d+) to get, (%d+) waxing","%1 missing, %2 on the way")
:gsub("^index / best: off","Off"):gsub("^upgrades: none better.*","Nothing beats your stack"):gsub("^upgrades: (%d+) butters?","%1 butters beat your stack")
:gsub("^best: ","Best butter "):gsub("^crate: ","Best crate "):gsub("^shower: (%d+)","%1 caught in the shower")
sj[#sj+1]=c.tidy(sk)end return table.concat(sj,". ").."."end c.LOGS={{"^HELPED guildmate (.-)'s wax.*","Helped guildmate %1's wax"},{"^HELPED (.-)'s wax %(station (%w+)%)","Helped %1's wax at station %2"},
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
}function c.sayLog(C9)local C_,ig=tostring(C9):match("^(%d%d:%d%d:%d%d) (.*)$")ig=ig or tostring(C9)for XX,sl in ipairs(c.LOGS)do
if ig:find(sl[1])then return C_ or"",(ig:gsub(sl[1],sl[2],1))end end return C_ or"",c.tidy(ig)end c.names={farm={"startB","sBought","sPlaced","sSold","sColl"},
run={"colT","secB","sellT","arT","questT","buyB","plB","sellB","crateB","padB"},but={"ixT","bestT","butList"},
crt={"crateT","bcT","crtList","crtInfo"},pet={"pbT","pwT","pfT","petList"},team={"tmT","tmBuild","tmBuildNow","teamList"},
srv={"helpT","helpGT","gxpT","srvHelp","campT","srvCamp","ghostT","srvGhost"},adm={"admBig","admSub","shT","snapT","admStat"},
set={"startT","rejT","rejB","autoB","pfCalm","pfLite","pfBases","pfHud","pfRender","pfFps","pfMem","pfInfo","cfgName","cfgPick","cfgLoad","cfgSave","cfgAuto","killAsk","killB"},
alt={"altNote"},}for Qx,Qy in pairs(c.names)do for XY,Qz in ipairs(Qy)do c.lazy[Qz]=Qx end end for XZ,QA in ipairs({"reason","tgt","info","log","helpL","campL","questL","arL","ixL","sFree","padL","butInfo","pInfo","planInfo",
"tmInfo","tmList","admBoost","admFeed","cfgMsg","autoMsg","rejMsg","passInfo","tmLead"})do c[QA]={Text=""}end
c.reason.Text="starting"setmetatable(c,{__index=function(sm,Da)local sn=rawget(sm,"lazy")[Da]if sn and not rawget(sm,"built")[sn]and j.alive then
c.build(sn)return rawget(sm,Da)end end})function c.build(bV)if c.built[bV]or not c.pages[bV]then return end c.built[bV],c.conns[bV]=true,c.conns[bV]or{}
local QB,QC=c.scope,c.anim c.scope,c.anim=bV,nil local QD,QE=pcall(c.pages[bV],c[bV])if not QD then j.uiErrs=j.uiErrs+1 K("UI ERR "..bV..": "..tostring(QE))end
for X0,ih in ipairs(c.names[bV]or{})do local lL=rawget(c,ih)if lL then c.nameOf[lL]=ih local lM=c.def[ih]if lM then
c.put(lL,lM.get())if lM.act then c.on(lL.MouseButton1Click,function()local Db=c.locks[ih]if Db then c.toast(Db,"lock")return end
c.did(lM.act)end)end end c.lockShow(ih)end end c.scope,c.anim=QB,QC end function c.evict(bG)if not c.built[bG]then return end
c.built[bG]=nil for X1,QF in ipairs(c.conns[bG]or{})do pcall(function()QF:Disconnect()end)end c.conns[bG]=nil
c.fresh(bG.."List")for X2,QG in ipairs(c.names[bG]or{})do rawset(c,QG,nil)end for QH,QI in pairs(c.sw)do if QI.page==bG then c.sw[QH]=nil end end
if c.gone[bG]then c.gone[bG]()end for X3,Dc in ipairs(c[bG]:GetChildren())do if Dc:IsA("GuiObject")then Dc:Destroy()end end
c.ord[c[bG]]=nil end local so=O:FindFirstChildOfClass("PlayerGui")or O:WaitForChild("PlayerGui")for X4,QJ in ipairs({"SABFarmGui","SABToggle"})do local Dd=so:FindFirstChild(QJ)if Dd then Dd:Destroy()end end
local lN=V("ScreenGui",{Name="SABFarmGui",ResetOnSpawn=false,DisplayOrder=999,IgnoreGuiInset=true,ZIndexBehavior=Enum.ZIndexBehavior.Sibling},so)
local De=V("ScreenGui",{Name="SABToggle",ResetOnSpawn=false,DisplayOrder=1000,IgnoreGuiInset=true,ZIndexBehavior=Enum.ZIndexBehavior.Sibling},so)
c.measure()function c.spot(QK)local lO,Df=QK.Position,rN()or{X=1280,Y=800}return math.floor(lO.X.Scale*Df.X+lO.X.Offset+0.5),math.floor(lO.Y.Scale*Df.Y+lO.Y.Offset+0.5)
end local function bq(ii,QL)local sp=rN()if not(sp and ii and ii.Parent)then return end return pcall(function()
local Dg,Dh=c.spot(ii)local ij=ii.AbsoluteSize local sq=QL and math.max(ij.X,ij.Y)or 70 local Di=math.clamp(Dg,math.min(0,sq-ij.X),math.max(0,sp.X-math.min(ij.X,sq)))
local Dj=math.clamp(Dh,0,math.max(0,sp.Y-math.min(ij.Y,sq)))if Di~=Dg or Dj~=Dh then ii.Position=UDim2 .new(0,Di,0,Dj)end
end)end local function ik(QM)return{c.spot(QM)}end local fJ={}j.dragMoved={}local function sr(il,Dk,ss)aA(il.InputBegan:Connect(function(fK)
if fK.UserInputType~=Enum.UserInputType.MouseButton1 and fK.UserInputType~=Enum.UserInputType.Touch then return end
local su={start=fK.Position,from=Dk.Position,moved=0,target=Dk,input=fK,onDrop=ss}fJ[il],j.dragMoved[il]=su,0
local sv sv=fK.Changed:Connect(function()if fK.UserInputState==Enum.UserInputState.End and fJ[il]==su then fJ[il]=nil
if sv then sv:Disconnect()end if ss then ss(su.moved)end end end)end))end aA(m4 .InputChanged:Connect(function(lP)
if lP.UserInputType~=Enum.UserInputType.MouseMovement and lP.UserInputType~=Enum.UserInputType.Touch then return end
for QN,bW in pairs(fJ)do local sx=bW.target if sx and sx.Parent then local Dl,Dm=lP.Position.X-bW.start.X,lP.Position.Y-bW.start.Y
bW.moved=math.max(bW.moved,math.abs(Dl)+math.abs(Dm))j.dragMoved[QN]=bW.moved sx.Position=UDim2 .new(bW.from.X.Scale,bW.from.X.Offset+Dl,bW.from.Y.Scale,bW.from.Y.Offset+Dm)
end end end))aA(m4 .InputEnded:Connect(function(lQ)if lQ.UserInputType~=Enum.UserInputType.MouseButton1 and lQ.UserInputType~=Enum.UserInputType.Touch then return end
for QO,lR in pairs(fJ)do if lR.input==lQ or lQ.UserInputType==Enum.UserInputType.MouseButton1 then fJ[QO]=nil
if lR.onDrop then lR.onDrop(lR.moved)end end end end))do local ct=c.L local Dn,Do=math.floor((ct.vw-ct.w*ct.scale)/2),math.floor((ct.vh-ct.h*ct.scale)/2)
if j.winPos then Dn,Do=j.winPos[1],j.winPos[2]end c.root=V("Frame",{Name="Root",Size=UDim2 .new(0,ct.w,0,ct.h),Position=UDim2 .new(0,Dn,0,Do),BackgroundTransparency=1,
BorderSizePixel=0},lN)c.scaler=V("UIScale",{Scale=ct.scale},c.root)for X5,ee in ipairs({{10,10,0.93,26},{4,6,0.90,20}})do
local QP=V("Frame",{Position=UDim2 .new(0,-ee[1],0,ee[2]-ee[1]),Size=UDim2 .new(1,2*ee[1],1,2*ee[1]),BackgroundColor3=z.black,
BackgroundTransparency=ee[3],BorderSizePixel=0},c.root)ag(QP,ee[4])end c.body=V("Frame",{Name="Window",Position=UDim2 .new(0,0,0,0),Size=UDim2 .new(1,0,1,0),BackgroundColor3=z.win,BorderSizePixel=0,Active=true,ZIndex=2},c.root)
ag(c.body,16)c.edge(c.body)end c.railBg=V("Frame",{Size=UDim2 .new(0,c.L.side,1,0),BackgroundColor3=z.side,BorderSizePixel=0},c.body)
ag(c.railBg,16)V("Frame",{Size=UDim2 .new(0,16,1,0),Position=UDim2 .new(1,-16,0,0),BackgroundColor3=z.side,BorderSizePixel=0},c.railBg)
c.title=V("Frame",{Size=UDim2 .new(1,0,0,c.L.top),BackgroundTransparency=1,BorderSizePixel=0,Active=true},c.body)
c.brand=c.box(c.railBg,18,16,140,28)c.logo(c.brand,0,6)c.brandL=c.tx(c.brand,"Churn","now",z.t1,UDim2 .new(0,31,0,0),UDim2 .new(1,-31,1,0))
c.tabs=c.railBg local function c7(QQ,QR,Dp)local im=V("TextButton",{Text="",Font=as.b,TextSize=17,TextColor3=z.t2,BackgroundColor3=z.ctl,BackgroundTransparency=1,
BorderSizePixel=0,AutoButtonColor=false},c.railBg)ag(im,9)local Dq={b=im,page=QQ,name=Dp,icon=c.icon(im,QR,18,z.t2,UDim2 .new(0,11,0.5,-9))}
Dq.l=c.tx(im,Dp,"body",z.t2,UDim2 .new(0,40,0,0),UDim2 .new(1,-44,1,0))c.tabsAll[#c.tabsAll+1]=Dq return im end
c.tabFarm=c7("farm","house","Home")c.tabAlt=c7("alt","three-people","Accounts")c.tabRun=c7("run","arrow-rotate-right","Autofarm")
c.tabBut=c7("but","shopping-basket","Butters")c.tabPet=c7("pet","heart","Pets")c.tabSrv=c7("srv","two-people","Server")
c.tabAdm=c7("adm","star","Events")c.tabSet=c7("set","gear","Settings")c.PARENT={crt="but",team="pet"}c.TITLE={farm="Home",alt="Accounts",run="Autofarm",but="Butters",crt="Crates",pet="Pets",team="Teams",srv="Server",adm="Events",set="Settings"}
do c.who=V("TextButton",{Text="",BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false},c.railBg)c.tx(c.who,O.Name,"smallb",z.t1,UDim2 .new(0,0,0,6),UDim2 .new(1,0,0,17))
c.sideDot=c.dotAt(c.who,0,29,8)c.sideL=c.tx(c.who,"","tiny",z.t2,UDim2 .new(0,15,0,25),UDim2 .new(1,-15,0,16))
end local function sy(QS)return V("TextButton",{Text=QS,Font=as.b,TextSize=c.KIND.title[2],TextColor3=z.t1,BackgroundTransparency=1,BorderSizePixel=0,
AutoButtonColor=false,TextXAlignment=Enum.TextXAlignment.Left,Visible=false},c.body)end c.head,c.tabCrt,c.tabTeam=sy("Home"),sy("Crates"),sy("Teams")
c.head.Visible=true c.topDot=c.dotAt(c.body,0,0,8)c.topL=c.tx(c.body,"","small",z.t2)c.minB=c.iconBtn(c.body,"minus",-76,12)
c.xB=c.iconBtn(c.body,"x",-44,12)local function bX()local io=V("ScrollingFrame",{BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=4,ScrollBarImageColor3=z.ctl2,
ScrollBarImageTransparency=0,CanvasSize=UDim2 .new(0,0,0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollingDirection=Enum.ScrollingDirection.Y,Visible=false},c.body)
if not io then error("the window could not be made: no ScrollingFrame")end c.lit[io]={c.list(io,12),c.pad(io,20,0,14,20)}
return io end c.farm,c.run,c.but,c.crt,c.pet=bX(),bX(),bX(),bX(),bX()c.team,c.srv,c.adm,c.set,c.alt=bX(),bX(),bX(),bX(),bX()
c.tabKeys={"farm","alt","run","but","crt","pet","team","srv","adm","set"}function c.layout()local af=c.L c.root.Size,c.scaler.Scale=UDim2 .new(0,af.w,0,af.h),af.scale
c.railBg.Size=UDim2 .new(0,af.side,1,0)c.title.Position,c.title.Size=UDim2 .new(0,af.phone and af.side or 0,0,0),UDim2 .new(1,af.phone and-af.side or 0,0,af.top)
c.brand.Visible,c.brandL.Visible=not af.phone,not af.icons c.brand.Size=UDim2 .new(0,af.icons and 24 or 140,0,28)
if af.icons then c.brand.Position=UDim2 .new(0,16,0,14)else c.brand.Position=UDim2 .new(0,18,0,16)end c.who.Visible=not af.icons
c.who.Position,c.who.Size=UDim2 .new(0,18,1,-58),UDim2 .new(1,-28,0,48)local sz=af.icons and 6 or 10 local ip=af.phone and 8 or 60
local Dr=(af.phone and af.h<330)and math.max(26,math.floor((af.h-16-3*af.nav)/8))or 36 for lS,iq in ipairs(c.tabsAll)do
if lS==3 or lS==6 or(lS==8 and af.phone)then ip=ip+af.nav end iq.b.Position=(lS==8 and not af.phone)and UDim2 .new(0,sz,1,af.icons and-46 or-95)or UDim2 .new(0,sz,0,ip)
iq.b.Size=UDim2 .new(1,-2*sz,0,Dr)iq.l.Visible=not af.icons iq.b.Text=(af.icons and not c.iconR)and iq.name:sub(1,1)or""
ip=ip+Dr end for X6,QT in ipairs({c.head,c.tabCrt,c.tabTeam})do QT.TextSize=c.KIND.title[2]end c.minB.Position=UDim2 .new(1,af.phone and-72 or-76,0,af.phone and 8 or 12)
c.xB.Position=UDim2 .new(1,af.phone and-40 or-44,0,af.phone and 8 or 12)for X7,QU in ipairs(c.tabKeys)do local lT=c[QU]
lT.Position,lT.Size=UDim2 .new(0,af.side,0,af.top),UDim2 .new(1,-(af.side+(af.phone and 4 or 6)),1,-af.top-1)
c.lit[lT][1].Padding=UDim.new(0,af.gap)local sA=c.lit[lT][2]sA.PaddingLeft,sA.PaddingRight,sA.PaddingBottom=UDim.new(0,af.pad),UDim.new(0,af.pad-(af.phone and 4 or 6)),UDim.new(0,af.pad)
end end do local Ds,Dt=c.L.phone and 20 or 24,math.floor(c.L.vh*0.45-20)if j.togPos then Ds,Dt=j.togPos[1],j.togPos[2]end
c.tgRoot=V("Frame",{Size=UDim2 .new(0,52,0,52),Position=UDim2 .new(0,Ds,0,Dt),BackgroundColor3=z.win,BorderSizePixel=0,Active=true},De)
ag(c.tgRoot,16)c.edge(c.tgRoot)c.logo(c.tgRoot,12,15,true)c.tgBtn=V("TextButton",{Text="",Size=UDim2 .new(1,0,1,0),BackgroundTransparency=1,AutoButtonColor=false,BorderSizePixel=0,ZIndex=2},c.tgRoot)
local QV=c.dotAt(c.tgRoot,40,-4,16,z.win)c.tgDot=c.dotAt(QV,3,3,10)c.tgGhost=V("TextButton",{Text="G: OFF",TextTransparency=1,TextSize=8,Size=UDim2 .new(0,84,0,26),Position=UDim2 .new(0.5,-42,1,6),
BackgroundColor3=z.win,AutoButtonColor=true,BorderSizePixel=0},c.tgRoot)ag(c.tgGhost,9)c.edge(c.tgGhost)c.ghostL=c.tx(c.tgGhost,"Ghost off","tinym",z.t2)
c.ghostL.TextXAlignment=Enum.TextXAlignment.Center c.nameOf[c.tgGhost]="ghostT"end ae(c.tgGhost,function()c.did(o.cycleGhost)end)
function c.chipPlace()local sB=c.spot(c.tgRoot)local Du=math.clamp(-16,-sB+4,math.max(-sB+4,c.L.vw-sB-88))c.prop(c.tgGhost,"Position",UDim2 .new(0,Du,1,6),Du)
end function o.paintGhost()local lU=o.ghostMode()c.sync("ghostT")c.put(c.tgGhost,o.GHOST[lU][2])c.put(c.ghostL,lU==2 and"Ghost on"or(lU==1 and"Ghost helps"or"Ghost off"))
c.prop(c.ghostL,"TextColor3",lU>0 and z.t1 or z.t2)end do c.mini=V("Frame",{Name="Mini",Size=UDim2 .new(0,math.min(380,c.L.vw-16),0,52),BackgroundColor3=z.win,BorderSizePixel=0,Active=true,Visible=false},lN)
ag(c.mini,14)c.edge(c.mini)c.logo(c.mini,14,18)c.miniL=c.tx(c.mini,"","smallm",z.t1,UDim2 .new(0,47,0,9),UDim2 .new(1,-140,0,17))
c.miniS=c.tx(c.mini,"","tiny",z.t2,UDim2 .new(0,47,0,27),UDim2 .new(1,-140,0,16))c.miniB=c.iconBtn(c.mini,"stop-small",-84,10,true)
c.miniO=c.iconBtn(c.mini,"two-stacked-squares",-44,10)end function c.bubble(QW,Dv,ir,QY,lV)local sC=28+(ir and 28 or 0)
local is,lW=c.wide(Dv,"smallm")+sC,40 if lV and is>lV then local QZ=math.min(3,math.ceil((is-sC)*1.08/(lV-sC)))
is,lW=lV,22+17*QZ end local lX=V("Frame",{Name="Bubble",Size=UDim2 .new(0,is,0,lW),BackgroundColor3=z.ctl2,BorderSizePixel=0,ZIndex=20},QW)
ag(lX,11)if ir then c.icon(lX,ir,18,QY,UDim2 .new(0,14,0,11))end local Q0=c.tx(lX,Dv,"smallm",z.t1,UDim2 .new(0,ir and 42 or 14,0,0),UDim2 .new(1,ir and-56 or-28,1,0))
Q0 .TextWrapped=lW>40 return lX,is,lW end function c.hint(Q1)if c.hintF then c.hintF:Destroy()c.hintF=nil end
local sD=c.spot(c.tgRoot)local ef,Dw=c.bubble(c.tgRoot,Q1,nil,nil,math.min(420,math.max(sD-20,c.L.vw-sD-72)))
if not ef then return end ef.BackgroundColor3=z.win c.edge(ef)local Q2=sD+62+Dw>c.L.vw ef.Position=UDim2 .new(0,Q2 and-(Dw+10)or 62,0,6)
c.hintF=ef task.delay(4,function()if c.hintF==ef then c.hintF=nil ef:Destroy()end end)end c.TOAST={good={"circle-check",z.good},warn={"triangle-exclamation",z.warn},lock={"lock-closed",z.t2}}
function c.toast(sE,Q3)c.toastText=sE if j.hidden or c.isMini then c.hint(sE)return end if c.toastF then c.toastF:Destroy()c.toastF=nil end
local Dx,it=c.TOAST[Q3 or"good"]or c.TOAST.good,c.L local iu,Q4,Dy=c.bubble(c.body,sE,Dx[1],Dx[2],math.min(440,it.w-it.side-32))
if not iu then return end iu.Position=UDim2 .new(0,it.side+math.floor((it.w-it.side-Q4)/2),1,-16-Dy)c.toastF=iu
task.delay(Dy>40 and 6 or 3,function()if c.toastF==iu then c.toastF=nil iu:Destroy()end end)end function c.menuOff()
if not c.menuF then return end c.fresh("menu")c.menuF:Destroy()c.menuF=nil end function c.menu(Dz,lY,DA,Q5,Q6)
c.menuOff()if#lY==0 then return end local eg,fL=c.L,8 local sF=V("TextButton",{Name="Menu",Text="",BackgroundTransparency=1,AutoButtonColor=false,Size=UDim2 .new(1,0,1,0),BorderSizePixel=0,ZIndex=15},c.body)
c.menuF=sF c.conns.menu={}local function lZ(Q7,Q8)table.insert(c.conns.menu,Q7:Connect(Q8))end lZ(sF.MouseButton1Click,c.menuOff)
pcall(function()lZ(c[c.tab]:GetPropertyChangedSignal("CanvasPosition"),c.menuOff)end)lZ(m4 .InputBegan,function(sG)
if sG.UserInputType~=Enum.UserInputType.MouseButton1 and sG.UserInputType~=Enum.UserInputType.Touch then return end
local l0,l1,DB=sG.Position,c.body.AbsolutePosition,c.body.AbsoluteSize if l0 .X<l1 .X or l0 .Y<l1 .Y or l0 .X>l1 .X+DB.X or l0 .Y>l1 .Y+DB.Y then c.menuOff()end
end)local DC,DD,DE=Dz.AbsolutePosition,c.body.AbsolutePosition,Dz.AbsoluteSize local sH,DF,DG=(DC.X-DD.X)/eg.scale,(DC.Y-DD.Y)/eg.scale,math.max(Q6 or 0,DE.X/eg.scale)
local sI=math.min(#lY*36+8,8*36+8,eg.h-2*fL)local sJ=DF+DE.Y/eg.scale+4 if sJ+sI>eg.h-fL then sJ=math.max(fL,DF-sI-4)end
sH=math.clamp(sH,fL,math.max(fL,eg.w-DG-fL))local DH=V("Frame",{Position=UDim2 .new(0,sH,0,sJ),Size=UDim2 .new(0,DG,0,sI),BackgroundColor3=z.ctl2,BorderSizePixel=0,Active=true},sF)
ag(DH,9)local Q9=V("ScrollingFrame",{Position=UDim2 .new(0,0,0,4),Size=UDim2 .new(1,-4,1,-8),BackgroundTransparency=1,BorderSizePixel=0,
ScrollBarThickness=4,ScrollBarImageColor3=z.t3,CanvasSize=UDim2 .new(0,0,0,#lY*36)},DH)for l2,DI in ipairs(lY)do
local DJ=V("TextButton",{Text="",BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,Position=UDim2 .new(0,0,0,(l2-1)*36),
Size=UDim2 .new(1,0,0,36)},Q9)c.tx(DJ,DI,l2==DA and"smallb"or"small",l2==DA and z.t1 or z.t2,UDim2 .new(0,12,0,0),UDim2 .new(1,-20,1,0))
lZ(DJ.MouseButton1Click,function()c.menuOff()Q5(l2,DI)end)end end function c.twice(c8,DK,Q_)if c.armed==c8 and H()<(c.armedTill or 0)then c.armed=nil Q_()return end
local Ra=c8 .Text c.armed,c.armedTill=c8,H()+4 c8 .Text=DK task.delay(4,function()if j.alive and c8 .Parent and c8 .Text==DK then c8 .Text=Ra end if c.armed==c8 then c.armed=nil end end)
end function c.vis()for X8,DL in ipairs(c.tabKeys)do c[DL].Visible=DL==c.tab and not j.hidden and not c.isMini end end
function c.heads()local l3,l4=c.L,c.PARENT[c.tab]or c.tab local eh=(l4=="but"and c.tabCrt)or(l4=="pet"and c.tabTeam)or nil
local DM=c.PARENT[c.tab]~=nil local l5,cu=l3 .phone and 48 or 56,l3 .side+l3 .pad local DN=c.wide(c.TITLE[l4],"title")+4
c.put(c.head,c.TITLE[l4])c.head.Position,c.head.Size=UDim2 .new(0,cu,0,math.floor(l5/2)-20),UDim2 .new(0,DN,0,40)
c.head.TextColor3=DM and z.t3 or z.t1 c.tabCrt.Visible,c.tabTeam.Visible=eh==c.tabCrt,eh==c.tabTeam cu=cu+DN if eh then
local DO=c.wide(eh.Text,"title")+4 eh.Position,eh.Size=UDim2 .new(0,cu+14,0,math.floor(l5/2)-20),UDim2 .new(0,DO,0,40)
eh.TextColor3=DM and z.t1 or z.t3 cu=cu+14+DO end local DP=l3 .icons and c.tab~="farm"c.topDot.Visible,c.topL.Visible=DP,DP
c.topDot.Position=UDim2 .new(0,cu+12,0,math.floor(l5/2)-4)c.topL.Position,c.topL.Size=UDim2 .new(0,cu+28,0,math.floor(l5/2)-9),UDim2 .new(1,-(cu+28+84),0,18)
end local function sK(c9)c.menuOff()for X9,DQ in ipairs(c.tabKeys)do if DQ~=c9 then c.evict(DQ)end end c.tab=c9
c.build(c9)c.syncPage(c9)c.anim=c.tapped local Rb=c.PARENT[c9]or c9 for X_,bY in ipairs(c.tabsAll)do local c_=bY.page==Rb
c.prop(bY.b,"BackgroundTransparency",c_ and 0 or 1)c.prop(bY.icon,"TextColor3",c_ and z.butter or z.t2)c.prop(bY.b,"TextColor3",c_ and z.butter or z.t2)
c.prop(bY.l,"TextColor3",c_ and z.t1 or z.t2)c.prop(bY.l,"Font",c_ and as.b or as.m)if bY.icon and c.iconR and bY.on~=c_ then bY.on=c_ pcall(function()bY.icon.FontFace=c_ and c.iconB or c.iconR end)end
end c.anim=nil c.heads()c.vis()pcall(function()c[c9].CanvasPosition=Vector2 .new(0,0)end)if c9=="alt"then local DR=c.tm()
local DS=c.altShown or(DR and DR.paint)if type(DS)=="function"then pcall(DS)end end if c.paintNow then pcall(c.paintNow)end
end function c.go(Rc)c.tapped=2 sK(Rc)c.tapped=nil end function c.restyle()c.menuOff()c.measure()c.layout()for Ya,Rd in ipairs(c.tabKeys)do c.evict(Rd)end
sK(c.tab)end ae(c.tabFarm,function()c.go("farm")end)ae(c.tabRun,function()c.go("run")end)ae(c.tabSrv,function()c.go("srv")end)
ae(c.tabAdm,function()c.go("adm")end)ae(c.tabBut,function()c.go("but")end)ae(c.tabSet,function()c.go("set")end)
ae(c.tabCrt,function()c.go("crt")end)ae(c.tabPet,function()c.go("pet")end)ae(c.tabTeam,function()c.go("team")end)
ae(c.tabAlt,function()c.go("alt")end)ae(c.head,function()local DT=c.PARENT[c.tab]if DT then c.go(DT)end end)ae(c.who,function()c.go("farm")end)
local function aO(Re,sL,DU)return{get=function()return Re..(y[sL]and": ON"or": OFF")end,act=function()y[sL]=not y[sL]if DU then DU()end end}
end c.def.colT=aO("COLLECT","Collect",function()j.lastCollect=H()end)c.def.sellT=aO("SELL THEM","SellJunk")c.def.arT=aO("AUTO ROLL","AutoRoll",function()task.spawn(M.apply,"you asked",true)end)
c.def.questT=aO("QUESTS","Quests",function()Q.at=0 end)c.def.crateT=aO("OPEN CRATES","Crates")c.def.helpT=aO("HELP WAXES","Help",function()N.nextAt,N.msg=0,y.Help and"looking for waxes to help"or"off"end)
c.def.helpGT=aO("GUILD CALLS","HelpGuild")c.def.gxpT=aO("GUILD XP BUYS","GuildXpBuy")c.def.campT=aO("CAMPFIRE","Campfire",function()P.nextAt,P.fails,P.lost=0,0,0 end)
c.def.shT=aO("GRAB SHOWER","Shower")c.def.snapT={get=function()return"SNAP GLAZE: "..(y.SnapGlaze~=false and"ON"or"OFF")end,act=function()y.SnapGlaze=y.SnapGlaze==false end}
c.def.pbT,c.def.pwT,c.def.pfT=aO("AUTO ADOPT","PetBuy"),aO("AUTO WISH","PetWish"),aO("AUTO FUSE","AutoFuse")c.def.ghostT={get=function()return o.GHOST[o.ghostMode()][1]end,act=o.cycleGhost}
c.def.startT=aO("START FARMING ON LOAD","AutoStart",function()j.autoTap,j.stopAsk=true,nil end)c.def.rejT=aO("AUTO REJOIN","Rejoin")
c.def.pfCalm={get=function()return"NO ANIMATIONS: "..(y.Calm and"ON"or"OFF")end,act=function()o.calm(not y.Calm)end}
c.def.pfLite={get=function()return"LITE MODE: "..(y.Lite and"ON"or"OFF")end,act=function()o.lite(not y.Lite)end}
c.def.pfHud={get=function()return"HIDE GAME HUD: "..(y.HideHud and"ON"or"OFF")end,act=function()o.hideHud(not y.HideHud)end}
c.def.pfRender={get=function()return"STOP 3D: "..(y.NoRender and"ON"or"OFF")end,act=function()o.render(not y.NoRender)end}
c.def.pfBases={get=function()return o.BASES[o.basesMode()]end,act=function()o.setBases((o.basesMode()+1)%3)end}
function c.setFps(DV)if not o.cap(DV)and DV~=0 then K("this executor cannot cap fps")c.toast("This executor cannot limit the frame rate","warn")end end
c.def.pfFps={get=function()return"FPS CAP: "..((y.FpsCap or 0)~=0 and tostring(y.FpsCap)or"GAME")end,act=function()c.setFps(o.CAPS[((table.find(o.CAPS,y.FpsCap or 0)or 1)%#o.CAPS)+1])end}
c.def.tmT=aO("AUTO TEAMS","Teams",function()if y.Teams and y.TeamNormal==""then y.TeamNormal=J.current()end end)
c.def.tmBuild=aO("AUTO BUILD TEAMS","AutoBuild")function E.changed(Rf)task.spawn(function()pcall(E.tick)if Rf and not E.on()then E.fails,E.pauseUntil=0,0 pcall(E.sync,true)end
end)E.paint()end c.def.ixT={get=function()return"AUTO INDEX: "..(y.AutoIndex and"ON"or"OFF")end,act=function()
local Rg=E.on()y.AutoIndex=not y.AutoIndex E.discAt=-100 E.changed(Rg)end}function c.setBest(Rh)local Ri=E.on()
y.Best=Rh E.stackAt=-100 E.changed(Ri)end c.def.bestT={get=function()local sM=y.Best or 0 return sM==0 and"BEST BUTTER: OFF"or(sM==4 and"BEST: UPGRADES"or("BEST: TOP "..sM))
end,act=function()c.setBest(((y.Best or 0)+1)%5)end}c.def.bcT={get=function()return"BEST CRATE: "..(y.BestCrate and"ON"or"OFF")end,act=function()
local Rj=E.on()y.BestCrate=not y.BestCrate E.changed(Rj)end}function E.paint()for Yb,Rk in ipairs({"snapT","ixT","bestT","bcT","shT"})do c.sync(Rk)end end
function o.paint()for Yc,Rl in ipairs({"pfLite","pfCalm","pfHud","pfRender","pfBases","pfFps"})do c.sync(Rl)end
if rawget(c,"pfMem")then c.put2(c.pfMem,tostring(y.MemLimit))end end function o.applyAll()if y.Lite then o.lite(true)end
if y.Calm then o.calm(true)end if y.HideHud then o.hideHud(true)end if y.NoRender then o.render(true)end if y.HideBases then o.bases(true)end
if(y.FpsCap or 0)~=0 then o.cap(y.FpsCap)end o.paint()end c.pages.farm=function(cv)local au,ai=c.L,{}c.lit.home=ai
local fM=c.plain(cv,72,z.surf)ai.panel=fM ai.dot=c.dotAt(fM,au.spad,21,8)ai.now=c.tx(fM,"","now",z.t1,UDim2 .new(0,au.spad+17,0,14),UDim2 .new(1,-(2*au.spad+17+118),0,22))
ai.sub=c.tx(fM,"","small",z.t2,UDim2 .new(0,au.spad+17,0,39),UDim2 .new(1,-(2*au.spad+17+118),0,18))c.startB=c.btn(fM,"Start",{big=true,icon="play-small",w=106})
c.startB.Position=UDim2 .new(1,-(au.spad+106),0,14)ae(c.startB,c.toggleRun)local l6=c.box(fM,au.spad,74,{1,-2*au.spad},84)
ai.stick=l6 ai.stickL=c.tx(l6,"","body",z.t1,nil,UDim2 .new(0.65,0,0,18))ai.stickN=c.rich(c.tx(l6,"","small",z.t2,UDim2 .new(0.65,0,0,0),UDim2 .new(0.35,0,0,18),true))
local sN=ag(c.box(l6,0,26,{1,0},34,z.well),9)ai.fill=c.box(sN,0,0,10,{1,0})ag(c.box(ai.fill,0,0,{1,0},{1,0},z.butterLow),9)
V("Frame",{Position=UDim2 .new(1,-8,0,0),Size=UDim2 .new(0,8,1,0),BackgroundColor3=z.butterLow,BorderSizePixel=0},ai.fill)
ag(c.box(ai.fill,0,0,{1,0},{1,-7},z.butter),9)V("Frame",{Position=UDim2 .new(1,-8,0,0),Size=UDim2 .new(0,8,1,-7),BackgroundColor3=z.butter,BorderSizePixel=0},ai.fill)
c.box(ai.fill,0,12,{1,0},{1,-19},z.butter)ai.slice=ag(c.box(sN,0,0,7,{1,0},z.sliceLow),3)c.box(ai.slice,0,0,{1,0},{1,-7},z.slice)
ai.track,ai.marks,ai.nums=sN,{},{}ai.stats=c.stats(cv,{"Income","Guild Derby","Cash"},true)local sO=c.plain(cv,162)
ai.two=sO local fN=ag(c.box(sO,0,0,{0.5,-au.gap/2},{1,0},z.surf),12)c.tx(fN,"Wax stations","sec",z.t1,UDim2 .new(0,au.spad,0,13),UDim2 .new(0.6,0,0,19))
ai.busy=c.tx(fN,"","tiny",z.t2,UDim2 .new(0.4,0,0,15),UDim2 .new(0.6,-au.spad,0,16),true)ai.cells,ai.cell=c.box(fN,au.spad,45,{1,4-2*au.spad},44),{}
ai.keys={}for Rm,Rn in ipairs({z.butter,z.cream,z.other,z.ctl2})do ai.keys[Rm]={d=ag(c.box(fN,au.spad,104,8,8,Rn),3),l=c.tx(fN,"","tiny",z.t2,UDim2 .new(0,0,0,100),UDim2 .new(0,10,0,16))}
end ai.next=c.tx(fN,"","tiny",z.t2,UDim2 .new(0,au.spad,0,128),UDim2 .new(1,-2*au.spad,0,16))local fO=ag(c.box(sO,0,0,{0.5,-au.gap/2},{1,0},z.surf),12)
fO.Position=UDim2 .new(0.5,au.gap/2,0,0)c.tx(fO,"Today","sec",z.t1,UDim2 .new(0,au.spad,0,13),UDim2 .new(0.35,0,0,19))
ai.reset=c.tx(fO,"","tiny",z.t2,UDim2 .new(0.3,0,0,15),UDim2 .new(0.7,-au.spad,0,16),true)ai.day={}for DW=1,4 do
local sP=42+(DW-1)*27 ai.day[DW]={i=c.icon(fO,"circle",18,z.t2,UDim2 .new(0,au.spad,0,sP)),l=c.tx(fO,"","small",z.t1,UDim2 .new(0,au.spad+27,0,sP),UDim2 .new(0.62,-au.spad-27,0,18)),
v=c.tx(fO,"","tiny",z.t2,UDim2 .new(0.5,0,0,sP+1),UDim2 .new(0.5,-au.spad,0,16),true)}end c.sect(cv,"Since it started")
local DX,cw=c.plain(cv,116,z.surf),{}for sQ,Ro in ipairs({"bought","waxed","sold","cash pickups","rolls","gifts","crates opened","in your hands"})do
local sR,DY=((sQ-1)%4)/4,14+math.floor((sQ-1)/4)*48 local DZ=au.spad*(1-2*sR)cw[sQ]=c.tx(DX,"0","sec",z.t1,UDim2 .new(sR,DZ,0,DY),UDim2 .new(0.25,-12,0,19))
c.tx(DX,Ro,"tiny",z.t2,UDim2 .new(sR,DZ,0,DY+20),UDim2 .new(0.25,-8,0,16))end c.sBought,c.sPlaced,c.sSold,c.sColl=cw[1],cw[2],cw[3],cw[4]
ai.rolls,ai.gifts,ai.crates,ai.hands=cw[5],cw[6],cw[7],cw[8]c.sect(cv,"What each part is doing")local Rp=c.surf(cv,0)
ai.parts={}for Rq,Rr in ipairs({"Helping","Campfire","Quests","Auto Roll","Index"})do ai.parts[Rq]=c.kvRow(Rp,Rr)end
c.sect(cv,"Activity")ai.log=c.logRows(cv,6)end function c.logRows(Rs,Rt)local Ru,l7=c.surf(Rs,11),{}local function D0(sS)
local sT=V("Frame",{Size=UDim2 .new(1,0,0,24),BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=sS},Ru)l7[sS]={f=sT,a=c.tx(sT,"","tiny",z.t3,nil,UDim2 .new(0,62,1,0)),b=c.tx(sT,"","small",z.t1,UDim2 .new(0,66,0,0),UDim2 .new(1,-66,1,0))}
return l7[sS]end D0(1)return function(D1,Rv)for l8=1,math.max(#l7,math.min(#D1,Rt))do local da=D1[l8]local fP=l7[l8]or(da and D0(l8))
if l8==1 and not da then da={"",Rv or"Nothing yet."}end if fP then c.prop(fP.f,"Visible",da~=nil)if da then local sU=da[1]~=""
c.put(fP.a,da[1])c.put(fP.b,da[2])c.prop(fP.b,"TextColor3",sU and z.t1 or z.t2)c.prop(fP.b,"Position",UDim2 .new(0,sU and 66 or 0,0,0),sU)
end end end end end function c.stickSet(aK,sV,db)if aK.cap~=db then aK.cap=db for Yd,Rw in ipairs(aK.marks)do Rw.f:Destroy()end
for Ye,Rx in ipairs(aK.nums)do Rx:Destroy()end aK.marks,aK.nums={},{}for D2=10,db-1,math.max(10,math.ceil(db/200)*10)do
aK.marks[#aK.marks+1]={x=D2/db,f=V("Frame",{Position=UDim2 .new(D2/db,0,0,0),Size=UDim2 .new(0,1,0,10),BackgroundColor3=z.markOff,
BorderSizePixel=0,ZIndex=3},aK.track)}end for ei=0,3 do local D3=c.tx(aK.stick,tostring(math.floor(db*ei/3+0.5)),"tiny",z.t3,UDim2 .new(ei/3,ei==0 and 0 or(ei==3 and-40 or-20),0,66),UDim2 .new(0,40,0,16))
D3 .TextXAlignment=(ei==0 and Enum.TextXAlignment.Left)or(ei==3 and Enum.TextXAlignment.Right)or Enum.TextXAlignment.Center
aK.nums[ei+1]=D3 end end if aK.fillN==sV then return end aK.fillN=sV local cx=math.clamp(sV/math.max(1,db),0,1)
aK.fill.Visible,aK.slice.Visible=cx>=0.04,cx>0 and cx<1 aK.fill.Size=UDim2 .new(cx,cx<1 and-9 or 0,1,0)aK.slice.Position=cx<0.04 and UDim2 .new(0,0,0,0)or UDim2 .new(cx,-7,0,0)
for Yf,l9 in ipairs(aK.marks)do l9 .f.Visible=math.abs(l9 .x-cx)>0.017 l9 .f.BackgroundColor3=l9 .x<cx and z.markOn or z.markOff
end end function c.meter(cy,fQ,iv,l_,sW,D4,Ry)local ej=iv+l_+sW+D4 if#cy.cell~=ej then for Yg,Rz in ipairs(cy.cell)do Rz:Destroy()end
cy.cell={}local D5=ej>24 and 13 or 20 for sX=1,ej do local D6=ag(c.box(cy.cells,0,0,{1/12,-4},D5,z.ctl),ej>24 and 4 or 5)
D6 .Position=UDim2 .new(((sX-1)%12)/12,0,0,math.floor((sX-1)/12)*(D5+4))cy.cell[sX]=D6 end end for sY,RA in ipairs(cy.cell)do
c.prop(RA,"BackgroundColor3",sY<=iv and z.butter or(sY<=iv+l_ and z.cream or(sY<=iv+l_+sW and z.other or z.ctl)))
end local D7=math.ceil(ej/12)local sZ=52+math.max(2,D7)*(ej>24 and 17 or 24)if ej>24 and D7<3 then sZ=100 end
local dc,dd,RB=fQ.spad,sZ,(fQ.inner-fQ.gap)/2-fQ.spad for RD,s0 in ipairs({{iv," best"},{l_,Ry and" busy"or" Derby"},{sW," other"},{D4," free"}})do
local fR=cy.keys[RD]local s1=s0[1]>0 c.prop(fR.d,"Visible",s1)c.prop(fR.l,"Visible",s1)if s1 then local D8=s0[1]..s0[2]
local ma=c.wide(D8,"tiny")+1 if dc+13+ma>RB then dc,dd=fQ.spad,dd+18 end c.put(fR.l,D8)c.prop(fR.d,"Position",UDim2 .new(0,dc,0,dd+4),dc..":"..dd)
c.prop(fR.l,"Position",UDim2 .new(0,dc+13,0,dd),dc..":"..dd)c.prop(fR.l,"Size",UDim2 .new(0,ma,0,16),ma)dc=dc+13+ma+9
end end local s2=dd+(dd>sZ and 22 or 28)c.prop(cy.next,"Position",UDim2 .new(0,fQ.spad,0,s2),s2)local D9=math.max(162,s2+34)
c.prop(cy.two,"Size",UDim2 .new(1,0,0,D9),D9)end c.pages.run=function(s3)local fS=c.surf(s3)c.colT=c.switch(fS,"COLLECT: ON","Collect cash","Steps on the collector by itself.",{pre=function(mb)
local D_=c.wide("every","small")+2 c.add(mb,c.tx(mb.b,"every","small",z.t2,nil,UDim2 .new(0,D_,0,20)),D_,20)c.secB=c.add(mb,c.field(mb.b,tostring(y.Every),"60",92,"s"),92,36)
end})c.commit(c.secB,function(RE)local iw=tonumber(RE:match("^%s*(%d+)%s*$"))if not iw or iw<1 then K("interval must be a whole number >= 1")return false,"Use whole seconds, 1 or more"end
if iw~=y.Every then y.Every,j.lastCollect=iw,H()K("collect every "..iw.."s")end return true end,function()return tostring(y.Every)end)
c.sellT=c.switch(fS,"SELL THEM: ON","Sell the rest","Butters you did not tick are sold, never waxed.")c.arT=c.switch(fS,"AUTO ROLL: OFF","Auto Roll","Keeps the game's Auto Roll pass running.")
c.questT=c.switch(fS,"QUESTS: OFF","Event quests","Claims them, and pulls or collects when a quest asks.")c.sect(s3,"Do it once")
fS=c.surf(s3)local function mc(RF,RG,RH,RI)local md,s4=c.srow(fS,RF,RG,RI),{}for RJ,RK in ipairs(RH)do local RL,RM,RN=c.btn(md.b,RK,{small=true})
s4[RJ]=c.add(md,RL,RM,RN)end c.geo(md)return md,s4[1],s4[2]end local ix={}c.lit.run=ix ix.pad,c.buyB=mc("Butter on the pad","Nothing right now",{"Buy"},{grow=false})
ix.held,c.plB,c.sellB=mc("What you are holding","Nothing right now",{"Wax","Sell"},{grow=false})ix.crate,c.crateB=mc("Crate on your stand","None right now",{"Open"},{grow=false})
ix.spot,c.padB=mc("Collector spot","Found by itself",{"Use where I stand"},{grow=false})c.byHand(c.buyB,"buying (manual)...",wl,function()
local Ea=i0()if not(Ea and Ea.Enabled)then return"There is nothing on the pad to buy"end if cH()then return"Not enough cash for this one"end
end,function()return j.bought end,"Bought it","The buy did not go through",true)c.byHand(c.plB,"waxing (manual)...",wr,function()
local s5=al()if not s5 then return"There is nothing in your hands"end if not a3(s5)then return c.nice(ab(s5)).." is not ticked, so it is not waxed"end
if gk()<1 then return"Every wax station is busy"end end,function()return j.placed end,"Waxed it","Could not wax it")
c.byHand(c.sellB,"selling...",qC,function()local mf=al()if not mf then return"There is nothing in your hands"end
if E.isLimited(mf)then return"A Limited butter is never sold"end if a3(mf)then return c.nice(ab(mf)).." is ticked, so it is not sold"end
end,function()return j.sold end,"Sold it","Could not sell it")c.byHand(c.crateB,"opening crate...",e3,function()
if not(A.on or A.waiting)then return"There is no crate on your stand"end end,function()return j.crates end,"Opened it",nil,true)
ae(c.padB,function()j.plot=dz()or j.plot local Eb,s6=aH(),j.plot and j.plot:FindFirstChild("RolledSquishyPlaceHolder")
if not(Eb and s6 and s6:IsA("BasePart"))then K("SET PAD: need character and plot")c.toast("Your character or plot has not loaded yet","warn")return end
if o.hold then c.toast(c.lockOf(c.tgGhost)and"You are hidden under the ground. Tap Stop, switch the ghost off, then stand on the spot"or"You are hidden under the ground: switch the ghost off first","warn")return end
j.manualPad=s6 .CFrame:ToObjectSpace(Eb.HumanoidRootPart.CFrame)Nl(j.manualPad)K("collect pad saved at your position")
c.toast("Saved: cash is collected here from now on")end)end function c.byHand(RO,RP,s7,RQ,Ec,RR,Ed,RS)ae(RO,function()
j.plot=dz()or j.plot if j.busy then c.toast("Busy right now: "..c.say(j.busyText):gsub("^%u",string.lower)..". Try again in a moment","warn")return end
local Ee,s8=pcall(RQ)local RT=Ec()if s7==qC then j.sellFails=0 end if s7==e3 then A.lastFail,A.summonFails,A.ignoreUntil,j.crateFails=0,0,0,0 end
if Ee and s8 then c.toast(s8,"warn")end task.spawn(function()a0(RP,s7,RS)if j.alive and not(Ee and s8)then local s9=Ec()>RT
if s9 or Ed then c.toast(s9 and RR or Ed,s9 and"good"or"warn")end end end)end)end local T={at=0,open={},rows={},heads={},view="all",rar=nil,q=""}
c.LST=T function c.tickBox(RU,RV,RW)return ag(c.box(RU,RV,RW,20,20,z.ctl2),6)end function c.tickShow(a7,fT)if a7 .on==fT then return end
a7 .on=fT a7 .box.BackgroundColor3=fT and z.t1 or z.ctl2 if fT and not a7 .mark then a7 .mark=c.icon(a7 .box,"check",14,z.win,UDim2 .new(0,3,0,3),true)
if a7 .mark and not c.iconR then a7 .mark.Visible,a7 .mark.Text,a7 .mark.Font=true,"x",as.b end end if a7 .mark then a7 .mark.Visible=fT end
local RX=a7 .l or a7 .b RX.TextColor3=fT and z.t1 or z.t2 end function c.searchBar(RY,RZ,s_,R0)local ta=c.plain(RY,36)
local bZ,mg=0,{}if R0 then bZ=-32 mg.more=c.iconBtn(ta,"arrow-rotate-right",bZ,2)bZ=bZ-4 end for tb=#s_,1,-1 do
local Ef=c.wide(s_[tb],"smallm")+24 bZ=bZ-Ef mg[tb]=c.chip(ta,s_[tb],bZ,Ef)bZ=bZ-8 end local mh=c.field(ta,"",RZ,10)
mh.Size=UDim2 .new(1,bZ,0,36)mh:FindFirstChildOfClass("UIPadding").PaddingLeft=UDim.new(0,c.iconR and 36 or 12)
c.icon(mh,"magnifying-glass",16,z.t3,UDim2 .new(0,-24,0.5,-8))mg.box=mh return mg end c.pages.but=function(iy)
local Eg=c.surf(iy)c.ixT=c.switch(Eg,"AUTO INDEX: OFF","Fill the Index","Waxes every butter your Index is missing.")
c.bestT=c.segs(Eg,"BEST BUTTER: OFF","Best butters","The top ones, or any that beat your stack.",{{"Off","OFF"},{"Top 1","TOP 1"},{"Top 2","TOP 2"},{"Top 3","TOP 3"},{"Upgrades","UPGRADES"}},function(R1)c.setBest(R1-1)end,{wide=true})
if c.tm()then c.note(iy,"The team picks butters too, so ticks can change by themselves.","lock-closed")end local br=c.searchBar(iy,"Search butters",{"All","Ticked 00","Any rarity   "},true)
br[3].TextXAlignment=Enum.TextXAlignment.Left c.pad(br[3],12,0,0,0)c.icon(br[3],"chevron-small-down",14,z.t3,UDim2 .new(1,-22,0,9))
T.bar,T.view,T.rar,T.q=br,"all",nil,""c.on(br.box:GetPropertyChangedSignal("Text"),function()local td=b7(br.box.Text)
if td==T.q then return end T.q=td task.delay(0.25,function()if j.alive and T.bar==br and T.q==td then c.butRender()end end)
end)ae(br[1],function()T.view,T.rar="all",nil c.butRender()end)ae(br[2],function()T.view=T.view=="ticked"and"all"or"ticked"c.butRender()end)
ae(br[3],function()local mi,Eh={"Any rarity"},1 for Ei=#ac.rarOrder,1,-1 do mi[#mi+1]=c.rarName(ac.rarOrder[Ei])
if ac.rarOrder[Ei]==T.rar then Eh=#mi end end c.menu(br[3],mi,Eh,function(Ej)T.rar=Ej>1 and ac.rarOrder[#ac.rarOrder-Ej+2]or nil c.butRender()end,170)
end)ae(br.more,function()ac.at=0 gu()c.butRender()c.toast("Read the butters again: "..ac.n.." found")end)c.butList=V("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,BorderSizePixel=0,
LayoutOrder=c.nextIn(iy)},iy)c.list(c.butList,6)if gu()then T.open={}for R2,R3 in pairs(ac.members)do for Yh,R4 in ipairs(R3)do if y.Targets[R4]then T.open[R2]=true break end end end
if not next(T.open)then T.open[ac.rarOrder[#ac.rarOrder]or""]=true end end c.butRender()end c.gone.but=function()T.rows,T.heads,T.bar,T.at,T.q,T.view,T.rar={},{},nil,0,"","all",nil end
function c.rarName(Ek)return Ek=="?"and"New"or Ek end function c.setTick(te,El)y.Targets[te]=El or nil if T.rows[te]then c.tickShow(T.rows[te],El==true)end
end function c.butRender()if not c.built.but or not rawget(c,"butList")then return end local Em=c.scope c.fresh("butList")
c.scope="butList"for Yi,En in ipairs(c.butList:GetChildren())do if En:IsA("GuiObject")then En:Destroy()end end
c.ord[c.butList]=nil T.rows,T.heads={},{}if not gu()then c.empty(c.butList,"The butters have not loaded yet. They appear here in a moment.")
T.at=0 c.scope=Em return end T.at=ac.at local tf=0 if T.view=="ticked"then local Eo=c.plain(c.butList,32)c.tx(Eo,"Everything that is ticked","small",z.t2,nil,UDim2 .new(1,-120,1,0))
local tg=c.btn(Eo,"Untick all",{small=true,kind="text",w=96})tg.Position=UDim2 .new(1,-96,0,0)c.on(tg.MouseButton1Click,function()c.twice(tg,"Tap again",function()
for R5 in pairs(y.Targets)do y.Targets[R5]=nil end c.butRender()c.saveSoon()end)end)end for R6=#ac.rarOrder,1,-1 do
local th=ac.rarOrder[R6]local mj={}for Yj,ti in ipairs(ac.members[th]or{})do if(T.q==""or b7(ax(ti)):find(T.q,1,true))and(T.view~="ticked"or y.Targets[ti])then mj[#mj+1]=ti end
end if#mj>0 and(not T.rar or T.rar==th)then tf=tf+1 c.butGroup(th,mj)end end if tf==0 then c.empty(c.butList,T.view=="ticked"and"Nothing is ticked. Tap All and pick what to buy and wax."or"No butter by that name.")end
c.scope=Em c.paint.but()end function c.butGroup(de,iz)local tj=T.open[de]or T.q~=""or T.view=="ticked"or T.rar==de
local ek=V("TextButton",{Text="",BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,Size=UDim2 .new(1,0,0,34),
LayoutOrder=c.nextIn(c.butList)},c.butList)ag(c.box(ek,0,12,10,10,h5[de]or z.none),3)local tk=c.wide(c.rarName(de),"bodyb")+4
c.tx(ek,c.rarName(de),"bodyb",z.t1,UDim2 .new(0,19,0,7),UDim2 .new(0,tk,0,20))local iA={list=iz,n=c.tx(ek,"","tiny",z.t2,UDim2 .new(0,19+tk+6,0,9),UDim2 .new(1,-(19+tk+6+112),0,17)),btn=ek,rar=de}
iA.all=c.btn(ek,"Tick all",{small=true,kind="text",w=84})iA.all.Position=UDim2 .new(1,-84-22,0,1)iA.arrow=c.icon(ek,tj and"chevron-small-down"or"chevron-small-right",16,z.t3,UDim2 .new(1,-20,0,9))
T.heads[de]=iA c.on(ek.MouseButton1Click,function()T.open[de]=not tj c.butRender()end)c.on(iA.all.MouseButton1Click,function()
local Ep=false for Yk,R7 in ipairs(iz)do if not y.Targets[R7]then Ep=true break end end for Yl,R8 in ipairs(iz)do c.setTick(R8,Ep)end
c.paint.but()c.saveSoon()end)if not tj then return end local R9=c.plain(c.butList,math.ceil(#iz/2)*36+12,z.surf)
for Eq,iB in ipairs(iz)do local Er=(Eq-1)%2 local ml=V("TextButton",{Text=c.nice(iB),Font=as.m,TextSize=c.KIND.body[2],TextColor3=z.t2,BackgroundTransparency=1,BorderSizePixel=0,
AutoButtonColor=false,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,Position=UDim2 .new(Er/2,Er==0 and c.L.spad or 6,0,6+math.floor((Eq-1)/2)*36),Size=UDim2 .new(0.5,-(c.L.spad+6),0,36)},R9)
c.pad(ml,31,0,0,0)local Es={b=ml,on=false,box=c.tickBox(ml,-31,8)}T.rows[iB]=Es c.tickShow(Es,y.Targets[iB]==true)
c.on(ml.MouseButton1Click,function()c.setTick(iB,not y.Targets[iB])c.paint.but()c.saveSoon()end)end end local function R_()if gu()then c.butRender()end end
function c.crateRows()local Et,iC,tl={},{},{}for Sa,Sb in ipairs(ac.rarOrder)do tl[Sb]=Sa end for Ym,bs in ipairs(W.list())do
local Eu=b7(bs.title or bs.name)local bH=Et[Eu]if not bH then bH={ks={},title=bs.title or bs.name,rar=bs.rar}Et[Eu]=bH iC[#iC+1]=bH end
bH.ks[#bH.ks+1]=bs.k if tonumber(bs.price)and bs.price>0 and not bs.guess then bH.price=math.max(bH.price or 0,bs.price)end
if W.seen[bs.k]then bH.rar=bs.rar or bH.rar end bH.i=#iC end table.sort(iC,function(mm,mn)if(mm.price or 0)~=(mn.price or 0)then return(mm.price or 0)>(mn.price or 0)end
local Ev,Ew=tl[mm.rar or""]or 1000,tl[mn.rar or""]or 1000 if Ev~=Ew then return Ev>Ew end return mm.i>mn.i end)
return iC end function c.crateOn(Sc)for Yn,Sd in ipairs(Sc.ks)do if y.CrateTicks[Sd]then return true end end return false end
c.pages.crt=function(tn)local Ex=c.surf(tn)c.crateT=c.switch(Ex,"OPEN CRATES: ON","Open the crates you tick","The others stay on your stand.")
c.bcT=c.switch(Ex,"BEST CRATE: OFF","Best crate too","The game's most expensive one, also when a new one comes out.")
local to=c.plain(tn,32)c.crtInfo=c.tx(to,"","small",z.t2,UDim2 .new(0,0,0,0),UDim2 .new(1,-150,1,0))local tp=c.btn(to,"Untick all",{small=true,kind="text",w=96})
tp.Position=UDim2 .new(1,-132,0,0)c.on(tp.MouseButton1Click,function()c.twice(tp,"Tap again",function()y.CrateTicks={}W.paint()c.saveSoon()end)end)
ae(c.iconBtn(to,"arrow-rotate-right",-32,0),function()W.build()c.toast("Read the crates again")end)c.crtList=c.plain(tn,10,z.surf)
W.build()end c.gone.crt=function()W.boxes,W.rows,W.built={},{},0 end function W.paint()local tq,tr=0,0 for Yo,Ey in ipairs(W.rows or{})do
local Ez=c.crateOn(Ey.e)tq,tr=tq+1,tr+(Ez and 1 or 0)c.tickShow(Ey,Ez)end if rawget(c,"crtInfo")then c.put(c.crtInfo,("%d crates, %d ticked"):format(tq,tr))end
c.sync("crateT")end function W.build()if not rawget(c,"crtList")then return end local Se=c.scope c.fresh("crtList")
c.scope="crtList"for Yp,EA in ipairs(c.crtList:GetChildren())do if EA:IsA("GuiObject")then EA:Destroy()end end
W.boxes,W.rows={},{}local EB=c.crateRows()c.crtList.Size=UDim2 .new(1,0,0,#EB*40+12)for EC,cz in ipairs(EB)do
local el=V("TextButton",{Text="",BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,Position=UDim2 .new(0,c.L.spad,0,6+(EC-1)*40),Size=UDim2 .new(1,-2*c.L.spad,0,40)},c.crtList)
local Sf={b=el,e=cz,on=false,box=c.tickBox(el,0,10),l=c.tx(el,cz.title,"body",z.t2,UDim2 .new(0,50,0,0),UDim2 .new(1,-190,1,0))}
ag(c.box(el,31,15,10,10,h5[cz.rar or""]or z.none),3)c.tx(el,cz.price and("$"..c.money(cz.price))or"price unknown","small",z.t2,UDim2 .new(1,-140,0,0),UDim2 .new(0,140,1,0),true)
W.rows[EC]=Sf for Yq,Sg in ipairs(cz.ks)do W.boxes[Sg]=el end c.on(el.MouseButton1Click,function()local Sh=not c.crateOn(cz)
for Si,Sj in ipairs(cz.ks)do y.CrateTicks[Sj]=(Sh and Si==#cz.ks)or nil end W.paint()c.saveSoon()end)end W.built=W.at
c.scope=Se W.paint()end c.ROLES={farm="Everyday",full="All busy",glaze="Glazing",wax="Placing wax"}c.pages.pet=function(df)
local iD,aU=c.surf(df),{}c.lit.pet=aU c.pbT=c.switch(iD,"AUTO ADOPT: OFF","Adopt pets","Buys pets marked Adopt when they show up.")
c.pwT=c.switch(iD,"AUTO WISH: OFF","Make wishes","Keeps a wish going for pets marked Wish.")c.pfT=c.switch(iD,"AUTO FUSE: OFF","Fuse into Bigs and Huges","Only when no team gets weaker.")
aU.togo=c.sect(df,"Your best teams"," ")iD=c.surf(df,0)aU.team={}for Yr,ED in ipairs({"farm","full","glaze","wax"})do aU.team[ED]=c.kvRow(iD,c.ROLES[ED])end
aU.fuse=c.note(df,"")aU.note,aU.noteI=c.note(df,"The team picks what to adopt and wish for. Keep one to set it yourself.","lock-closed")
aU.note.Parent.Visible=false local mo=c.searchBar(df,"Search pets",{"All","In a team","Turned on"})aU.bar,aU.q,aU.view=mo,"",1
c.on(mo.box:GetPropertyChangedSignal("Text"),function()local ts=b7(mo.box.Text)if ts==aU.q then return end aU.q=ts
task.delay(0.25,function()if j.alive and c.lit.pet==aU and aU.q==ts then D.build()end end)end)for EE=1,3 do ae(mo[EE],function()aU.view=EE D.build()end)end
c.petList=V("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,BorderSizePixel=0,
LayoutOrder=c.nextIn(df)},df)c.list(c.petList,6)D.build()end c.gone.pet=function()D.rows,D.built,c.lit.pet={},false,nil end
D.RC=h5 function D.state(Sk)local mp=y.Pets[Sk]or{}return mp.b and(mp.g and"BIG"or"ANY")or"",mp.w==true,tonumber(mp.f)==-1
end function D.paintRow(tt)local em=D.rows and D.rows[tt]if not em then return end local mq,EF,EG=D.state(tt)
em.st={b=mq,w=EF,f=EG and"KEEP"or"AUTO"}c.put(em.b,mq==""and"Adopt"or(mq=="BIG"and"Big only"or"Any size"))local Sl=(c.petLocked(tt)and 0.45)or 0
for mr,EH in pairs({[em.b]=mq~="",[em.w]=EF,[em.f]=EG})do local EI=mr~=em.f and Sl or 0 c.prop(mr,"BackgroundTransparency",EH and EI or 1)
c.prop(mr,"TextColor3",EH and z.t1 or z.t2)c.prop(mr,"TextTransparency",EI)end end function c.petLocked(Sm)return c.tm()~=nil and tonumber((y.Pets[Sm]or{}).f)~=-1 end
function D.flag(ms,fU)if fU~="f"and c.petLocked(ms)then c.toast("The team sets this one. Tap Keep first to set it yourself","lock")return end
local aP=y.Pets[ms]or{}if fU=="f"then aP.f=tonumber(aP.f)~=-1 and-1 or nil elseif fU=="b"then if not aP.b then aP.b,aP.g=true,nil elseif not aP.g then aP.g=true else aP.b,aP.g=nil,nil end
elseif aP[fU]then aP[fU]=nil else aP[fU]=true end y.Pets[ms]=(aP.b or aP.g or aP.w or aP.f)and aP or nil D.paintRow(ms)
D.liveAt=0 c.saveSoon()end function D.paintAll()for Sn in pairs(D.rows or{})do D.paintRow(Sn)end for Ys,So in ipairs({"pbT","pwT","pfT"})do c.sync(So)end
end function F.planText(Sp)local Sq=F.dreamT if not Sq then return"working the plan out..."end local Sr,Ss=F.needFor(""),F.needFor("Big")
local en={("%d copies make a Big, %d Bigs a Huge | %d pets worn"):format(Sr,Ss,F.slots())}for Yt,EJ in ipairs(F.dreamTeams or{})do en[#en+1]=EJ.team:upper()..": "..table.concat(EJ.names,", ")end
local EK,EL,EM=F.toGo(Sp)en[#en+1]=(EK+EL+EM==0)and"every planned pet is there"or("to go: %d Huge, %d Big | %d more copies to find"):format(EK,EL,EM)
if F.fuseMsg~=""then en[#en+1]=F.fuseMsg end return table.concat(en,"\n")end function F.toGo(St)local tu,tv,tw=0,0,0
for EN,EO in pairs(F.dreamT or{})do local EP,Su=F.have(EN,St)local Yu,Sv=F.goal(EN)tu=tu+math.max(0,EO.Huge-EP.Huge)
tv=tv+math.max(0,EO.Big-EP.Big)tw=tw+math.max(0,Sv-Su)end return tu,tv,tw end function c.petStatus(EQ,ER)if not ER then return""end
local mt,mu=F.goal(EQ)if not mt then return""end local Sw,ty=F.have(EQ,ER)local iE=(mt.Huge>0 and"Huge")or(mt.Big>0 and"Big")or""
local tz,eo=Sw[iE]or 0,mt[iE]or 0 if iE==""then return("%d of %d"):format(math.min(tz,eo),eo),ty>=mu end if ty>=mu and tz>=eo then return("%s %d of %d"):format(iE,eo,eo),true end
return("%s %d of %d"):format(iE,math.min(tz,eo),eo),false,("%d/%d copies"):format(math.min(ty,mu),mu)end function D.live()
if not D.built then D.build()return end if H()-(D.liveAt or 0)<1 then return end D.liveAt=H()local ES,b0,ep=D.wishes(),D.data(),c.lit.pet
local mv=b0~=D.liveD or H()-(D.liveFull or 0)>5 D.liveD=b0 if mv then D.liveFull=H()end for iF,aQ in pairs(D.rows)do
if mv then aQ.stat=F.status(iF,b0)aQ.word,aQ.full,aQ.more=c.petStatus(iF,b0)end if mv then D.paintRow(iF)end local iG=ES[iF]and math.ceil(ES[iF]/60)
aQ.desc.Text=(iG and("wishing %dm | "):format(iG)or"")..(aQ.stat and(aQ.stat.." | ")or"")..aQ.boostText local dg=aQ.word or""
if iG then dg=(dg~=""and dg..", "or"")..("wish %d min"):format(iG)end if aQ.more and c.wide(aQ.nice.."  ","body")+c.wide(dg..", "..aQ.more,"tiny")<=c.L.sinner-194 then dg=dg..", "..aQ.more end
c.put(aQ.name,dg==""and aQ.nice or(aQ.nice.."  "..c.part(dg,"tiny",(aQ.full and not iG)and z.good or z.t2)))end
if not ep then return end c.prop(ep.note.Parent,"Visible",c.tm()~=nil)local mw,mx=D.buyMsg or"",D.wishMsg or""
local ET,EU=b0 and#(b0 .pets or{})or 0,b0 and tonumber(b0 .maxOwned)or 60 local my=tonumber(O:GetAttribute("PetWishCredits"))or 0
c.pInfo.Text=("pets %d/%d | cash $%s%s\nadopt: %s\nwish: %s"):format(ET,EU,aS(D.money()),my>0 and(" | free wishes "..my)or"",
mw~=""and mw or"-",mx~=""and mx or"-")c.sub(c.sw[c.pbT],(mw~=""and c.stop(c.say(mw))or"Watching the pen.")..(" %d of %d pets."):format(ET,EU))
c.sub(c.sw[c.pwT],(mx~=""and c.stop(c.say(mx))or"Looking for what to wish for.")..(my>0 and(" %d free wishes."):format(my)or""))
if not mv then return end c.planInfo.Text=F.planText(b0)for Yv,Sx in pairs(ep.team)do c.put(Sx,F.dreamT and"None"or"Working it out.")end
for Yw,tA in ipairs(F.dreamT and F.dreamTeams or{})do local EW=ep.team[tA.team]or ep.team[tostring(tA.team):lower()]
if EW then c.put(EW,(table.concat(tA.names,", "):gsub("(%d)x ","%1 ")))end end if F.dreamT then local EX,EY,EZ=F.toGo(b0)
local dh={}if EX>0 then dh[#dh+1]=EX.." Huge"end if EY>0 then dh[#dh+1]=EY.." Big"end if EZ>0 then dh[#dh+1]=EZ.." copies"end
c.put(ep.togo,#dh==0 and"You have every pet they need"or(table.concat(dh,", ").." to go"))end c.put(ep.fuse,("%d copies fuse into a Big, %d Bigs into a Huge.%s"):format(F.needFor(""),F.needFor("Big"),F.fuseMsg~=""and(" "..c.tidy(F.fuseMsg)..".")or""))
end function c.stop(Sy)return(Sy:gsub("[%.%s]+$","")).."."end function D.build()if not rawget(c,"petList")then D.built=false return end
local eq,cA,E0=D.info(),c.lit.pet or{},c.scope c.fresh("petList")c.scope="petList"for Yx,E1 in ipairs(c.petList:GetChildren())do if E1:IsA("GuiObject")then E1:Destroy()end end
c.ord[c.petList]=nil D.rows,D.liveAt,D.liveFull={},0,0 if cA.bar then for E2=1,3 do c.lit2(cA.bar[E2],cA.view==E2)end end
if not eq then c.empty(c.petList,"The pets have not loaded yet. They appear here in a moment.")D.built,c.scope=false,E0
return end local er,E3={},D.order()for Sz=#E3,1,-1 do local iH=E3[Sz]local SA,SB,SC=D.state(iH)local SD=(cA.q or"")==""or b7(D.nice(iH)):find(cA.q,1,true)
if SD and(cA.view~=2 or F.goal(iH))and(cA.view~=3 or SA~=""or SB or SC)then local tB=eq.Pets[iH].rarity or"?"
er[tB]=er[tB]or{}table.insert(er[tB],iH)end end local fV={}for E4 in pairs(er)do if not table.find(eq.Rarities or{},E4)then fV[#fV+1]=E4 end end
for E5=#(eq.Rarities or{}),1,-1 do if er[eq.Rarities[E5]]then fV[#fV+1]=eq.Rarities[E5]end end for Yy,mz in ipairs(fV)do
local E6=c.plain(c.petList,32)ag(c.box(E6,0,13,10,10,h5[mz]or z.none),3)c.tx(E6,c.rarName(mz),"bodyb",z.t1,UDim2 .new(0,19,0,8),UDim2 .new(1,-19,0,20))
local SE=c.plain(c.petList,#er[mz]*56,z.surf)for E7,iI in ipairs(er[mz])do local iJ=c.box(SE,c.L.spad,(E7-1)*56,{1,-2*c.L.spad},56)
c.hair(iJ,E7)local SF,SG=pcall(function()return eq.describe(iI)end)local es,mA=0,{}for Yz,iK in ipairs({{"f","Keep",52},{"w","Wish",52},{"b","Adopt",78}})do
es=es-iK[3]local tC=V("TextButton",{Text=iK[2],Font=as.m,TextSize=c.KIND.tinym[2],TextColor3=z.t2,BackgroundColor3=z.ctl2,BackgroundTransparency=1,
BorderSizePixel=0,AutoButtonColor=true,Position=UDim2 .new(1,es,0,13),Size=UDim2 .new(0,iK[3],0,30)},iJ)ag(tC,8)
c.on(tC.MouseButton1Click,function()D.flag(iI,iK[1])end)mA[iK[1]]=tC es=es-4 end local tD=SF and tostring(SG)or""
D.rows[iI]={b=mA.b,w=mA.w,f=mA.f,nice=D.nice(iI),boostText=tD,row=iJ,desc={Text=tD},name=c.rich(c.tx(iJ,D.nice(iI),"body",z.t1,UDim2 .new(0,0,0,10),UDim2 .new(1,es-4,0,19)))}
c.tx(iJ,c.tidy(tD),"tiny",z.t2,UDim2 .new(0,0,0,30),UDim2 .new(1,es-4,0,16))end end if#fV==0 then c.empty(c.petList,cA.view==3 and"No pet has Adopt, Wish or Keep on."or(cA.view==2 and"No team is worked out yet."or"No pet by that name."))end
D.built=true c.scope=E0 D.paintAll()end function J.names()local tE={"(none)"}for YA,SI in ipairs((J.teams()))do tE[#tE+1]=SI.name end
return tE end function J.cycle(tF,SJ)local tG=J.names()local SK=table.find(tG,y[tF]~=""and y[tF]or"(none)")or 1
J.choose(tF,tG[((SK-1+SJ)%#tG)+1])end function J.choose(SL,E8)y[SL]=E8=="(none)"and""or E8 J.paint()c.saveSoon()
end c.pages.team=function(SM)c.teamList=SM J.build()end c.gone.team=function()J.built,J.pick,c.lit.team=false,{},nil end
function J.build()local fW=rawget(c,"teamList")if not fW then return end local mB,fX=c.surf(fW),{wax={}}c.lit.team=fX
J.pick={}c.tmT=c.switch(mB,"AUTO TEAMS: OFF","Switch teams by itself","The right saved team for each moment.")
c.tmBuild=c.switch(mB,"AUTO BUILD TEAMS: OFF","Rebuild teams","Again after new pets or fuses.",{pre=function(E9)
local SN,SO,SP=c.btn(E9 .b,"Rebuild now",{small=true})c.tmBuildNow=c.add(E9,SN,SO,SP)end})ae(c.tmBuildNow,function()
if J.editing then c.toast("Already working on the teams","warn")return end F.buildMsg="building..."J.paint()task.spawn(function()local SQ,SR=pcall(F.rebuild,"you asked")if not SQ then K("BUILD ERR "..tostring(SR))end end)
end)c.sect(fW,"Which team when")mB=c.surf(fW)local function mC(iL,SS,ST)local tH=c.srow(mB,SS,ST)local et=V("TextButton",{Text="",Font=as.m,TextSize=c.KIND.body[2],TextColor3=z.t1,BackgroundColor3=z.well,BorderSizePixel=0,AutoButtonColor=true,
TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,Size=UDim2 .new(0,148,0,36)},tH.b)
ag(et,9)c.pad(et,12,0,34,0)local E_=V("TextButton",{Text=c.iconR and""or"v",Font=as.b,TextSize=15,TextColor3=z.t3,BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,
Position=UDim2 .new(1,0,0,0),Size=UDim2 .new(0,34,1,0)},et)c.icon(E_,"chevron-small-down",16,z.t3,UDim2 .new(0,8,0.5,-8))
c.add(tH,et,148,36)c.geo(tH)ae(et,function()J.cycle(iL,1)end)ae(E_,function()local tI=J.names()local Fa={}for SU,Fb in ipairs(tI)do Fa[SU]=Fb=="(none)"and"None"or Fb end
c.menu(et,Fa,table.find(tI,y[iL]~=""and y[iL]or"(none)"),function(SV)J.choose(iL,tI[SV])end)end)J.pick[iL]=et
end mC("TeamNormal","Everyday","Money and luck, most of the time.")mC("TeamFull","All stations busy","Money and wax speed.")
mC("TeamGlaze","Glazing",("Goes on %d s before a wax finishes."):format(J.lead()))mC("TeamWax","Placing wax","Gives new waxes a head start.")
fX.count=c.sect(fW,"Your waxes"," ")fX.surf=c.surf(fW,0)fX.none=c.kvRow(fX.surf,"",0)c.put(fX.none,"Waxes appear here with the time they have left.")
J.built=true J.paint()end function J.paint()if not J.built then return end for YB,SW in ipairs({"tmT","tmBuild"})do c.sync(SW)end
local eu,tJ=c.lit.team,{}for YC,SX in ipairs((J.teams()))do tJ[SX.name]=true end for SY,Fc in pairs(J.pick)do
local ev=y[SY]c.put(Fc,ev==""and"None"or(tJ[ev]and ev or(ev..", missing")))c.prop(Fc,"TextColor3",(ev~=""and not tJ[ev])and z.bad or(ev==""and z.t2 or z.t1))
end c.tmLead.Text=tostring(y.GlazeLead)c.tmInfo.Text=(J.msg or"")..("\nswitches %d | finished %d | glazed %d | fused %d"):format(J.switches,J.finished,J.glazed,F.fused)
..(F.buildMsg~=""and("\n"..F.buildMsg)or"")local tK,mD,fY=D.srv(),{},J.list or{}for YD,mE in ipairs(fY)do mD[#mD+1]=("st %-2s %-22s %9s  helps %d"):format(mE.st.Name,ax(ab(mE.name)):sub(1,22),J.clock(mE.ends-tK),mE.helps)
end c.tmList.Text=#mD>0 and table.concat(mD,"\n")or"no waxes running"if not eu then return end local Fd=tostring(J.msg or""):match("^on: (.-) | ")or tostring(J.msg or""):match("^on: ([^>|]+)")
local SZ=fY[1]and("Next wax done in %s."):format(c.dur(fY[1].ends-tK))or"No wax is running."c.sub(c.sw[c.tmT],(y.Teams and Fd)and("Wearing %s. %s"):format((Fd:gsub(" %->.*","")),SZ)or(y.Teams and c.stop(c.say(J.msg))or"Off: you keep the pets you wear."))
c.sub(c.sw[c.tmBuild],F.buildMsg~=""and c.stop(c.say(F.buildMsg))or"Again after new pets or fuses.")c.put(eu.count,("%d team switches, %d finished, %d glazed, %d fused"):format(J.switches,J.finished,J.glazed,F.fused))
c.prop(eu.none.Parent,"Visible",#fY==0)for iM=1,math.max(#fY,#eu.wax)do local di,cB=fY[iM],eu.wax[iM]if di and not cB then
local fZ=V("Frame",{Size=UDim2 .new(1,0,0,34),BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=10+iM},eu.surf)
c.hair(fZ,iM)cB={f=fZ,a=c.tx(fZ,"","smallm",z.t1,UDim2 .new(0,0,0,0),UDim2 .new(0,90,1,0)),b=c.tx(fZ,"","small",z.t1,UDim2 .new(0,96,0,0),UDim2 .new(1,-96-184,1,0)),
h=c.tx(fZ,"","small",z.t2,UDim2 .new(1,-180,0,0),UDim2 .new(0,80,1,0),true),t=c.tx(fZ,"","small",z.t2,UDim2 .new(1,-96,0,0),UDim2 .new(0,96,1,0),true)}
eu.wax[iM]=cB end if cB then c.prop(cB.f,"Visible",di~=nil)end if di then c.put(cB.a,"Station "..di.st.Name)c.put(cB.b,c.nice(ab(di.name)))
c.put(cB.h,di.helps..(di.helps==1 and" help"or" helps"))c.put(cB.t,c.dur(di.ends-tK))end end end c.pages.srv=function(dj)
local tL=c.surf(dj)c.helpT=c.switch(tL,"HELP WAXES: OFF","Help with waxes","Finishes other players' waxes: this earns Derby points.")
c.helpGT=c.switch(tL,"GUILD CALLS: OFF","Answer guild calls","When a guildmate asks for help.")c.gxpT=c.switch(tL,"GUILD XP BUYS: OFF","Buy Guild XP gifts","Spends your Guild Points in the guild shop.")
c.srvHelp=c.note(dj,"")c.sect(dj,"Campfire")c.campT=c.switch(c.surf(dj),"CAMPFIRE: OFF","Sit at the campfire","50% more cash for each player sitting there.")
c.srvCamp=c.note(dj,"")c.sect(dj,"Ghost")c.ghostT=c.segs(c.surf(dj),"GHOST: OFF","Hide your character","Fully means under the ground all the time.",
{{"Off","OFF"},{"While helping","HELPS ONLY"},{"Fully","FULL"}},function(S0)o.setGhost(S0-1)end,{wide=true})c.srvGhost=c.note(dj,"")
end c.pages.adm=function(dk)local ew=c.L local b1={}c.lit.adm=b1 local mF=c.plain(dk,94,z.surf)b1 .dot=c.dotAt(mF,ew.spad,17,8,z.good)
b1 .dot.Visible=false b1 .head=c.tx(mF,"Next admin show","small",z.t2,UDim2 .new(0,ew.spad,0,12),UDim2 .new(1,-2*ew.spad,0,18))
c.admBig=c.tx(mF,"-","num",z.t1,UDim2 .new(0,ew.spad,0,32),UDim2 .new(1,-2*ew.spad,0,28))c.admSub=c.tx(mF,"","small",z.t2,UDim2 .new(0,ew.spad,0,63),UDim2 .new(1,-2*ew.spad,0,18))
c.sect(dk,"During a show")local Fe=c.surf(dk)c.shT=c.switch(Fe,"GRAB SHOWER: ON","Catch the butter shower","Wanted butters first, then the rarest.")
c.snapT=c.switch(Fe,"SNAP GLAZE: ON","Glaze team for the snap","For the moment every wax finishes at once.")c.admStat=c.note(dk,"")
c.sect(dk,"Boosts right now")b1 .boost=c.surf(dk,0)b1 .none=c.kvRow(b1 .boost,"",0)c.put(b1 .none,"No admin boost is running.")
b1 .rows={}c.sect(dk,"Show feed")b1 .feed=c.logRows(dk,8)end function E.admPaint()local bf,bI=c.lit.adm,D.srv()
if not(bf and c.built.adm)then return end local cC pcall(function()E.aac=E.aac or require(aq:FindFirstChild("AdminAbuseClient"))
cC=E.aac:GetState()end)local ex,cD,iN="Nothing planned","The game has not announced one.",false if type(cC)=="table"then
local iO,bt,dl=tostring(cC.Phase or""),tonumber(cC.StartsAt),tonumber(cC.EndsAt)if bt and bt<1e9 then bt=nil end
if dl and dl<1e9 then dl=nil end if iO=="Countdown"and bt then ex,cD="Starts in "..J.clock(bt-bI),os.date("%A %H:%M",math.floor(bt))..", your time"
elseif iO=="Live"and dl then ex,cD,iN=J.clock(dl-bI).." left","The farm is grabbing, waxing and glazing through it",true
elseif iO~=""and iO~="Idle"and dl and dl>bI then ex,cD=c.tidy(iO)..", "..J.clock(dl-bI).." left","After the show"
elseif bt and bt>bI then ex,cD=os.date("%A %H:%M",math.floor(bt)),"In "..c.dur(bt-bI)..", your time"elseif bt then
cD="The last one was "..os.date("%a %d %b, %H:%M",math.floor(bt))..", your time"end local mG=tonumber(cC.NextStartsAt)
if mG and mG>bI and ex=="Nothing planned"then ex,cD=os.date("%A %H:%M",math.floor(mG)),"In "..c.dur(mG-bI)..", your time."end
if type(cC.Kind)=="string"and cC.Kind~=""then cD=c.stop(cD).." "..c.tidy(cC.Kind)end end c.put(c.admBig,ex)c.put(c.admSub,cD)
c.put(bf.head,iN and"The show is on"or"Next admin show")c.prop(bf.dot,"Visible",iN)c.prop(bf.head,"Position",UDim2 .new(0,c.L.spad+(iN and 17 or 0),0,12),iN)
local bJ,tM={},aq:FindFirstChild("AdminShow")if tM then local S1,S2=pcall(function()return tM:GetAttributes()end)
for Ff,f0 in pairs(S1 and S2 or{})do local mH=type(Ff)=="string"and Ff:match("^(.-)Mult$")local tN=mH and tonumber(tM:GetAttribute(mH.."Until"))
if mH and type(f0)=="number"and f0~=1 and f0~=0 and tN and tN>bI then bJ[#bJ+1]={(mH:gsub("(%l)(%u)","%1 %2")),("%s times, %s left"):format((f0%1==0)and tostring(f0)or("%.2f"):format(f0),J.clock(tN-bI))}
end end end table.sort(bJ,function(S3,S4)return S3[1]<S4[1]end)local mI={}for YE,Fg in ipairs(bJ)do mI[#mI+1]=Fg[1].."  "..Fg[2]end
c.admBoost.Text=#mI>0 and table.concat(mI,"\n")or"no admin boost running right now"c.prop(bf.none.Parent,"Visible",#bJ==0)
for dn=1,math.max(#bJ,#bf.rows)do if bJ[dn]and not bf.rows[dn]then local S5=c.scope c.scope="adm"bf.rows[dn]={c.kvRow(bf.boost,"",160)}
c.scope=S5 end local tO=bf.rows[dn]c.prop(tO[1].Parent,"Visible",bJ[dn]~=nil)if bJ[dn]then c.put(tO[2],bJ[dn][1])c.put(tO[1],bJ[dn][2])end
end local mJ=0 for YF in pairs(ad.drops)do mJ=mJ+1 end local tP=E.snapAt and(E.snapAt-bI)c.put(c.admStat,("%d caught, %d missed%s. %s"):format(ad.got,ad.miss,mJ>0 and(", "..mJ.." falling")or"",
tP and tP>0 and("The snap comes in "..c.dur(tP)..".")or"No snap coming."))c.admFeed.Text=#E.feed>0 and table.concat(E.feed,"\n",math.max(1,#E.feed-6))or"nothing yet"
if c.lit.feedN~=#E.feed or not bf.fed then bf.fed,c.lit.feedN=true,#E.feed local tQ={}for Fh=#E.feed,math.max(1,#E.feed-7),-1 do
local S6,S7=tostring(E.feed[Fh]):match("^(%d%d:%d%d) (.*)$")tQ[#tQ+1]={S6 or"",(tostring(S7 or E.feed[Fh]):gsub("(%l)(%u)","%1 %2"))}
end bf.feed(tQ,"What the show does appears here as it happens.")end end c.pages.set=function(b2)local tR,ey=c.L,{}
c.lit.set=ey local aR=c.surf(b2)if not tR.phone then ey.size=c.segs(aR,"WINDOW: "..(j.winSize or"Normal"),"Window size",nil,{{"Compact","Compact"},{"Normal","Normal"},{"Large","Large"}},function(YG,Fi)
if Fi==j.winSize then return end j.winSize=Fi task.defer(function()c.restyle()bq(c.root,true)j.winPos=ik(c.root)
end)end)end c.startT=c.switch(aR,"START FARMING ON LOAD: ON","Start farming when it loads","Start and Stop change this too.")
c.rejT=c.switch(aR,"AUTO REJOIN: ON","Rejoin after a disconnect","Comes back by itself, also after a server restart.",{pre=function(Fj)
local S8,S9,S_=c.btn(Fj.b,"Rejoin now",{small=true})c.rejB=c.add(Fj,S8,S9,S_)end})ae(c.rejB,function()if j.rejoining then
c.toast(c.tm()and"Rejoin from Roblox yourself: from here it would be a public server"or"Already rejoining","warn")
return end c.toast("Rejoining")gx("you asked")end)local av=c.srow(aR,"Load by itself","Runs Churn every time you join the game.",{grow=false})
local ez,eA,eB=c.btn(av.b,"Install",{small=true,w=c.wide("Installed","smallb")+24})c.autoB=c.add(av,ez,eA,eB)
c.geo(av)ey.auto=av ae(c.autoB,function()if c.booted()then c.toast("Already installed: your accounts start by themselves")return end
local tS,tT=H9()c.autoMsg.Text=tS and("installed. "..tT)or("failed: "..tT)K(c.autoMsg.Text)c.toast(tS and"Installed: it starts every time you join"or c.tidy(tT),tS and"good"or"warn")
c.paint.set()end)c.pfInfo=c.sect(b2,"Performance"," ")aR=c.surf(b2)c.pfCalm=c.switch(aR,"NO ANIMATIONS: OFF","No animations","Stack wobble, rainbows and walking pets.")
c.pfLite=c.switch(aR,"LITE MODE: OFF","Lite mode","Skips the roll show, fireworks, toppings and labels.")c.pfBases=c.segs(aR,"BASES: ALL DRAWN","Hide bases","Hidden bases also leave memory.",{{"Off","ALL DRAWN"},{"Others'","OTHERS HIDDEN"},{"All","ALL HIDDEN"}},
function(Ta)o.setBases(Ta-1)end)c.pfHud=c.switch(aR,"HIDE GAME HUD: OFF","Hide the game's menus")c.pfRender=c.switch(aR,"STOP 3D: OFF","Turn off 3D","Blanks the world behind this window: saves the most.")
c.pfFps=c.segs(aR,"FPS CAP: GAME","Frame rate limit","Lower keeps the computer cooler.",{{"Off","GAME"},{"30","30"},{"15","15"},{"10","10"}},function(Tb)c.setFps(o.CAPS[Tb])end)
av=c.srow(aR,"Rejoin when memory passes","Helping pauses before that. 0 means never.")ey.mem=av c.pfMem=c.add(av,c.field(av.b,tostring(y.MemLimit),"1250",104,"MB"),104,36)
av.box=c.pfMem c.sw[c.pfMem]=av c.geo(av)c.commit(c.pfMem,function(Tc)local tU=tonumber(Tc)if not(tU and tU>=0)then return false,"Use a number of MB, or 0 for never"end
y.MemLimit=math.floor(tU)return true end,function()return tostring(y.MemLimit)end)c.sect(b2,"Saved setups")aR=c.surf(b2)
av=c.srow(aR,"Setup","All settings of this window.",{wide=true,grow=false})ey.setup=av c.cfgName=c.add(av,c.field(av.b,j.config or"default","Name",190),190,36)
c.cfgName:FindFirstChildOfClass("UIPadding").PaddingRight=UDim.new(0,34)c.cfgPick=V("TextButton",{Text=c.iconR and""or"v",Font=as.b,TextSize=15,TextColor3=z.t3,BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,
Position=UDim2 .new(1,0,0,0),Size=UDim2 .new(0,34,1,0)},c.cfgName)c.icon(c.cfgPick,"chevron-small-down",16,z.t3,UDim2 .new(0,8,0.5,-8))
ez,eA,eB=c.btn(av.b,"Load",{small=true})c.cfgLoad=c.add(av,ez,eA,eB)ez,eA,eB=c.btn(av.b,"Save",{small=true})c.cfgSave=c.add(av,ez,eA,eB)
c.geo(av)c.cfgAuto=c.switch(aR,"LOAD IT ON LAUNCH: OFF","Load this setup at launch","Off",{grow=false})c.cfgWire()
c.sect(b2,"Your game passes")aR=c.surf(b2,0)ey.pass={}for Td,Te in ipairs({"VIP","Auto Roll","Fast Wax","Fuse Pass","Pet bag","Pet slots","Free wishes"})do
local tV=c.kvRow(aR,Te)tV.Size=UDim2 .new(1,-(116+112),0,34)ey.pass[Td]={tV,c.tx(tV.Parent,"","small",z.t2,UDim2 .new(1,-108,0,0),UDim2 .new(0,108,0,34),true)}
end c.sect(b2,"Shut down")av=c.srow(c.surf(b2),"Shut down Churn","Stops the farm and removes this window.")local Fk=c.wide("Tap again to shut down","smallb")+24
c.killB=c.btn(av.b,"Tap again to shut down",{small=true,kind="danger",w=Fk})c.killB.Position,c.killB.Visible=UDim2 .new(1,-Fk,0.5,-16),false
ez,eA,eB=c.btn(av.b,"Shut down",{small=true,kind="danger"})c.killAsk=c.add(av,ez,eA,eB)c.geo(av)ae(c.killAsk,function()
c.killAsk.Visible,c.killB.Visible=false,true local Fl,Tf=c.killAsk,c.killB task.delay(4,function()if j.alive and Fl.Parent then Fl.Visible,Tf.Visible=true,false end end)
end)ae(c.killB,function()c.kill()end)c.tx(c.plain(b2,18),("Churn %s for Stack A Butter Squishy. Drag the window by its top edge."):format(eK),"tiny",z.t2,UDim2 .new(0,tR.spad,0,0),UDim2 .new(1,-tR.spad,1,0))
end function c.booted()return aB.SAB_ALT_BOOT~=nil or aB.SAB_BOOTING~=nil or c.tm()~=nil end c.def.cfgAuto={get=function()return"LOAD IT ON LAUNCH: "..((j.autoload and j.autoload~="")and j.autoload or"OFF")end}
function c.passes()local aV=function(Tg)return O:GetAttribute(Tg)end local tW=function(Th)return Th and"Yes"or"No"end
local mK=D.data()local Ti=(aV("FusePass")==true and"Yes")or(aV("FusePass4")==true and"Fuse Pass 4")or(aV("FusePass5")==true and"Fuse Pass 5")or"No"
local Tj,Fm=tonumber(aV("PetEquipBought"))or 0,tonumber(aV("PetWishCredits"))or 0 return{{"1.5 times the money, 50% more while away",tW(aV("VIP")==true)},
{aV("AutoRoll")==true and"The farm sets what it stops on"or"Not needed: the lever is pulled for it",tW(aV("AutoRoll")==true)},
{aV("SuperFastWax")==true and"Waxes take half the time"or(aV("FastWax")==true and"Waxes take two thirds of the time"or"Shorter waxes"),
aV("SuperFastWax")==true and"Super Fast"or tW(aV("FastWax")==true)},{("%d copies per fuse"):format(F.needFor("")),Ti},
{("%d of %d pets"):format(mK and#(mK.pets or{})or 0,tonumber(mK and mK.maxOwned)or 60),(aV("PetInventory50")==true and aV("PetInventory100")==true)and"Both passes"or((aV("PetInventory50")==true or aV("PetInventory100")==true)and"Bigger"or"Standard")},
{("%d worn"):format(F.slots()),("%d of 3 extra"):format(Tj)},Fm>0 and{"Used before cash",tostring(Fm)}or false}
end c.pages.alt=function(Tk)local Tl=c.surf(Tk,0)local Tm=c.plain(Tl,62)c.altNote=c.tx(Tm,"The team module is not running on this account. Load the farm with altboot.lua to see all accounts here.","small",z.t2,UDim2 .new(0,0,0,13),UDim2 .new(1,0,0,36))
c.altNote.TextWrapped,c.altNote.TextTruncate=true,Enum.TextTruncate.None end c.gone.alt=function()c.lit.alt=nil end
function c.altBuild(Fn)local bK,Tn,ap=c.alt,c.L,{rows={}}c.build("alt")c.altNote.Parent.Parent.Visible=false local To=c.scope
c.scope="alt"c.lit.alt=ap ap.stats=c.stats(bK,{"Connected","Together","Derby this week"})ap.table=c.surf(bK,0)
local Fo=Tn.phone and{{"Best of 150",104,248},{"Income /s",62,134},{"",0,0},{"Derby /h",62,62}}or{{"Best butters of 150",122,346},{"Income /s",66,212},{"Stations",60,134},{"Derby /h",64,64}}
ap.cols=Fo local Fp=c.plain(ap.table,32)c.tx(Fp,"Account","tiny",z.t3,UDim2 .new(0,19,0,0),UDim2 .new(0.4,0,1,0))
ap.heads={}for Fq,tX in ipairs(Fo)do ap.heads[Fq]=c.tx(Fp,tX[1],"tiny",z.t3,UDim2 .new(1,-tX[3],0,0),UDim2 .new(0,tX[2],1,0),Fq>1)end
ap.off=c.srow(c.surf(bK),"Closing the laptop?","Every account finishes what it is doing and saves first.",{grow=false})
local Tp,Tq,Tr=c.btn(ap.off.b,"Get ready",{icon="moon"})ap.offB=c.add(ap.off,Tp,Tq,Tr)c.geo(ap.off)ap.sNext=c.sect(bK,"Coming up"," ")
ap.next=c.surf(bK,0)ap.nextRows={}ap.sMe=c.sect(bK,"This account"," ")ap.me=c.surf(bK,0)ap.meRows={}if Fn.feed then
c.sect(bK,"Main account only")ap.feedB=c.switch(c.surf(bK),"SHARE: ON","Share best butters",Fn.feed.sub)ae(ap.feedB,function()if ap.v.feed.act then c.anim=2 pcall(ap.v.feed.act)c.anim=nil end end)
end c.sect(bK,"Team activity")ap.log=c.logRows(bK,8)ae(ap.offB,function()if ap.v.off.act then pcall(ap.v.off.act)end end)
c.scope=To return ap end function c.altRow(tY,Fr)local YH,eC=c.L,tY.cols local dp=V("TextButton",{Text="",BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,Size=UDim2 .new(1,0,0,50),LayoutOrder=10+Fr},tY.table)
c.box(dp,0,0,{1,0},1,z.hair)local bu={b=dp,dot=c.dotAt(dp,0,21,8)}bu.name=c.tx(dp,"","body",z.t1,UDim2 .new(0,19,0,7),UDim2 .new(1,-(eC[1][3]+19),0,19))
bu.sub=c.tx(dp,"","tiny",z.t2,UDim2 .new(0,19,0,27),UDim2 .new(1,-(eC[1][3]+19),0,16))bu.track=ag(c.box(dp,0,0,eC[1][2]-38,6,z.well),3)
bu.track.Position=UDim2 .new(1,-eC[1][3],0,22)bu.bar=ag(c.box(bu.track,0,0,10,{1,0},z.butter),3)for tZ,Fs in ipairs({"best","inc","st","dph"})do
bu[Fs]=c.tx(dp,"","body",z.t1,UDim2 .new(1,-eC[tZ][3],0,0),UDim2 .new(0,eC[tZ][2],1,0),true)if eC[tZ][2]==0 then bu[Fs].Visible=false end
end c.on(dp.MouseButton1Click,function()if bu.why then c.toast(bu.why,"warn")end end)tY.rows[Fr]=bu return bu
end function c.kvRows(Ts,t0,Ft)for t4=1,math.max(#Ft,#t0)do local f1,f2=Ft[t4],t0[t4]if f1 and not f2 then f2={c.kvRow(Ts,f1[1])}t0[t4]=f2 end
c.prop(f2[1].Parent,"Visible",f1~=nil)if f1 then c.put(f2[2],f1[1])c.put(f2[1],f1[2])end end end function c.altPaint(aC)
if j.hidden or c.isMini or c.tab~="alt"then return end local an=c.lit.alt if not an or not an.table.Parent or(aC.feed~=nil)~=(an.feedB~=nil)then c.evict("alt")an=c.altBuild(aC)end
an.v=aC local Tt=c.scope c.scope="alt"c.put(an.stats[1].v,aC.connected)c.put(an.stats[2].v,"$"..aC.together.." "..c.part("a second","small",z.t2))
c.put(an.stats[3].v,aC.derby.." "..c.part("points","small",z.t2))local t5=nil for YI,Tu in ipairs(aC.rows)do t5=t5 or Tu.cap end
c.put(an.heads[1],(c.L.phone and"Best of "or"Best butters of ")..tostring(t5 or 150))for t6=1,math.max(#an.rows,#aC.rows)do
local aW,a1=aC.rows[t6],an.rows[t6]if aW and not a1 then a1=c.altRow(an,t6)end c.prop(a1 .b,"Visible",aW~=nil)
if aW then local Tv=(aW.state=="gone"and z.bad)or(aW.state~="ok"and z.warn)or z.good c.prop(a1 .dot,"BackgroundColor3",Tv)
c.put(a1 .name,aW.name)c.prop(a1 .name,"Font",aW.me and as.b or as.m)c.put(a1 .sub,aW.sub)c.prop(a1 .sub,"TextColor3",aW.state~="ok"and(aW.state=="gone"and z.bad or z.warn)or z.t2)
a1 .why=aW.why local mL=tonumber(aW.best)c.put(a1 .best,mL and tostring(mL)or"-")local t7=mL and math.clamp(mL/(aW.cap or 150),0,1)or 0
c.prop(a1 .bar,"Visible",t7>0)c.prop(a1 .bar,"Size",UDim2 .new(t7,0,1,0),t7)c.put(a1 .inc,aW.inc)c.put(a1 .st,aW.stations)c.put(a1 .dph,aW.dph)
end end c.sub(an.off,aC.off.sub)if an.offB.Text~=aC.off.title then an.offB.Text=aC.off.title local Fu=c.wide(aC.off.title,"bodyb")+28+26
an.off.ctl[1][2]=Fu an.offB.Size=UDim2 .new(0,Fu,0,36)c.geo(an.off)end c.prop(an.offB,"TextColor3",aC.off.ready and z.good or z.t1)
c.kvRows(an.next,an.nextRows,aC.next)c.put(an.sMe,aC.who)c.kvRows(an.me,an.meRows,aC.me)if an.feedB then c.put(an.feedB,aC.feed.on and"SHARE: ON"or"SHARE: OFF")c.sub(c.sw[an.feedB],aC.feed.sub)end
an.log(aC.log)c.scope=Tt end c.paint.farm=function(Fv,Tw)local az,bL=c.lit.home,c.tm()if not az then return end
local t8=c.L local cE,bv=c.isOn(),HH()c.put(az.now,j.capHit and c.say(Fv)or(cE and c.say(Fv)or"Stopped"))c.prop(az.dot,"BackgroundColor3",(j.capHit and z.bad)or(not cE and z.t3)or(Tw=="bad"and z.warn)or z.good)
c.tgt.Text=(#bv==0)and"nothing ticked - pick butters in the Butters tab"or("buying: "..((#bv<=3)and table.concat(bv,", ")or(#bv.." butters ticked")))
local f3=(cE and y.Collect)and math.max(0,math.ceil((y.Every-(H()-j.lastCollect))/5)*5)or nil local dq if#bv==0 and not E.any()then dq="Nothing is ticked. Pick butters on the Butters page."
elseif j.capHit then dq="It tries again by itself, or tap Start."elseif not cE then dq="Nothing is bought, waxed or collected until you start."
else for Fw,Tx in ipairs(bv)do if Fw<=2 then bv[Fw]=c.bare(Tx)end end dq=(#bv==0 and"Buying what the Index needs."or(#bv<=2 and"Buying "..table.concat(bv," and ").."."or"Buying "..#bv.." kinds of butter."))
..(f3 and((t8 .phone and" Next cash in "or" Next cash pickup in ")..(f3<120 and f3 .." s"or c.dur(f3))..".")or" Cash pickup is off.")
end if c.wide(dq,"small")>t8 .inner-2*t8 .spad-135 then dq=dq:gsub("^Buying .- and .-%.","Buying 2 kinds of butter.")end
c.put(az.sub,dq)c.prop(az.sub,"TextColor3",(#bv==0 and not E.any())and z.warn or z.t2)c.put(c.startB,cE and"Stop"or"Start")
c.put(c.ic[c.startB],cE and"stop-small"or"play-small")c.prop(c.startB,"BackgroundColor3",cE and z.ctl or z.butter)
c.prop(c.startB,"TextColor3",cE and z.t1 or z.ink)c.prop(c.ic[c.startB],"TextColor3",cE and z.t1 or z.ink)local f4=bL and type(bL.fill)=="table"and tonumber(bL.fill.at)and bL.fill.at>-1e8 and bL.fill or nil
c.prop(az.stick,"Visible",f4~=nil)c.prop(az.panel,"Size",UDim2 .new(1,0,0,f4 and 170 or 72),f4~=nil)if f4 then
local Fx,Fy=tonumber(f4 .best)or 0,tonumber(f4 .cap)or 150 c.stickSet(az,Fx,Fy)c.put(az.stickL,(bL.BESTNAME and c.nice(ab(bL.BESTNAME))or"Best butters").." in the stack")
c.put(az.stickN,c.part(tostring(Fx),"smallb",z.t1).." of "..Fy)end c.put(c.sBought,tostring(j.bought))c.put(c.sPlaced,tostring(j.placed))c.put(c.sSold,tostring(j.sold))c.put(c.sColl,tostring(j.collected))
c.put(az.rolls,tostring(j.rolls))c.put(az.gifts,tostring(j.gifts))c.put(az.crates,tostring(j.crates))local mM=al()
c.put(az.hands,mM and c.nice(ab(mM))or"Nothing")c.info.Text=("cash $%s | rolls %d | gifts %d | crates %d\nin hands: %s%s\nnext collect: %s"):format(aS(bw()),j.rolls,j.gifts,j.crates,
mM and ax(ab(mM))or"nothing",A.on and("   ["..A.title.." window open]")or"",f3 and("in "..f3 .."s")or"off")local Fz=(y.Help or y.HelpGuild)and N.msg or"off"
local FA=y.Campfire and P.msg or(c.campOff(bL)and"the Derby comes first"or"off")local FB=y.Quests and(Q.msg~=""and Q.msg or"checking...")or"off"
local FC=(M.rec.on and"on"or"")..(M.rec.off and((M.rec.on and"/"or"").."off")or"")c.helpL.Text="help  "..Fz c.campL.Text="camp  "..FA..(o.ghostMode()>0 and(o.hold and" | ghost: hidden"or" | ghost: up")or"")
c.questL.Text="quests  "..FB c.ixL.Text=E.msg or""c.arL.Text=M.msg~=""and M.msg or("auto roll  %s | knows %s%s"):format(M.isOn()and"running"or"stopped",
FC~=""and FC or"nothing yet",#M.rec.rules>0 and" + choices"or"")for Ty,Tz in ipairs({c.say(Fz),c.say(FA),c.say(FB),c.say(c.arL.Text),c.sayIndex(c.ixL.Text)})do c.put(az.parts[Ty],c.stop(Tz))end
c.prop(az.parts[4],"TextColor3",M.msg~=""and z.warn or z.t2)if az.logN~=j.logN then az.logN=j.logN local FD={}
for TA,TB in ipairs(gd)do FD[TA]={c.sayLog(TB)}end az.log(FD)end c.homeStats(az,bL)c.homeStations(az,bL)c.homeDay(az,bL)
end function c.campOff(f5)if f5==nil or H()-(c.campAt or 0)<3 then return f5~=nil and c.campNo==true end c.campAt=H()
local TC,TD=pcall(function()return(type(f5 .dm)=="table"and f5 .dm.on==true)or(type(f5 .campSkip)=="function"and f5 .campSkip())end)
c.campNo=TC and TD and true or false return c.campNo end function c.homeStats(b3,f6)local FE=tonumber(O:GetAttribute("IncomePerSecond"))
c.put(b3 .stats[1].v,FE and("$"..c.money(FE,true).." "..c.part("a second","small",z.t2))or"-")local FF=f6 and type(f6 .rates)=="table"and f6 .rates or{}
local TE,FG=tostring(FF.text or""):match("^(%d+)h: income x([%d%.]+)")c.put(b3 .stats[1].f,FG and("%sx in the last %s h"):format((FG:gsub("(%.%d)%d+$","%1")),TE)or"")
local iP=f6 and type(f6 .clan)=="table"and f6 .clan or nil if iP then local FH,t9=tonumber(FF.dph),tonumber(iP.derbyMine)
c.put(b3 .stats[2].k,"Guild Derby")c.put(b3 .stats[2].v,FH and(("%d "):format(math.floor(FH/60+0.5))..c.part("points a minute","small",z.t2))or"-")
local f7,FI=1,type(iP.derby)=="table"and type(iP.derby.standings)=="table"and iP.derby.standings or{}local mN
for YJ,t_ in ipairs(FI)do if type(t_)=="table"and t_.me then mN=tonumber(t_.s)end end for YK,ua in ipairs(FI)do if mN and type(ua)=="table"and not ua.me and(tonumber(ua.s)or 0)>mN then f7=f7+1 end end
c.put(b3 .stats[2].f,(t9 and(c.money(t9,true).." this week")or"")..(mN and((t9 and", "or"").."guild "..f7 ..((f7==1 and"st")or(f7==2 and"nd")or(f7==3 and"rd")or"th"))or""))
else c.put(b3 .stats[2].k,"Rolls")c.put(b3 .stats[2].v,tostring(j.rolls))c.put(b3 .stats[2].f,"since it started")
end local ub=D.data()c.put(b3 .stats[3].v,"$"..c.money(bw()))c.put(b3 .stats[3].f,ub and("%d of %d pets"):format(#(ub.pets or{}),tonumber(ub.maxOwned)or 60)or"")
end function c.homeStations(dr,b4)local mO,uc=gk()c.sFree.Text=mO.."/"..uc local mP=J.list if not mP then if H()-(dr.waxAt or 0)>3 then dr.waxAt,dr.waxes=H(),J.waxes()end
mP=dr.waxes or{}end local f8,eD,ds=math.max(0,uc-mO),0,0 for YL,FJ in ipairs(mP)do if b4 and b4 .BEST and ab(FJ.name)==b4 .BEST then eD=eD+1
elseif b4 and type(b4 .isDerbyWax)=="function"then local TF,TG=pcall(b4 .isDerbyWax,FJ.name)if TF and TG then ds=ds+1 end
end end if b4 and type(b4 .dw)=="table"then ds=math.max(ds,tonumber(b4 .dw.live)or 0)end eD=math.min(eD,f8)ds=math.min(ds,f8-eD)
if b4 then c.meter(dr,c.L,eD,ds,f8-eD-ds,mO)else c.meter(dr,c.L,0,f8,0,mO,true)end c.put(dr.busy,("%d of %d busy"):format(f8,uc))
local FK=mP[1]c.put(dr.next,FK and("Next one done in "..c.dur(FK.ends-D.srv()))or(f8>0 and"Reading the times"or"Nothing is waxing"))
end function c.homeDay(FL,dt)local mQ,a2=D.srv(),{}c.put(FL.reset,"resets in "..c.dur((math.floor(mQ/86400)+1)*86400-mQ))
local eE=dt and type(dt.clan)=="table"and dt.clan or nil if eE and eE.inClan and(tonumber(eE.n)or 0)>0 then a2[#a2+1]={"Guild quests",("%d of %d"):format(eE.done,eE.n),eE.done>=eE.n and"circle-check"or"circle"}end
local f9,iQ=0,0 for YM,FM in ipairs(Q.events or{})do for YN,TH in ipairs(type(FM.st)=="table"and FM.st.quests or{})do f9,iQ=f9+1,iQ+(TH.done and 1 or 0)end
end if not y.Quests then a2[#a2+1]={"Event quests","off","circle"}elseif f9>0 then a2[#a2+1]={"Event quests",iQ>=f9 and"done"or("%d of %d"):format(iQ,f9),iQ>=f9 and"circle-check"or"circle"}end
local iR=dt and type(dt.pass)=="table"and dt.pass or nil if iR and iR.live and iR.rank then a2[#a2+1]={"Event pass","rank "..tostring(iR.rank),(tonumber(iR.rank)or 0)>=20 and"circle-check"or"circle"}end
if aw:FindFirstChild("NightSeats")then a2[#a2+1]={"Campfire",c.campOff(dt)and"on, skipped"or"on now","clock"}
elseif dt then a2[#a2+1]={"Campfire","in "..c.dur((math.floor(mQ/3600)+1)*3600-mQ),"clock"}end if#a2==0 then a2[1]={"No quests found yet","","circle"}end
for TI,eF in ipairs(FL.day)do local du=a2[TI]c.prop(eF.l,"Visible",du~=nil)c.prop(eF.v,"Visible",du~=nil)c.prop(eF.i,"Visible",du~=nil and c.iconR~=nil)
if du then c.put(eF.i,du[3])c.put(eF.l,du[1])c.put(eF.v,du[2])c.prop(eF.i,"TextColor3",du[3]=="circle-check"and z.t2 or z.t3)
end end end c.paint.run=function()local mR=c.lit.run c.put2(c.secB,tostring(y.Every))local FN,ud,FO=i0(),ca(),al()
c.sub(c.sw[mR.pad.b],(ud and ud.name)and(c.nice(ab(ud.name))..((FN and FN.Enabled)and""or", sold out"))or"Nothing right now")
c.sub(c.sw[mR.held.b],FO and c.nice(ab(FO))or"Nothing right now")c.sub(c.sw[mR.crate.b],(A.on or A.waiting)and tostring(A.title)or"None right now")
c.padL.Text=j.manualPad and"pad: saved"or(j.padPart and("auto: "..j.padPart.Name)or"pad: not found")c.sub(c.sw[mR.spot.b],j.manualPad and"Saved by you. To change it, stand on the pad first."
or(j.padPart and"Found by itself. To change it, stand on the pad first."or"Not found yet: stand on the pad and save the spot."))
end c.paint.but=function()if not T.bar then return end local eG=0 for YO,TJ in pairs(y.Targets)do if TJ then eG=eG+1 end end
local ue=ac.n..":"..#ac.rarOrder if(T.at==0 and ac.n>0)or(T.at~=0 and T.sig~=ue)or(T.view=="ticked"and T.ticked~=eG)then
T.sig,T.ticked=ue,eG c.butRender()return end T.sig,T.ticked=ue,eG c.prop(T.bar.box,"PlaceholderText",ac.n>0 and("Search %d butters"):format(ac.n)or"Search butters")
c.butInfo.Text=("%d butters, %d rarities\n%d ticked"):format(ac.n,#ac.rarOrder,eG)c.put(T.bar[2],"Ticked "..eG)
c.put(T.bar[3],T.rar and c.rarName(T.rar)or"Any rarity")c.lit2(T.bar[1],T.view=="all"and not T.rar)c.lit2(T.bar[2],T.view=="ticked")
c.lit2(T.bar[3],T.rar~=nil)for TK,TL in pairs(T.rows)do c.tickShow(TL,y.Targets[TK]==true)end for FP,uf in pairs(T.heads)do
local FQ,ug=ac.members[FP]or{},0 for YP,TN in ipairs(FQ)do if y.Targets[TN]then ug=ug+1 end end local FR=true
for YQ,TO in ipairs(uf.list)do if not y.Targets[TO]then FR=false break end end c.put(uf.n,(FP=="?"and"not in a rarity yet, "or"")..("%d of %d ticked"):format(ug,#FQ))
c.put(uf.all,FR and"Untick all"or"Tick all")end end c.paint.crt=function()if W.built~=W.at then W.build()else W.paint()end end
c.paint.pet=function()D.live()end c.paint.team=function()J.paint()end c.paint.srv=function()local TP=c.tm()c.put(c.srvHelp,(y.Help or y.HelpGuild)and c.stop(c.say(N.msg or"looking for waxes to help"))or"Helping is off.")
c.put(c.srvCamp,y.Campfire and c.stop(c.say(P.msg or"no campfire now"))or(c.campOff(TP)and"Skipped right now, the Derby comes first."or"The campfire is off."))
c.put(c.srvGhost,o.ghostMode()>0 and(o.hold and"You are hidden right now."or"You are visible right now.")or"Everybody can see you.")
end c.paint.adm=function()E.admPaint()end c.paint.set=function()local bM=c.lit.set if not bM then return end c.put(c.pfInfo,("%d fps, %s in use"):format(math.floor(o.fps+0.5),o.memReal and("%.1f GB"):format(o.memReal/1024)or"memory not read yet"))
c.put2(c.pfMem,tostring(y.MemLimit))c.put(bM.mem.title,(j.rejoining or c.tm())and"Pause helping when memory passes"or"Rejoin when memory passes")
if bM.size then c.put(bM.size,"WINDOW: "..(j.winSize or"Normal"))end local FS=c.booted()or c.execThere==true c.put(c.autoB,FS and"Installed"or"Install")
c.prop(c.autoB,"TextColor3",FS and z.t2 or z.t1)c.sub(bM.auto,(c.booted()and"Your accounts already start by themselves.")or(c.execThere and"Installed: it starts every time you join."or"Starts Churn every time you join the game."))
c.sub(bM.setup,j.config==c.cfgName.Text and(j.autoload==j.config and"In use, saved by itself."or"In use.")or"Tap Load to use it.")
c.sub(c.sw[c.cfgAuto],(j.autoload and j.autoload~="")and j.autoload or"Off: it starts with the built-in settings.")
if H()-(bM.slow or 0)<1 then return end bM.slow=H()c.passInfo.Text=o.passText()for uh,mS in ipairs(c.passes())do
c.prop(bM.pass[uh][1].Parent,"Visible",mS~=false)if mS then c.put(bM.pass[uh][1],mS[1])c.put(bM.pass[uh][2],mS[2])end
end end local function TQ()o.paintGhost()if not y.Ghost then task.spawn(function()while j.busy do ar(0.1)end if not N.home then pcall(o.unpin)end end)end
if y.AutoStart~=j.running then d9(y.AutoStart,true)end if c.sized~=j.winSize then c.sized=j.winSize c.restyle()end
if j.winPos then c.root.Position=UDim2 .new(0,j.winPos[1],0,j.winPos[2])end if j.togPos then c.tgRoot.Position=UDim2 .new(0,j.togPos[1],0,j.togPos[2])end
bq(c.root)bq(c.tgRoot)c.chipPlace()j.lastCollect=H()c.syncAll()if rawget(c,"secB")then c.put(c.secB,tostring(y.Every))end
W.paint()pcall(D.paintAll)pcall(J.paint)pcall(o.applyAll)end function c.cfgSay(FV,TR,TT)c.cfgMsg.Text=FV c.toast(TT or c.tidy(FV),TR and"good"or"warn")
end function c.cfgWire()local function mT()return(c.cfgName.Text:gsub("^%s+",""):gsub("%s+$",""))end ae(c.cfgSave,function()
j.winPos,j.togPos=ik(c.root),ik(c.tgRoot)local FW,FX=eV(mT())c.cfgSay(FW and("saved as "..FX)or("could not save: "..FX),FW)
K(c.cfgMsg.Text)end)ae(c.cfgLoad,function()local FY=mT()local ui,FZ=nK(FY)c.cfgSay(ui and("loaded "..FZ)or("could not load: "..FZ),ui)
if ui then TQ()task.spawn(M.apply,"config "..FY)end K(c.cfgMsg.Text)end)ae(c.cfgPick,function()local uj=vK()if#uj==0 then c.toast("No setup is saved yet","warn")return end
c.menu(c.cfgName,uj,table.find(uj,mT()),function(YR,TU)if rawget(c,"cfgName")then c.cfgName.Text=TU c.paint.set()end end)
end)ae(c.cfgAuto,function()if j.autoload and j.autoload~=""then nL(nil)c.cfgSay("it will not load a config on launch",true,"No setup is loaded at launch any more")
else local f_=mT()local TV=table.find(vK(),f_)~=nil local TW=TV or eV(f_)if TW and f_~=""then nL(f_)c.cfgSay(f_.." will load every time the script starts",true,f_.." is loaded at every launch")
else c.cfgSay("name the config and save it first",false,"Give the setup a name first")end end c.anim=2 c.sync("cfgAuto")
c.anim=nil c.paint.set()end)end c.mk,c.round,c.C,c.FT,c.click,c.RC=V,ag,z,as,ae,h5 function c.row(F0,uk)return V("Frame",{Size=UDim2 .new(1,0,0,uk<20 and 20 or math.max(uk,uk<32 and 32 or 0)),BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=c.nextIn(F0)},F0)
end function c.lbl(TX,TY,TZ,T0,T1,T2,T3)local F1=c.tx(TX,TY,T1 and"tinym"or"tiny",T0,T2,T3)F1 .TextSize=math.max(TZ or 15,c.KIND.tiny[2])
return F1 end function c.card(T4,F2,F3)local F4=c.surf(T4,12,6)if F2 then local F5=c.row(F4,20)c.tx(F5,F2,"sec",z.t1,nil,UDim2 .new(0.6,0,1,0))
if F3 then c.tx(F5,F3,"tiny",z.t2,UDim2 .new(0.4,0,0,0),UDim2 .new(0.6,0,1,0),true)end end return F4 end function c.line(T5,T6)
local F6=c.row(T5,20)local T7=c.dotAt(F6,0,6,8,T6 or z.t3)return c.tx(F6,"","tiny",z.t2,UDim2 .new(0,16,0,0),UDim2 .new(1,-16,1,0)),T7
end function c.grow(F7,YS,T8)local b5=c.tx(F7,"","tiny",T8 or z.t2,nil,UDim2 .new(1,0,0,0))b5 .AutomaticSize,b5 .TextWrapped,b5 .TextTruncate,b5 .TextYAlignment=Enum.AutomaticSize.Y,true,Enum.TextTruncate.None,Enum.TextYAlignment.Top
b5 .Visible,b5 .LayoutOrder=false,c.nextIn(F7)c.on(b5:GetPropertyChangedSignal("Text"),function()b5 .Visible=b5 .Text~=""end)
return b5 end function c.button(T9,T_,F8,Ua,Ub,Uc)local F9=V("TextButton",{Text=T_,Position=Ub,Size=Uc,BackgroundColor3=F8,BorderSizePixel=0,Font=as.b,
TextSize=math.max(Ua or 15,c.KIND.tiny[2]),TextColor3=F8==z.ctl and z.t1 or z.ink,AutoButtonColor=true,TextTruncate=Enum.TextTruncate.AtEnd},T9)
ag(F9,9)return F9 end function c.view()c.menuOff()c.root.Visible=not j.hidden and not c.isMini c.mini.Visible=not j.hidden and c.isMini==true
c.vis()if c.paintNow then pcall(c.paintNow)end end local function F_(ul)j.hidden=ul c.view()if ul and not j.hinted then
j.hinted=true c.hint((c.isOn()and"Still farming. "or"").."Tap the butter button to open the window.")elseif not ul and c.hintF then c.hintF:Destroy()c.hintF=nil end
end sr(c.tgBtn,c.tgRoot,function(Ud)bq(c.tgRoot)c.chipPlace()j.togPos=ik(c.tgRoot)if(Ud or 0)>=8 then c.saveSoon()end
end)ae(c.tgBtn,function()if(j.dragMoved[c.tgBtn]or 0)<8 then F_(not j.hidden)end j.dragMoved[c.tgBtn]=0 end)ae(c.xB,function()F_(true)end)
ae(c.minB,function()c.isMini=true c.mini.Position=UDim2 .new(0,(c.spot(c.root)),0,(select(2,c.spot(c.root))))
bq(c.mini,true)c.view()end)ae(c.miniO,function()c.isMini=nil c.view()end)ae(c.miniB,c.toggleRun)sr(c.mini,c.mini,function()bq(c.mini)end)
sr(c.title,c.root,function(Ue)bq(c.root)j.winPos=ik(c.root)if(Ue or 0)>=8 then c.saveSoon()end end)local function um()
if not j.alive then return end j.alive,j.running=false,false pcall(o.restoreAll)pcall(i3)for YT,Uf in ipairs(m7)do pcall(function()Uf:Disconnect()end)end
for YU,Ug in pairs(c.conns)do for YV,Uh in ipairs(Ug)do pcall(function()Uh:Disconnect()end)end end pcall(function()if type(aB.SAB_NC)=="table"and aB.SAB_NC.h==j.ncH then aB.SAB_NC.h=nil end end)
if j.hidPurchaseApp then pcall(function()j.hidPurchaseApp.Enabled=true end)end pcall(function()lN:Destroy()end)
pcall(function()De:Destroy()end)if aB.SAB_KILL==um then aB.SAB_KILL=nil end end aB.SAB_KILL=um c.kill=um local function uo()
local b6,eH=j.reason,j.level if j.busy then b6,eH=j.busyText,"ok"elseif not j.running then local YW,Ga,Ui=Bg()
if j.capHit then b6,eH=Ga,"bad"else b6,eH="[stopped] "..Ga,(Ui=="bad")and"bad"or"idle"end j.reason,j.level=b6,eH
end c.holdStop()c.reason.Text=b6 local eI,ga=c.isOn(),c.tm()if eI and not j.running and not j.busy then local Uj,up=pcall(function()return ga.modeWords(ga.mode)end)
b6,eH=(Uj and type(up)=="string"and up~="")and up:match("^[^%.]+")or"Working for the team","ok"end if c.logN~=j.logN then c.logN=j.logN c.log.Text=table.concat(gd,"\n")end
local uq=(j.capHit and z.bad)or(eI and(eH=="bad"and z.warn or z.good))or z.t3 c.prop(c.tgDot,"BackgroundColor3",uq)
c.teamSync()if j.hidden then return end if c.isMini then local Gb=tonumber(O:GetAttribute("IncomePerSecond"))
local ur=ga and type(ga.fill)=="table"and(tonumber(ga.fill.at)or-1e9)>-1e8 and ga.fill or nil c.put(c.miniL,eI and c.say(b6)or(j.capHit and c.say(b6)or"Stopped"))
c.put(c.miniS,(Gb and("$"..c.money(Gb,true).." a second")or("$"..c.money(bw())))..(ur and(", %s of %s"):format(tostring(ur.best),tostring(ur.cap or 150))or""))
c.put(c.iconR and c.ic[c.miniB]or c.miniB,c.iconR and(eI and"stop-small"or"play-small")or(eI and"II"or">"))return
end c.prop(c.sideDot,"BackgroundColor3",uq)c.prop(c.topDot,"BackgroundColor3",uq)local us=eI and c.say(b6)or(j.capHit and"Blocked"or"Stopped")
c.put(c.sideL,c.tab=="farm"and(eI and"Farming"or us)or us)c.put(c.topL,us)o.paintGhost()c.syncPage(c.tab)if c.paint[c.tab]then
c.scope=c.tab local Uk,Ul=pcall(c.paint[c.tab],b6,eH)c.scope=nil if not Uk then error(Ul,0)end end end c.paintNow=uo
aB.SAB={S=j,CFG=y,EV=am,U=c,sg=lN,CAT=ac,LEARN=ay,buildList=R_,logAll=ge,evAll=gf,AR=M,CR=W,PF=o,PX=D,TM=J,CRATE=A,FU=F,HX=N,CF=P,QX=Q,IX=E,SH=ad,
saveConfig=eV,loadConfig=nK,setAutoload=nL}K(eK.." loaded")c.sized=j.winSize c.layout()sK("farm")if j.uiErrs>0 then K("UI: "..j.uiErrs.." properties skipped")end
bq(c.root,not j.winPos)bq(c.tgRoot)c.chipPlace()if lq then pcall(function()aA(lq:GetPropertyChangedSignal("ViewportSize"):Connect(function()
task.wait(0.2)if not j.alive then return end local mU,mV=c.L,c.measure()if mU.phone~=mV.phone or mU.w~=mV.w or mU.h~=mV.h or mU.scale~=mV.scale then c.restyle()end
bq(c.root)bq(c.tgRoot)c.chipPlace()bq(c.mini)end))end)end o.paintGhost()pcall(o.applyAll)pcall(uo)task.spawn(function()
local Gc=H7()c.rejMsg.Text="after a rejoin it restarts with the newest version from GitHub"..(Gc and("\n(backup: "..Gc..")")or"")
local Gd=eU(aD.exec)if Gd and not Gd:find("SAB autoloader v2",1,true)then jm(aD.exec,aD.stub)K("autoexec updated: it now loads the newest version from GitHub")
end c.execThere=eU(aD.exec)~=nil c.autoMsg.Text=c.execThere and"autoexec loader is installed (loads from GitHub)"or"not installed yet"
pcall(If)end)task.spawn(function()while j.alive do local Um,ut=pcall(uo)if not Um and c.lastErr~=tostring(ut)then c.lastErr=tostring(ut)K("UI ERR "..tostring(ut))end
task.wait((j.hidden or c.isMini)and 1.5 or 1)end end)task.spawn(function()local Un,Uo=pcall(In)if not Un then K("HOOK ERR "..tostring(Uo))end
end)task.spawn(function()pcall(G4)if A.loadSeq and not A.learned then local mW={}for Ge=1,20 do if A.loadSeq[Ge]then mW[#mW+1]=A.loadSeq[Ge]end end
if#mW>0 then A.learned={seq=mW,mode=A.loadMode}K("remembered how to open crates directly")end end if gu()then K(("catalog: %d butters in %d rarities"):format(ac.n,#ac.rarOrder))end
local Up,Gf=pcall(Nn)if Up and Gf and j.alive and not j.manualPad then j.manualPad=Gf end end)task.spawn(function()
while j.alive do local uu,uv=pcall(D.buyTick)if not uu then K("PET ERR "..tostring(uv))task.wait(5)end uu,uv=pcall(D.wishTick)
if not uu then K("WISH ERR "..tostring(uv))task.wait(5)end task.wait(0.75)end end)task.spawn(function()local mX,Gg=0,H()
aA(game:GetService("RunService").Heartbeat:Connect(function()mX=mX+1 if o.hideI<=#o.hideQ or o.dropI<=#o.dropQ or(o.queue and#o.queue>0)then pcall(o.hideStep)end end))
aA(game:GetService("RunService").Heartbeat:Connect(function()if o.hold then pcall(o.pinTick)end end))o.noteAt=H()
while j.alive do task.wait(1)local Gh=H()o.fps,mX,Gg=mX/math.max(Gh-Gg,0.001),0,Gh local Uq,Ur=pcall(o.tick)if not Uq then K("PERF ERR "..tostring(Ur))task.wait(5)end
end end)task.spawn(function()task.wait(10)while j.alive do local Us,Ut=pcall(F.tick)if not Us then K("FUSE ERR "..tostring(Ut))task.wait(10)end
task.wait(4)end end)task.spawn(function()while j.alive do local Uu,Uv=pcall(J.tick)if not Uu then K("TEAM ERR "..tostring(Uv))task.wait(3)end
task.wait(0.25)end end)task.spawn(function()local mY=aq:WaitForChild("Remotes",30)local Gi=mY and mY:WaitForChild("ClanEvent",30)
if Gi and j.alive then aA(Gi.OnClientEvent:Connect(function(Uw,Ux)if Uw=="call"then pcall(N.onCall,Ux)end end))
end local Gj=mY and mY:FindFirstChild("RollConfirmAsk")if Gj and j.alive then aA(Gj.OnClientEvent:Connect(function(Uy)Q.asked=Uy or"butter"end))end
end)task.spawn(function()while j.alive do task.wait(20)if y.Calm then pcall(o.calmScan)pcall(o.walkPatch,true)end
end end)task.spawn(function()local uw=aq:WaitForChild("Remotes",30)if not(uw and j.alive)then return end local function mZ(Uz,UA)
local ux=uw:FindFirstChild(Uz)if ux and ux:IsA("RemoteEvent")then aA(ux.OnClientEvent:Connect(function(...)pcall(UA,...)end))end
end mZ("NewSquishyDiscovered",function(uy,Gk)if type(uy)~="string"then return end E.disc=E.disc or{}E.disc[ab(uy)]=true
K(("INDEX: %s%s is in your Index now"):format(ax(ab(uy)),Gk and(" ("..tostring(Gk)..")")or""))end)mZ("IndexRefresh",E.loadDisc)
mZ("IndexRowComplete",function(UB)K("INDEX: the whole "..tostring(UB).." row is complete")end)mZ("AdminShow",E.admin)
local Gl=uw:FindFirstChild("AdminShowSync")if Gl then local UC,Gm=pcall(function()return Gl:InvokeServer()end)
if UC and type(Gm)=="table"then for YX,UD in pairs(Gm)do pcall(ad.add,UD)end end end while j.alive do local UE,UF=pcall(E.tick)
if not UE then E.msg="index error: "..tostring(UF)task.wait(10)end task.wait(2)end end)task.spawn(function()task.wait(8)
while j.alive do local UG,UH=pcall(Q.tick)if not UG then K("QUEST ERR "..tostring(UH))task.wait(30)end task.wait(3)
end end)task.spawn(function()while j.alive do task.wait(20)pcall(i3)end end)pcall(M.watchCache)j.ncRec=function(UI,m0,...)
if j.alive and(m0=="InvokeServer"or m0=="FireServer")then local Gn,Go=pcall(function()return UI.Name end)if Gn and Go=="CrateAction"and not A.replaying then pcall(A.saw,m0,...)
elseif Gn and Go=="AutoRollAction"and not M.replaying then pcall(M.saw,m0,...)end end end function j.ncInstall()
local uz=(type(getgenv)=="function"and getgenv())or _G if type(hookmetamethod)~="function"or type(getnamecallmethod)~="function"then return false end
local dv=uz.SAB_NC if type(dv)=="table"and dv.old then return true end dv={BLOCK={}}uz.SAB_NC=dv local Gt=pcall(function()
local UK=(type(newcclosure)=="function")and newcclosure or function(UJ)return UJ end local Gp=(type(setnamecallmethod)=="function")and setnamecallmethod or nil
dv.old=hookmetamethod(game,"__namecall",UK(function(Gq,...)local Gr=dv.h if Gr then local Gs=getnamecallmethod()
local UL,UM=pcall(Gr,Gq,Gs,...)if UL and UM==dv.BLOCK then return nil end if Gp then Gp(Gs)end end return dv.old(Gq,...)
end))end)if not Gt then uz.SAB_NC=nil end return Gt end if y.NcHook then pcall(j.ncInstall)end pcall(function()
local uA=(type(getgenv)=="function"and getgenv())or _G if type(uA.SAB_NC)=="table"then uA.SAB_NC.h=function(UN,UO,...)if j.alive then pcall(j.ncRec,UN,UO,...)end return nil end
j.ncH=uA.SAB_NC.h end end)pcall(function()local dx=getgenv and getgenv()or _G j.robuxBlocked=0 dx.SAB_NOROBUX=dx.SAB_NOROBUX or{n=0,last=""}
if type(hookmetamethod)=="function"and type(getnamecallmethod)=="function"then local a8=dx.SAB_NOROBUX local eJ=game:GetService("MarketplaceService")
local UP={PromptGift=true,PromptLimitedSquishy=true,PromptMultMoneyGamepass=true,PromptServerLuck=true,PromptShopCrate=true,PromptTimeSkip=true,PromptDoubleOfflineEarnings=true,FinishWaxOffer=true}
pcall(function()local iS=dx.SAB_NC if type(iS)~="table"then return end iS.h=function(uB,gb,...)if not j.alive then return nil end
pcall(j.ncRec,uB,gb,...)if uB==eJ and type(gb)=="string"and gb:sub(1,6)=="Prompt"then a8 .n,a8 .last=a8 .n+1,gb
return iS.BLOCK end if gb=="FireServer"or gb=="InvokeServer"then local uC,dy=pcall(function()return uB.Name end)
local m1,YY,UQ=...if uC and dy=="ClanRequest"and(m1=="refresh"or(m1=="create"and UQ=="robux"))then dy="ClanRequest "..m1 end
if uC and dy=="DiceAction"and m1=="buy"then dy="ClanRequest refresh"end if uC and(UP[dy]or dy=="ClanRequest refresh"or dy=="ClanRequest create")and j.alive then
a8 .n,a8 .last=a8 .n+1,dy return iS.BLOCK end end return nil end j.ncH=iS.h end)a8 .on,a8 .err=0,nil local Gu=setthreadidentity or setidentity
local function iT(uD,UR)task.spawn(function()if Gu then pcall(Gu,8)end local UT,UU=pcall(function()aA(eJ[uD]:Connect(function(US,uE)
a8 .n,a8 .last=a8 .n+1,uD..(uE~=nil and(" #"..tostring(uE))or"")pcall(UR,US,uE)end))end)if UT then a8 .on=a8 .on+1 else a8 .err=uD..": "..tostring(UU)end
end)end iT("PromptProductPurchaseRequested",function(uF,UV)eJ:SignalPromptProductPurchaseFinished(typeof(uF)=="Instance"and uF.UserId or uF,UV,false)
end)iT("PromptGamePassPurchaseRequested",function(UW,UX)eJ:SignalPromptGamePassPurchaseFinished(UW,UX,false)end)
iT("PromptPurchaseRequested",function(UY,UZ)eJ:SignalPromptPurchaseFinished(UY,UZ,false)end)iT("PromptBundlePurchaseRequested",function(U0,U1)eJ:SignalPromptBundlePurchaseFinished(U0,U1,false)end)
iT("PromptPremiumPurchaseRequested",function()eJ:SignalPromptPremiumPurchaseFinished(false)end)end local function Gv()
local U2,U3=pcall(function()local iU=game:GetService("CoreGui"):FindFirstChild("PurchasePromptApp")if iU and iU:IsA("ScreenGui")then
j.hidPurchaseApp=iU if iU.Enabled then iU.Enabled=false end end end)if not U2 then j.hideErr=tostring(U3)end end
task.spawn(function()local Gw=setthreadidentity or setidentity if Gw then pcall(Gw,8)end Gv()local Gx=dx.SAB_NOROBUX.n
task.delay(20,function()if j.alive and dx.SAB_NOROBUX.err then K("ROBUX GUARD: a purchase event is not watched - "..dx.SAB_NOROBUX.err:sub(1,100))end end)
while j.alive do task.wait(5)Gv()local gc=dx.SAB_NOROBUX if gc and gc.n>Gx then j.robuxBlocked,Gx=gc.n,gc.n K(("ROBUX PROMPT BLOCKED (%s) - %d so far"):format(gc.last,gc.n))
end end end)end)if m5 then aA(O.Idled:Connect(function()pcall(function()m5:CaptureController()m5:ClickButton2(Vector2 .new())end)end))
end task.spawn(function()for YZ=1,90 do if not j.alive then return end if O:GetAttribute("AutoRollOn")~=nil and aH()and(j.plot or dz())then break end
task.wait(1)end task.wait(2)if y.AutoRoll then M.apply("joined")end while j.alive do task.wait(30)local m2=ca()
if m2 and E.on()and not a3(m2 .name)then m2=nil end if j.alive and y.AutoRoll and j.running and not M.isOn()and not m2 and not al()
and not A.waiting and not A.on and not j.busy then M.apply("it was off")end end end)task.spawn(function()if not y.AutoStart then return end
j.reason,j.level="waiting for the game to load, then starting","wait"for Y0=1,120 do if not j.alive then return end
if j.running then return end j.plot=j.plot or dz()if aH()and j.plot and E.any()then d9(true,true)K("started by itself")
return end task.wait(1)end if j.alive and not j.running then K("gave up waiting to start - tap START")end end)
function j.farmLoop()j.gen=(j.gen or 0)+1 local U4=j.gen while j.alive and j.gen==U4 do j.loopAt=H()if j.running then
local U5,Gy=pcall(Oy)if not U5 and Gy~=m6 then K("LOOP ERR "..tostring(Gy))end end task.wait(0.1)end end task.spawn(function()
j.plot=dz()j.lastCollect=H()j.farmLoop()end)task.spawn(function()while j.alive do task.wait(10)if j.alive and j.loopAt and H()-j.loopAt>240 and aB.SAB_LOOPDOG~=false then
j.hangs=(j.hangs or 0)+1 K(("the farm loop hung in \"%s\" for 4 min - started again"):format(j.busyText~=""and j.busyText or"a step"))
j.busy,j.busyText=false,""task.spawn(j.farmLoop)end end end)m3("Ready. The butter button hides and shows the window.")
end local U7,uG=xpcall(GC,function(U6)return tostring(U6).."\n"..debug.traceback()end)if not U7 then pcall(function()warn("SAB "..eK.." ERROR: "..tostring(uG))end)
m3("It could not start: see the red box")pcall(function()setclipboard("SAB "..eK.." ERROR: "..tostring(uG))end)
pcall(function()local Gz=(type(getgenv)=="function"and getgenv())or _G if type(Gz.SAB_KILL)=="function"then Gz.SAB_KILL()end
for Y1,U8 in ipairs({"SABFarmGui","SABToggle"})do local GA=O.PlayerGui:FindFirstChild(U8)if GA then GA:Destroy()end
end end)pcall(function()local iV=Instance.new("ScreenGui")iV.Name="SABError"iV.ResetOnSpawn=false iV.DisplayOrder=1000
local bN=Instance.new("TextBox")bN.Size=UDim2 .new(0,340,0,170)bN.Position=UDim2 .new(0,10,0,50)bN.BackgroundColor3=Color3 .fromRGB(90,20,20)
bN.TextColor3=Color3 .new(1,1,1)bN.TextSize=11 bN.TextWrapped=true bN.ClearTextOnFocus=false bN.TextXAlignment=Enum.TextXAlignment.Left
bN.TextYAlignment=Enum.TextYAlignment.Top bN.Text="SAB "..eK.." failed to start. Send this text:\n"..tostring(uG)
bN.Parent=iV iV.Parent=O:WaitForChild("PlayerGui")end)end
