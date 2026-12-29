local eK="v46"local uJ=game:GetService("Players")local O=uJ.LocalPlayer or uJ.PlayerAdded:Wait()local function m4(GD)
pcall(function()game:GetService("StarterGui"):SetCore("SendNotification",{Title="Churn "..eK,Text=GD,Duration=6})
end)end m4("Starting")local function GE()local ar=game:GetService("ReplicatedStorage")local aw=game:GetService("Workspace")
local m5=game:GetService("UserInputService")local aB=(type(getgenv)=="function"and getgenv())or _G if type(aB.SAB_KILL)=="function"then pcall(aB.SAB_KILL)end
local H=(type(tick)=="function")and tick or os.clock local m6=(function()local GF,GG=pcall(function()return game:GetService("VirtualUser")end)return GF and GG or nil end)()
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
ours=false,byYou=false,openedAt=0,win=nil}local D,J,o,F,N,P,Q={},{},{},{},{},{},{}local E,ad={},{}local m7={}
local m8,gd,ge,gf={},{},{},{}local function aA(uK)m8[#m8+1]=uK return uK end local function ao(GH)task.wait(GH)
if not j.alive then error(m7,0)end end local function K(iW)iW=os.date("%H:%M:%S").." "..tostring(iW)table.insert(gd,1,iW)
if#gd>6 then table.remove(gd)end j.logN=(j.logN or 0)+1 ge[#ge+1]=iW if#ge>80 then table.remove(ge,1)end end local function b7(uL)
if type(uL)~="string"then return""end return(uL:lower():gsub("[^%w]",""))end local function ab(GI)local uM=b7(GI)
local m9=uM:gsub("butter$","")if m9==""then m9=uM end return m9 end local function a3(m_)if type(m_)~="string"then return false end
local na=ab(m_)if na==""then return false end if E.isLimited and E.isLimited(m_)then return E.limitedHere()end
if E.want then return E.want(na)end return y.Targets[na]==true end local function GJ(gg)gg=gg:lower()return gg:find("squishy",1,true)~=nil or gg:match("butter$")~=nil or gg:match("butter[^%a]")~=nil
end local eL={"","K","M","B","T","Qa","Qi","Sx","Sp","Oc","No","Dc"}local function aS(gh)if type(gh)~="number"then return"?"end
local iX=1 while math.abs(gh)>=1000 and iX<#eL do gh=gh/1000 iX=iX+1 end local GK=string.format("%.2f",gh):gsub("%.?0+$","")
return GK..eL[iX]end local function GL(uN)if type(uN)~="string"then return nil end local GM,gi=uN:gsub(",",""):match("([%d%.]+)%s*(%a*)")
local nb=tonumber(GM)if not nb then return nil end if gi==""then return nb end local GN={qd="qa",qn="qi"}gi=GN[gi:lower()]or gi
for GO,GP in ipairs(eL)do if GP:lower()==gi:lower()then return nb*1000^(GO-1)end end return nil end local function bw()
local nc=O:FindFirstChild("MoneyValue")if nc and type(nc.Value)=="number"then return nc.Value end local uO=O:GetAttribute("BoardValueMoney")
if type(uO)=="number"then return uO end local uP=O:FindFirstChild("leaderstats")if uP then for Vb,GQ in ipairs({"Cash","Money","Coins"})do
local nd=uP:FindFirstChild(GQ)if nd and type(nd.Value)=="number"then return nd.Value end end end end local function iY(GR)
local ne=GR:GetFullName()if j.plot then local nf=j.plot:GetFullName()if ne:sub(1,#nf)==nf then return ne:sub(#nf+2)end
end return ne end local function aD()local iZ=O.Character if iZ and iZ:FindFirstChild("HumanoidRootPart")then
local uQ=iZ:FindFirstChildOfClass("Humanoid")if uQ and uQ.Health>0 then return iZ end end end local function dz()
local ng=aw:FindFirstChild("Plots")if not ng then return nil end local function uR(GS)local uS=GS:FindFirstChild("Plate")
return uS~=nil and uS:FindFirstChild("EditStackAttachment",true)~=nil end local uT=O:GetAttribute("PlotNumber")
if uT~=nil then local nh=ng:FindFirstChild(tostring(uT))if nh and uR(nh)then return nh end end for Vc,uU in ipairs(ng:GetChildren())do
if uR(uU)then return uU end end end local function gj(uV)local cF=uV and uV.Parent for Vd=1,6 do if not cF then return nil end
if cF:IsA("BasePart")then return cF end if cF:IsA("Model")then return cF.PrimaryPart or cF:FindFirstChildWhichIsA("BasePart",true)end
cF=cF.Parent end end local function uW(uX)local ni=uX.Parent if ni and ni:IsA("Attachment")then return ni.WorldPosition end
local uY=gj(uX)return uY and uY.Position end local function uZ()local eM=j.plot and j.plot:FindFirstChild("Plate")
if not eM then return nil end if eM:IsA("BasePart")then return eM.Position end if eM:IsA("Model")then return eM:GetPivot().Position end
local u0=eM:FindFirstChildWhichIsA("BasePart",true)return u0 and u0 .Position end local function u1()local nj={}
local u2=j.plot and j.plot:FindFirstChild("WaxStations")if u2 then for Ve,GT in ipairs(u2:GetChildren())do local u3=GT:FindFirstChild("SquishyPlaceHolder")
local nk=u3 and u3:FindFirstChild("PlacePrompt")if nk and nk:IsA("ProximityPrompt")then nj[#nj+1]=nk end end end
return nj end local function gk()local u4,nl=u1(),0 for Vf,GU in ipairs(u4)do if GU.Enabled then nl=nl+1 end end
local nm=#u4 local nn=O:GetAttribute("WaxStations")if type(nn)=="number"and nn>nm then nm=nn end return nl,nm
end local function GV()local u5=aD()local u6=u5 and u5 .HumanoidRootPart.Position local no,u7 for Vg,np in ipairs(u1())do
if np.Enabled then local u8=uW(np)local u9=(u8 and u6)and(u8-u6).Magnitude or 1e9 if not no or u9<u7 then no,u7=np,u9 end
end end return no end local function i0()local i1=j.plot and j.plot:FindFirstChild("RolledSquishyPlaceHolder")
if not i1 then return nil end local u_=i1:FindFirstChild("BuyPromptAttachment")local i2=(u_ and u_:FindFirstChild("BuyPrompt"))or i1:FindFirstChild("BuyPrompt",true)
if i2 and i2:IsA("ProximityPrompt")and i2:IsDescendantOf(i1)then return i2 end end local va={"Common","Rare","Epic","Legendary","Mythic","Celestial","Divine","Dream","Sugar Rush","Picnic"}
local GW={["Sugar Rush"]={"CherryButter","StrawberryCrepeButter","CreamPuffButter","CheesecakeButter","TiramisuButter"},
["Picnic"]={"CantaloupeButter","CinnamonRollButter","StrawberryShortcakeButter","BreakfastButter","ApplePieButter"},
}local ay={order={},price={},dirty=false}local W={seen={},at=0,boxes={},built=0}local ac={rar={},pretty={},members={},rarOrder={},n=0,at=0}
local nq="SAB_order.txt"local function i3()if not ay.dirty or type(writefile)~="function"then return end local a9={}
for GX,GY in pairs(ay.price)do a9[#a9+1]="P|"..GX.."|"..string.format("%.0f",GY)end for GZ,G0 in pairs(ay.order)do a9[#a9+1]="O|"..GZ.."|"..table.concat(G0,",")end
if A.learned and A.enc then a9[#a9+1]="M|mode|"..tostring(A.learned.mode or"")for G1,i4 in ipairs(A.learned.seq)do
local vb={}for vc=1,i4 .n do vb[vc]=A.enc(i4 .args[vc])end a9[#a9+1]=("A|%d|%s|%d|%s"):format(G1,i4 .m,i4 .n,table.concat(vb,";"))
end end local function nr(G2,G3,i5)local vd={}for ve=1,i5 .n do vd[ve]=A.enc(i5 .args[ve])end a9[#a9+1]=("R|%d|%s|%s|%d|%s"):format(G3,G2,i5 .m,i5 .n,table.concat(vd,";"))
end if A.enc then for G4,G5 in ipairs(M.rec.rules)do nr("rules",G4,G5)end if M.rec.on then nr("on",0,M.rec.on)end
if M.rec.off then nr("off",0,M.rec.off)end end for Vh,gl in pairs(W.seen)do a9[#a9+1]=("K|%s|%s|%s|%s"):format(gl.name,gl.title or"",gl.rar or"",gl.price and string.format("%.0f",gl.price)or"")
end if pcall(writefile,nq,table.concat(a9,"\n"))then ay.dirty=false end end local function G6()if type(isfile)~="function"or type(readfile)~="function"then return end
local G7,G8=pcall(isfile,nq)if not(G7 and G8)then return end local G9,vf=pcall(readfile,nq)if not(G9 and type(vf)=="string")then return end
for G_ in vf:gmatch("[^\n]+")do local eN,eO,b8=G_:match("^(%a)|([^|]+)|(.*)$")if eN=="P"then ay.price[eO]=tonumber(b8)
elseif eN=="M"then A.loadMode=(b8~=""and b8~="nil")and b8 or nil elseif eN=="A"and A.dec then local vg=tonumber(eO)
local vi,i6,Ha=b8:match("^([^|]+)|(%d+)|(.*)$")if vg and vi then i6=tonumber(i6)local vj,i7={},0 for Hb in(Ha..";"):gmatch("([^;]*);")do
i7=i7+1 if i7<=i6 then vj[i7]=A.dec(Hb)end end A.loadSeq=A.loadSeq or{}A.loadSeq[vg]={m=vi,n=i6,args=vj}end elseif eN=="R"and A.dec then
local vk=tonumber(eO)local i8,Hc,i9,Hd=b8:match("^([^|]+)|([^|]+)|(%d+)|(.*)$")if vk and i8 then i9=tonumber(i9)
local vl,i_={},0 for He in(Hd..";"):gmatch("([^;]*);")do i_=i_+1 if i_<=i9 then vl[i_]=A.dec(He)end end local ns={m=Hc,n=i9,args=vl}
if i8=="rules"then M.rec.rules[vk]=ns elseif i8=="on"then M.rec.on=ns elseif i8=="off"then M.rec.off=ns end end
elseif eN=="K"then local vm,vn,Hf=b8:match("^([^|]*)|([^|]*)|(.*)$")W.seen[W.key(eO)]={name=eO,title=vm~=""and vm or nil,
rar=vn~=""and vn or nil,price=tonumber(Hf)}elseif eN=="O"and b8~=""then local ja={}for Hg in b8:gmatch("[^,]+")do ja[#ja+1]=Hg end
if#ja>0 then ay.order[eO]=ja end end end end local function Hh(jb)if type(jb)~="table"then return end local dA,vo=jb.rarity,jb.contents
if type(dA)~="string"or dA==""or type(vo)~="table"then return end local gm={}for Vi,jc in ipairs(vo)do if type(jc)=="table"and type(jc.butter)=="string"then
gm[#gm+1]={n=jc.butter,ch=tonumber(jc.chance)or 0}end end if#gm==0 then return end table.sort(gm,function(Hi,Hj)return Hi.ch>Hj.ch end)
local gn,gp={},false for Hk,Hl in ipairs(gm)do gn[Hk]=Hl.n end local nt=ay.order[dA]if not nt or#nt~=#gn then gp=true end
if not gp then for vp=1,#gn do if nt[vp]~=gn[vp]then gp=true break end end end ay.order[dA]=gn local nu=tonumber(jb.price)
if nu and ay.price[dA]~=nu then ay.price[dA]=nu gp=true end if gp then ay.dirty=true ac.at=0 K("learned the "..dA.." order from its crate")
end end local function eP(Hm,Hn)local Ho=Hm:FindFirstChild(Hn,true)local Hp,nv=pcall(function()return Ho.Text end)
return(Hp and type(nv)=="string"and nv~="")and nv or nil end local function ax(vq)return ac.pretty[vq]or vq end
W.base={{"SnackCrate","Snack Crate","Common"},{"BerryCrate","Berry Crate","Rare"},{"BakeryCrate","Bakery Crate","Epic"},{"GourmetCrate","Gourmet Crate","Legendary"},
{"RoyalCrate","Royal Crate","Mythic"},{"CelestialCrate","Celestial Crate","Celestial"},{"DivineCrate","Divine Crate","Divine"},{"DreamCrate","Dream Crate","Dream"},
{"SugarRushCrate","Sugar Rush Crate","Sugar Rush"},{"PicnicCrate","Picnic Crate","Picnic"}}function W.key(Hq)return b7(Hq or"")end
function W.learn(b9)if type(b9)~="table"or type(b9 .name)~="string"then return end local nw=W.key(b9 .name)local b_=W.seen[nw]or{}
local Hr=(W.seen[nw]==nil)or(tonumber(b9 .price)and b_.price~=tonumber(b9 .price))b_.name,b_.title=b9 .name,b9 .title or b_.title
b_.rar,b_.price=b9 .rarity or b_.rar,tonumber(b9 .price)or b_.price W.seen[nw]=b_ if Hr then W.at,ay.dirty=H(),true end
end function W.wanted(vr)if vr==nil then return false end local nx=W.key(vr)return y.CrateTicks[nx]==true or(y.BestCrate and E.bestCrate~=nil and(nx==E.bestCrate or nx==E.bestCrateTitle))
end function W.list()local eQ={}for Hs,jd in ipairs(W.base)do eQ[W.key(jd[1])]={name=jd[1],title=jd[2],rar=jd[3],i=Hs}end
for Vj,gq in ipairs(ac.rarOrder)do local vs=false for Vk,Ht in pairs(eQ)do if Ht.rar==gq then vs=true break end end
if not vs and gq~="?"then local vt=gq:gsub("[^%w]","").."Crate"eQ[W.key(vt)]={name=vt,title=gq.." Crate",rar=gq,i=50,guess=true}
end end for vu,je in pairs(W.seen)do local bO=eQ[vu]or{i=100}bO.name,bO.title,bO.rar=je.name or bO.name,je.title or bO.title,je.rar or bO.rar
bO.price,bO.guess=je.price or bO.price,nil eQ[vu]=bO end local gr,jf={},{}for Hu,Hv in ipairs(va)do gr[Hv]=Hu end
for Hw,vv in ipairs(ac.rarOrder)do gr[vv]=gr[vv]or(20+Hw)end for Hx,gs in pairs(eQ)do gs.k=Hx gs.price=gs.price or ay.price[gs.rar or""]
jf[#jf+1]=gs end table.sort(jf,function(dB,dC)if dB.price and dC.price and dB.price~=dC.price then return dB.price<dC.price end
local vx,vy=gr[dB.rar or""]or 99,gr[dC.rar or""]or 99 if vx~=vy then return vx<vy end if(dB.i or 100)~=(dC.i or 100)then return(dB.i or 100)<(dC.i or 100)end
return dB.k<dC.k end)return jf end local function Hy()local vz=ar:FindFirstChild("Assets")local vA=vz and vz:FindFirstChild("Squishies")
if not vA then return false end local ny,vB,eR={},{},{}local jg=0 for Vl,jh in ipairs(vA:GetChildren())do local gt=ab(jh.Name)
if gt~=""and not ny[gt]then local ji=eP(jh,"RarityText")or"?"ny[gt]=ji vB[gt]=eP(jh,"NameText")or jh.Name eR[ji]=eR[ji]or{}
table.insert(eR[ji],gt)jg=jg+1 end end if jg==0 then return false end for vC,Hz in pairs(eR)do local vD=ay.order[vC]or GW[vC]
local nz={}if vD then for HA,HB in ipairs(vD)do nz[ab(HB)]=HA end end table.sort(Hz,function(vE,vF)local nA,nB=nz[vE],nz[vF]
if nA and nB then return nA<nB end if nA then return true end if nB then return false end return ax(vE)<ax(vF)
end)end local nC={}for HC,HD in ipairs(va)do nC[HD]=HC end local jj,dD={},{}for HE in pairs(eR)do jj[#jj+1]=HE end
pcall(function()for HF,HG in ipairs(require(ar.Modules.SquishyRNG).Keys)do dD[HG]=HF end end)table.sort(jj,function(eS,eT)
if dD[eS]and dD[eT]and dD[eS]~=dD[eT]then return dD[eS]<dD[eT]end local nD,nE=ay.price[eS],ay.price[eT]if nD and nE and nD~=nE then return nD<nE end
local nF,nG=nC[eS],nC[eT]if nF and nG then return nF<nG end if nF then return true end if nG then return false end
return eS<eT end)ac.rar,ac.pretty,ac.members,ac.rarOrder,ac.n,ac.at=ny,vB,eR,jj,jg,H()return true end local function gu()
if ac.at==0 or(H()-ac.at)>120 then pcall(Hy)end return ac.n>0 end local function HH(HI)local vG=ab(HI)return ac.rar[vG]or(am.name and ab(am.name)==vG and am.rar)or"?"
end local function HJ()local jk={}local HK=((y.Best or 0)>0 and next(E.best or{}))and E.best or y.Targets for HL,HM in pairs(HK)do if HM then jk[#jk+1]=ax(HL)end end
table.sort(jk)return jk end local aE={dir="SAB",cfg="SAB/configs",auto="SAB/autoload_"..O.Name..".txt",autoOld="SAB/autoload.txt",
exec="autoexec/SAB_autoload.lua"}local function vH()return type(writefile)=="function"and type(readfile)=="function"and type(isfile)=="function"end
local function jl(vI)if type(makefolder)~="function"then return end local HN,HO=pcall(isfolder,vI)if not(HN and HO)then pcall(makefolder,vI)end
end local function eU(vJ)if type(isfile)~="function"or type(readfile)~="function"then return nil end local HP,HQ=pcall(isfile,vJ)
if not(HP and HQ)then return nil end local HR,HT=pcall(readfile,vJ)return HR and HT or nil end local function jm(HU,HV)
if type(writefile)~="function"then return false end return(pcall(writefile,HU,HV))end local function vK(HW)local gv={}
if type(listfiles)~="function"then return gv end local HY,vL=pcall(listfiles,HW)if not HY or type(vL)~="table"then return gv end
for Vm,HZ in ipairs(vL)do gv[#gv+1]=tostring(HZ)end return gv end local function vM()local jn={}for Vn,H0 in ipairs(vK(aE.cfg))do
local vN=H0:match("([^/\\]+)%.txt$")if vN then jn[#jn+1]=vN end end table.sort(jn)return jn end local function H1()
local ak={"V|1"}ak[#ak+1]="N|Every|"..tostring(y.Every)ak[#ak+1]="N|GlazeLead|"..tostring(y.GlazeLead)ak[#ak+1]="N|FpsCap|"..tostring(y.FpsCap)
ak[#ak+1]="N|MemLimit|"..tostring(y.MemLimit)ak[#ak+1]="N|Best|"..tostring(y.Best or 0)for Vo,vO in ipairs({"TeamNormal","TeamFull","TeamGlaze","TeamWax"})do ak[#ak+1]="S|"..vO.."|"..y[vO]end
do local jo={}for H2,jp in pairs(y.Pets)do local vP=(jp.b and"b"or"")..(jp.g and"g"or"")..(jp.w and"w"or"")..(tonumber(jp.f)==-1 and"k"or"")
if vP~=""then jo[#jo+1]=H2 .."|"..vP end end table.sort(jo)ak[#ak+1]="P|-"for Vp,H3 in ipairs(jo)do ak[#ak+1]="P|"..H3 end
end for Vq,vQ in ipairs({"Collect","SellJunk","Crates","Rejoin","AutoStart","AutoRoll","PetBuy","PetWish","Teams","Lite","HideHud","NoRender","AutoFuse","AutoBuild","Help","HelpGuild","GuildXpBuy","Campfire","Ghost","GhostHelps","Quests","HideBases","HideMine","AutoIndex","BestCrate","Shower","Calm","SnapGlaze"})do
ak[#ak+1]="B|"..vQ.."|"..(y[vQ]and"1"or"0")end local nH=O:GetAttribute("AutoRollRules")if type(nH)=="string"and nH~=""then y.ARrules,y.ARstop=nH,tostring(O:GetAttribute("AutoRollStop")or"")end
if y.ARrules~=""then ak[#ak+1]="S|rules|"..y.ARrules ak[#ak+1]="S|stop|"..y.ARstop end ak[#ak+1]="S|WinSize|"..j.winSize
if j.winPos then ak[#ak+1]=("W|%d|%d"):format(j.winPos[1],j.winPos[2])end if j.togPos then ak[#ak+1]=("G|%d|%d"):format(j.togPos[1],j.togPos[2])end
for Vr,nI in ipairs({{"T",y.Targets},{"K",y.CrateTicks}})do local jq={}for H4,H5 in pairs(nI[2])do if H5 then jq[#jq+1]=H4 end end
table.sort(jq)ak[#ak+1]=nI[1].."|-"for Vs,H6 in ipairs(jq)do ak[#ak+1]=nI[1].."|"..H6 end end return table.concat(ak,"\n")
end local function H7(jr)if type(jr)~="string"or jr==""then return false end local vR,vS,vT,vU,gw={},false,{},false,nil
local vV=not jr:find("S|WinSize|",1,true)for H8 in jr:gmatch("[^\n]+")do local a4,ap,aF=H8:match("^(%a)|([^|]*)|?(.*)$")
if a4=="N"and ap=="Every"then local nJ=tonumber(aF)if nJ and nJ>=1 then y.Every=math.floor(nJ)end elseif a4=="N"and(ap=="FpsCap"or ap=="MemLimit")then
local nK=tonumber(aF)if nK and nK>=0 then y[ap]=math.floor(nK)end elseif a4=="N"and ap=="Best"then local js=tonumber(aF)
if js and js>=0 and js<=4 then y.Best=math.floor(js)end elseif a4=="N"and ap=="GlazeLead"then local jt=tonumber(aF)
if jt and jt>=5 and jt<=600 then y.GlazeLead=math.floor(jt)end elseif a4=="S"and(ap=="TeamNormal"or ap=="TeamFull"or ap=="TeamGlaze"or ap=="TeamWax")then
y[ap]=aF elseif a4=="P"and ap~=""then if not gw then gw={}end if ap~="-"and aF~=""then gw[ap]={b=aF:find("b",1,true)and true or nil,g=aF:find("g",1,true)and true or nil,
w=aF:find("w",1,true)and true or nil,f=aF:find("k",1,true)and-1 or nil}end elseif a4=="B"then if y[ap]~=nil then y[ap]=(aF=="1")end
elseif a4=="S"and ap=="WinSize"then if aF=="Compact"or aF=="Normal"or aF=="Large"then j.winSize=aF end elseif a4=="S"and ap=="rules"then
y.ARrules=aF elseif a4=="S"and ap=="stop"then y.ARstop=aF elseif a4=="W"and not vV then j.winPos={tonumber(ap)or 10,tonumber(aF)or 44}
elseif a4=="G"and not vV then j.togPos={tonumber(ap)or 10,tonumber(aF)or 300}elseif a4=="T"and ap~=""then if ap~="-"then vR[ap]=true end
vS=true elseif a4=="K"and ap~=""then if ap~="-"then vT[ap]=true end vU=true end end if vS then y.Targets=vR end
if vU then y.CrateTicks=vT end if gw then y.Pets=gw end return true end local function eV(eW)if not vH()then return false,"this executor cannot write files"end
eW=(eW or"default"):gsub("[^%w_%- ]",""):gsub("^%s+",""):gsub("%s+$","")if eW==""then return false,"give the config a name"end
jl(aE.dir)jl(aE.cfg)if not jm(aE.cfg.."/"..eW..".txt",H1())then return false,"could not write the file"end j.config=eW
return true,eW end local function nL(ju)local vW=eU(aE.cfg.."/"..ju..".txt")if not vW then return false,"no config called "..tostring(ju)end
if not H7(vW)then return false,"that config looks empty"end j.config=ju return true,ju end local function nM(vX)
jl(aE.dir)jm(aE.auto,vX or"")j.autoload=vX end local function H9()if j.selfPath then return j.selfPath end local jv
for Vt,H_ in ipairs({"","scripts","Scripts","Delta","Delta/Scripts",aE.dir})do for Vu,vY in ipairs(vK(H_))do local nN=vY:lower()
if nN:sub(-4)==".lua"and(nN:find("sab_farm",1,true)or nN:find("sab farm",1,true))then jv=jv or vY end end end
j.selfPath=jv return jv end aE.stub=[[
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
local function Ia()if not vH()then return false,"this executor cannot write files"end jl("autoexec")if not jm(aE.exec,aE.stub)then return false,"could not write to the autoexec folder"end
return true,"it loads the newest version from GitHub on every join"end local jw=(function()local Ib,Ic=pcall(function()return game:GetService("TeleportService")end)return Ib and Ic or nil end)()
local function vZ()if type(queueonteleport)~="function"and type(queue_on_teleport)~="function"then return false end
local Ie=queueonteleport or queue_on_teleport return(pcall(Ie,aE.stub))end local function gx(If)if j.rejoining then return end
j.rejoining=true K("REJOIN ("..If..")")pcall(i3)if j.autoload then pcall(eV,j.autoload)end local Ig=vZ()K(Ig and"queued the script for the new server"or"this executor cannot queue scripts - set up autoexec for a clean restart")
task.spawn(function()for Vv=1,30 do if not jw then break end pcall(function()jw:Teleport(game.PlaceId,O)end)task.wait(10)
end end)end local function Ih()local Ii,v0=pcall(function()return game:GetService("GuiService")end)if Ii and v0 then
pcall(function()aA(v0 .ErrorMessageChanged:Connect(function()if y.Rejoin then gx("roblox error message")end end))
end)end pcall(function()local v1=game:GetService("CoreGui")local v2=v1 and v1:WaitForChild("RobloxPromptGui",15)
local v3=v2 and v2:WaitForChild("promptOverlay",15)if v3 then aA(v3 .ChildAdded:Connect(function(Ij)if y.Rejoin and tostring(Ij.Name):lower():find("errorprompt",1,true)then gx("disconnect prompt")end
end))end end)if jw then pcall(function()aA(jw.TeleportInitFailed:Connect(function()j.rejoining=false if y.Rejoin then task.delay(5,function()gx("teleport retry")end)end
end))end)end end local function v4(Ik)local v5=j.plot and j.plot:FindFirstChild(Ik)if not v5 then return nil,false end
for Vw,nO in ipairs(v5:GetChildren())do if nO:IsA("Model")or nO:IsA("BasePart")then return nO,true end end return nil,true
end local function ca()local cG=v4("RolledSquishy")if not cG then return nil end return{model=cG,name=cG.Name,pretty=eP(cG,"NameText")or ax(ab(cG.Name)),
rar=eP(cG,"RarityText")or HH(cG.Name),price=eP(cG,"PriceText")}end local function v6(nP)return type(nP)=="string"and(ac.rar[ab(nP)]~=nil or GJ(nP))
end local function al()local nQ=v4("SquishyEquipped")if nQ then j.carrySrc,A.heldAt="model",H()return nQ.Name,nQ end
local v7=O.Character if v7 then for Vx,gy in ipairs(v7:GetDescendants())do if(gy:IsA("Model")or gy:IsA("Tool"))and v6(gy.Name)then
j.carrySrc,A.heldAt="character",H()return gy.Name,gy end end end local jx=O:GetAttribute("SquishyEquipped")if type(jx)=="string"and jx~=""and v6(jx)and H()>=(j.carryBlind or 0)then
j.carrySrc="attribute"return jx,nil end j.carrySrc=nil end local function Vy()local Vz,Il=al()return Il end local function cH()
local gz=ca()local jy=gz and GL(gz.price)local jz=bw()if jy and jz and jz<jy then return jz,jy end if gz and type(gz.price)=="string"and gz.price:find("%d")and not jy then return jz or 0,math.huge end
end local function dE(Im)gf[#gf+1]=os.date("%H:%M:%S").." "..Im if#gf>40 then table.remove(gf,1)end end local function In(dF,jA)
if type(dF)~="string"then return end dE(("Roll(%s,%s)"):format(dF,tostring(jA)))if dF:lower():find("crate",1,true)then
A.rolled,A.rolledAt=dF,H()return end am.seq=am.seq+1 am.name,am.at=dF,H()am.rar=type(jA)=="string"and jA or nil
j.rolls=j.rolls+1 if a3(dF)then K(("ROLL %s [%s] = TARGET"):format(dF,tostring(jA)))end end local function Io(dG)
if type(dG)~="table"then return end local jB=dG.butter or dG.itemName if type(jB)~="string"then return end j.gifts=j.gifts+1
am.gift,am.giftAt=jB,H()if type(dG.giftId)=="string"then local v8=ar:FindFirstChild("Remotes")local v9=v8 and v8:FindFirstChild("GiftThanks")
if v9 then pcall(function()v9:FireServer(dG.giftId)end)end end dE("Gift("..jB.." from "..tostring(dG.fromName)..")")
K(("GIFT from %s: %s - it will not be waxed"):format(tostring(dG.fromName),jB))end local function Ip()local v_=ar:WaitForChild("Remotes",30)
if not j.alive then return end if not v_ then K("Remotes folder missing - no roll events")return end aA(O:GetAttributeChangedSignal("SquishyEquipped"):Connect(function()
local wa=O:GetAttribute("SquishyEquipped")if type(wa)=="string"and wa~=""then A.heldAt=H()end end))local Iv={
SquishyRollAnimation=In,InitSquishy=function(wb)am.init,am.initAt=tostring(wb),H()dE("Init("..tostring(wb)..")")end,
CrateUpdate=function(eX,wc)pcall(Hh,eX)pcall(W.learn,eX)if type(eX)=="table"then local Iq=wc==true or(A.rolled~=nil and H()-A.rolledAt<15)or A.waiting
if not Iq then return end local Ir=not A.waiting local Is=A.on A.waiting,A.data,A.at=true,eX,H()A.on=(wc==true)
A.title=tostring(eX.title or eX.name or"crate")if A.on and not Is then A.openedAt,A.byYou=H(),not A.ours if A.onShow then task.spawn(A.onShow)end
end if A.on then dE("CrateWindow open("..A.title..")")elseif Ir then dE("Crate waiting("..A.title..")")K(A.title.." is waiting on your stand")
end else if A.waiting then dE("Crate gone")end A.on,A.waiting,A.data,A.prompt=false,false,nil,nil local It=A.byYou
A.summonFails,A.ours,A.byYou=0,false,false if A.onGone then task.spawn(A.onGone,It)end if A.classify then local Iu=H()
task.spawn(function()pcall(A.classify,Iu)end)end end end,GiftReceived=Io,}for jC,Iw in pairs(Iv)do local nR=v_:FindFirstChild(jC)
if nR and nR:IsA("RemoteEvent")then aA(nR.OnClientEvent:Connect(Iw))elseif jC~="CrateUpdate"and jC~="GiftReceived"then K("remote "..jC.." missing")end
end end local function nS()local dH=ca()if dH then if a3(dH.name)then return{state="match",shown=dH.pretty,src="pad",info=dH}
end return{state="skip",info=dH,level="idle",text=("on pad: %s [%s] - not ticked"):format(dH.pretty,tostring(dH.rar))}
end if am.name and(H()-am.at)<4 then if a3(am.name)then return{state="match",shown=ax(ab(am.name)),src="roll event"}
end return{state="skip",level="idle",text=("rolled %s [%s] - not ticked"):format(ax(ab(am.name)),tostring(am.rar))}
end return{state="none",level="wait",text="no result on pad (auto-roll running)"}end local function jD(Ix,Iy,Iz,IA)
local jE=RaycastParams.new()jE.FilterType=Enum.RaycastFilterType.Exclude local nT={O.Character}for VA,IB in ipairs(IA or{})do nT[#nT+1]=IB end
jE.FilterDescendantsInstances=nT pcall(function()jE.RespectCanCollide=true end)local wd=aw:Raycast(Vector3 .new(Ix,Iy+4,Iz),Vector3 .new(0,-30,0),jE)
return wd and wd.Position or nil end local function eY(we)local wf=we:FindFirstChildOfClass("Humanoid")return((wf and wf.HipHeight)or 2)+we.HumanoidRootPart.Size.Y/2+0.2
end local function nU(IC,ID)local nV=IC:FindFirstChildOfClass("Humanoid")local IE=H()while H()-IE<ID do if nV and(nV.FloorMaterial~=Enum.Material.Air or nV.SeatPart)then return true end
ao(0.05)end return false end local function a5(IF,nW,nX)local wg=IF.HumanoidRootPart wg.AssemblyLinearVelocity=Vector3 .new(0,0,0)
wg.CFrame=nX and CFrame.new(nW,Vector3 .new(nX.X,nW.Y,nX.Z))or CFrame.new(nW)end local function dI(cb,wh)local dJ=aD()
if not dJ or not cb then return false end local cI=cb.Position local jF=math.clamp(math.max(cb.Size.X,cb.Size.Z)/2+2.2,3,7)
local wi=(wh and wh.MaxActivationDistance)or 10 if jF>wi-2 then jF=math.max(2.5,wi-2)end local gA={}local function dK(gB)
gB=Vector3 .new(gB.X,0,gB.Z)if gB.Magnitude>0.05 then gA[#gA+1]=gB.Unit end end local wj=uZ()if wj then dK(wj-cI)end
dK(cb.CFrame.LookVector)dK(-cb.CFrame.LookVector)dK(cb.CFrame.RightVector)dK(-cb.CFrame.RightVector)dK(dJ.HumanoidRootPart.Position-cI)
if#gA==0 then dK(Vector3 .new(0,0,1))end local IG,jG=eY(dJ),false for VB,IH in ipairs(gA)do local jH=cI+IH*jF
local nY=jD(jH.X,cI.Y,jH.Z,{cb})if nY and math.abs(nY.Y-cI.Y)<14 then a5(dJ,Vector3 .new(jH.X,nY.Y+IG,jH.Z),cI)
if nU(dJ,0.7)then jG=true break end end end if not jG then a5(dJ,cI+gA[1]*jF+Vector3 .new(0,3,0),cI)jG=nU(dJ,1)
end ao(0.12)return jG end local function wk(gC)if not gC.Parent or not gC.Enabled then return false end pcall(function()gC:InputHoldBegin()end)
ao(math.max(gC.HoldDuration,0)+0.08)pcall(function()gC:InputHoldEnd()end)return true end local function aG(wl,II)
local IJ=H()while H()-IJ<II do if wl()then return true end ao(0.05)end return wl()end local function gD(eZ,IK,wm,IL,jI)
j.zap=j.zap or{}jI=jI or"any"local IM=j.zap[jI]and{"zap","hold"}or{"hold","zap"}for IN,nZ in ipairs(IM)do if IN==2 and(IL or not(eZ.Parent and eZ.Enabled and(not wm or wm())))then break end
local n0 if nZ=="hold"then n0=wk(eZ)else n0=type(fireproximityprompt)=="function"and eZ.Parent~=nil and eZ.Enabled and pcall(fireproximityprompt,eZ)end
if n0 and aG(IK,1.2)then j.zap[jI]=(nZ=="zap")return true,nZ end end return false end local function wn(n1)local cJ=i0()
if not cJ or not cJ.Enabled then K("buy: nothing on the pad")return false end do local wo,wp=cH()if wo then j.cashFails=(j.cashFails or 0)+1
j.noCashUntil=H()+math.min(8*2^(j.cashFails-1),60)K(("not buying: have $%s, price %s"):format(aS(wo),wp==math.huge and"unreadable"or("$"..aS(wp))))
return false end end local n2=gj(cJ)if not n2 then K("buy: pad part missing")return false end j.lastBuyAt=H()
local IO,wq=am.seq,bw()local wr=aD()local IP=wr and(wr.HumanoidRootPart.Position-n2 .Position).Magnitude>12 dI(n2,cJ)
if IP then ao(0.4)end if not cJ.Enabled then K("buy aborted: pad emptied")return false end local e0=nS()if not n1 and e0 .state~="match"then
K("buy aborted: "..(e0 .text or"pad changed"))j.matchSince=nil return false end local n3=e0 .info and e0 .info.name or(e0 .state=="match"and am.name)or nil
local function IQ()return cJ.Enabled and al()==nil and(n1 or nS().state=="match")end local IR,IS=gD(cJ,function()
return al()~=nil or((not cJ.Enabled)and(n1 or am.seq==IO))end,IQ,cH()~=nil,"buy")if IR then aG(function()return al()~=nil end,0.8)
local gE=al()local ws=bw()j.holding,j.bought,j.cashFails,j.buyMiss=true,j.bought+1,0,0 j.matchSince=nil am.name,am.rar,am.at=nil,nil,H()
K(("BOUGHT %s%s via %s"):format(gE and ax(ab(gE))or(e0 .shown or"?"),(wq and ws)and(" for $"..aS(wq-ws))or"",IS))
if gE and n3 and ab(gE)~=ab(n3)then K(("note: picked up %s, not %s"):format(gE,n3))end return true end local jJ=ca()
if cH()then j.cashFails=j.cashFails+1 j.noCashUntil=H()+math.min(8*2^(j.cashFails-1),60)K(("BUY REFUSED: cash short - have $%s, price %s"):format(aS(bw()),(jJ and jJ.price)or"?"))
else j.buyMiss=(j.buyMiss or 0)+1 j.noCashUntil=H()+(j.buyMiss<=3 and 1 or 6)K(("buy did not go through (%s, try %d) - again in %ds"):format(jJ and jJ.price or"?",j.buyMiss,j.buyMiss<=3 and 1 or 6))
end return false end local function wt()local gF=al()if not gF then j.holding=false K("place: hands are empty")
return false end if not a3(gF)then K(("REFUSED TO WAX %s - it is not ticked"):format(ax(ab(gF))))return false
end for VC=1,y.PlaceTries do local cK=GV()if not cK then K("place: no free station")break end local n4=gj(cK)
if n4 then local wu=aD()local IT=wu and(wu.HumanoidRootPart.Position-n4 .Position).Magnitude>12 dI(n4,cK)if IT then ao(0.4)end
local wv=al()if not wv then j.holding=false K("place: hands emptied on the way")return false end if not a3(wv)then K("place: what I carry changed, not waxing it")return false end
if cK.Enabled then local IU,IV=gD(cK,function()return not cK.Enabled end,function()return cK.Enabled end,false,"place")
if IU then j.holding,j.placed,j.placeFails=false,j.placed+1,0 j.carryBlind,j.attrStale=H()+2.5,0 am.name,am.rar,am.at=nil,nil,H()
K(("WAXED %s #%d at %s via %s"):format(ax(ab(gF)),j.placed,cK.Parent.Parent.Name,IV))if E.placed then pcall(E.placed,gF)end
return true end end end ao(0.25)end j.placeFails=j.placeFails+1 if al()==nil then j.holding=false end K("PLACE FAILED ("..j.placeFails..")")
if j.placeFails>=2 then j.capHit,j.running,j.capAt=true,false,H()j.capMsg=("STOPPED: waxing %s failed twice with free stations (plate full at 100?)"):format(
tostring(al()))K(j.capMsg)end return false end function J.place()local IW=H()while j.alive and J.editing and H()-IW<25 do ao(0.2)end
if y.Teams and J.placeTeam()~=""then J.placing=true local IY=H()local IZ=J.current(nil,J.placeTeam())==J.placeTeam()
while j.alive and J.current(nil,J.placeTeam())~=J.placeTeam()and H()-IY<5 do ao(0.1)end if J.current(nil,J.placeTeam())==J.placeTeam()then
if not(IZ and aB.SAB_EARLYWAX~=false)then ao(0.3)end else K("wax team did not come on in time - placing anyway")
end end local I0,ww=pcall(wt)J.placing=false if not I0 then error(ww,0)end return ww end local function wx(wy)
return type(wy)=="string"and wy:lower():find("crate",1,true)~=nil end local I1={SABFarmGui=1,SABToggle=1,SABError=1}
local function n5(I2)local cL=I2 while cL do if I1[cL.Name]then return false end if cL:IsA("ScreenGui")then local I3,I4=pcall(function()return cL.Enabled end)
return(not I3)or I4~=false end if cL:IsA("GuiObject")and not cL.Visible then return false end cL=cL.Parent end
return false end local function jK(jL)local e1=""pcall(function()if jL:IsA("TextButton")then e1=jL.Text end end)
if not e1:find("%a")then for VD,jM in ipairs(jL:GetDescendants())do if(jM:IsA("TextLabel")or jM:IsA("TextButton"))and jM.Text:find("%a")then e1=jM.Text break end
end end if not e1:find("%a")then e1=jL.Name end return(e1:lower():gsub("[^%a]",""))end local function I5()local gG,gH
local wz=O:FindFirstChildOfClass("PlayerGui")if not wz then return nil,nil end for VE,gI in ipairs(wz:GetDescendants())do
if gI:IsA("GuiButton")and n5(gI)then local n6=jK(gI)if n6:sub(1,4)=="open"and not n6:find("shop",1,true)then gG=gG or gI end
if n6:sub(1,7)=="discard"then gH=gH or gI end end end if gG and gH then return gG,gH end if A.on then return gG,gH end
return nil,nil end local n7=(function()local I6,I7=pcall(function()return game:GetService("VirtualInputManager")end)return I6 and I7 or nil end)()
local function wA(cc,n8)local n9={}local function wB(I8)n9[#n9+1]=I8 end if j.tapWay then wB(j.tapWay)end for VF,wC in ipairs({"touch","conn","signal"})do
if wC~=j.tapWay then wB(wC)end end local function wD(I9,...)local I_,n_=pcall(getconnections,I9)if not(I_ and type(n_)=="table"and#n_>0)then return false end
local wE,Ja,Jb=false,{...},select("#",...)for VG,Jc in ipairs(n_)do if pcall(function()Jc:Fire(table.unpack(Ja,1,Jb))end)then wE=true end
end return wE end local function wF()local wG=Vector3 .new(0,0,0)pcall(function()local wH,wI=cc.AbsolutePosition,cc.AbsoluteSize
wG=Vector3 .new(wH.X+wI.X/2,wH.Y+wI.Y/2,0)end)local oa={Position=wG,Delta=Vector3 .new(0,0,0),KeyCode=Enum.KeyCode.Unknown}
pcall(function()oa.UserInputType=Enum.UserInputType.Touch end)pcall(function()oa.UserInputState=Enum.UserInputState.End end)
return oa end for VH,cd in ipairs(n9)do local gJ=false if cd=="conn"and type(getconnections)=="function"then if wD(cc.MouseButton1Click)then
gJ=true if aG(n8,1.5)then j.tapWay=cd return true,cd end end gJ=wD(cc.Activated,wF(),1)elseif cd=="signal"and type(firesignal)=="function"then
if pcall(firesignal,cc.MouseButton1Click)then if aG(n8,1.5)then j.tapWay=cd return true,cd end end gJ=pcall(firesignal,cc.Activated,wF(),1)
elseif cd=="touch"and n7 then gJ=pcall(function()local wJ,wK=cc.AbsolutePosition,cc.AbsoluteSize local wL=0 local wM=cc:FindFirstAncestorWhichIsA("ScreenGui")
local Jd,Je=pcall(function()return wM and wM.IgnoreGuiInset end)if not(Jd and Je)then pcall(function()wL=game:GetService("GuiService"):GetGuiInset().Y end)
end local wN,wO=wJ.X+wK.X/2,wJ.Y+wK.Y/2+wL n7:SendMouseButtonEvent(wN,wO,0,true,game,1)task.wait(0.06)n7:SendMouseButtonEvent(wN,wO,0,false,game,1)
end)end if gJ and aG(n8,1.5)then j.tapWay=cd return true,cd end end return false end A.NOT={LimitedSquishyPlaceHolder=1,Lever=1,WaxStations=1,RolledSquishyPlaceHolder=1,SquishyStack=1}
local function ob(wP)local gK=wP.Parent while gK and gK~=j.plot do if A.NOT[gK.Name]then return false end gK=gK.Parent
end local oc=(wP.ActionText or""):lower()if oc:find("roll",1,true)or oc:find("place",1,true)or oc:find("sell",1,true)then return false end
return true end local function wQ()if A.prompt and A.prompt.Parent and A.prompt.Enabled then return A.prompt end
if not j.plot then return nil end local wR=j.plot:FindFirstChild("CrateStand")local gL if wR then for VI,jN in ipairs(wR:GetDescendants())do
if jN:IsA("ProximityPrompt")and jN.Enabled and ob(jN)then gL=jN break end end end if not gL then for VJ,cM in ipairs(j.plot:GetDescendants())do
if cM:IsA("ProximityPrompt")and cM.Enabled and ob(cM)then local wS=cM:FindFirstAncestorWhichIsA("Model")local Jf=((cM.ActionText or"").." "..(cM.ObjectText or"").." "..cM.Name.." "..(wS and wS.Name or"")):lower()
if Jf:find("crate",1,true)then gL=cM break end end end end A.prompt=gL return gL end local function od()if A.on then return true end
local gM=wQ()if not gM then A.summonFails=A.summonFails+1 A.lastFail=H()K("crate: cannot find where to open "..A.title.." - open it once by hand")
return false end local wT=gj(gM)if wT then dI(wT,gM)end A.ours=true gD(gM,function()return A.on end)if aG(function()return A.on end,3)then
A.summonFails=0 return true end A.ours=false A.summonFails=A.summonFails+1 A.lastFail=H()K("crate: pressed "..iY(gM).." but no window came up")
return false end do local function Jg(wU)local e2=wU.Parent while e2 and e2:IsA("GuiObject")do local wV,wW=false,false
for VK,gN in ipairs(e2:GetDescendants())do if gN~=wU and gN:IsA("GuiButton")and jK(gN):sub(1,7)=="discard"then wV=true end
if gN:IsA("TextLabel")then local oe=gN.Text:lower()if oe:find("crate",1,true)or oe:find("can contain",1,true)or oe:find("cost",1,true)then wW=true end
end if wV and wW then return e2 end end e2=e2 .Parent end end function A.findWin()if A.win and A.win.Parent then return A.win end
local wX=O:FindFirstChildOfClass("PlayerGui")if not wX then return nil end for VL,jO in ipairs(wX:GetDescendants())do
if jO:IsA("GuiButton")and not jO:FindFirstAncestor("SABFarmGui")and jK(jO):sub(1,4)=="open"then local of=Jg(jO)
if of then A.win=of return of end end end end local function Jh(Ji)for VM,jP in ipairs(Ji:GetDescendants())do
if jP:IsA("GuiButton")then local wY,og=jK(jP),jP.Name:lower()if wY=="x"or wY=="close"or og=="x"or og:find("close",1,true)or og:find("exit",1,true)then return jP end
end end end A.onShow=function()A.win=nil A.findWin()end A.onGone=function(Jj)task.wait(Jj and 4 or 1.2)if A.on or A.waiting then return end
local jQ=A.findWin()if not jQ or not n5(jQ)then return end local wZ=Jh(jQ)if wZ and wA(wZ,function()return not n5(jQ)end)then return end
K("the crate window is still open - tap its X")end end local function e3(jR)if not od()then return false end local w0=H()-(A.openedAt or 0)
if w0<0.6 then ao(0.6-w0)end local oh=A.title local Jk,Jl=I5()local w1=jR and Jk or Jl if not w1 then A.lastFail=H()
j.crateFails=j.crateFails+1 K(("crate: no %s button found in %s"):format(jR and"Open"or"Discard",oh))return false
end local Jm=al()local Jn,VN=wA(w1,function()return(not A.on)or(al()~=nil and al()~=Jm)end)if not Jn then A.lastFail=H()
j.crateFails=j.crateFails+1 K("crate: could not press "..(jR and"Open"or"Discard").." (no working tap method)")
return false end j.crateFails=0 if jR then j.crates=j.crates+1 aG(function()return al()~=nil end,1.5)local w2=al()
K(("OPENED %s -> %s"):format(oh,w2 and ax(ab(w2))or"?"))else K("discarded "..oh.." (nothing ticked in it)")end
return true end A.calls={}function A.saw(Jo,...)local Jp=select("#",...)A.calls[#A.calls+1]={t=H(),m=Jo,n=Jp,args={...},data=A.data,
crate=A.data and A.data.name,title=A.title,rar=A.data and A.data.rarity}if#A.calls>12 then table.remove(A.calls,1)end
end function A.slot(a_,ce)local cN=type(a_)if(cN=="string"or cN=="number")and type(ce.data)=="table"then for w3,oi in pairs(ce.data)do
if oi==a_ and type(w3)=="string"and(type(oi)=="string"or type(oi)=="number")then return{__slot="f:"..w3}end end
end if cN=="string"then if ce.crate and a_==ce.crate then return{__slot="crate"}end if ce.title and a_==ce.title then return{__slot="title"}end
if ce.rar and a_==ce.rar then return{__slot="rarity"}end return a_ end if cN=="number"or cN=="boolean"or cN=="nil"then return a_ end
if cN=="table"then local w4={}for Jq,w5 in pairs(a_)do if type(w5)=="table"then return nil,"nested table"end local Jr,w6=A.slot(w5,ce)
if w6 then return nil,w6 end w4[Jq]=Jr end return w4 end local Js,Jt=pcall(function()return a_:IsA("Instance")end)
if Js and Jt then if a_==O then return{__slot="player"}end if j.plot and a_==j.plot then return{__slot="plot"}end
local jS=j.plot and j.plot:FindFirstChild("CrateStand")if jS and a_==jS then return{__slot="stand"}end if jS and a_.Parent==jS then return{__slot="model"}end
end return nil,"a value it cannot rebuild ("..cN..")"end function A.resolve(jT)if type(jT)~="table"then return jT end
local bx=jT.__slot if bx and bx:sub(1,2)=="f:"then return A.data and A.data[bx:sub(3)]end if bx=="crate"then return A.data and A.data.name end
if bx=="title"then return(A.data and A.data.title)or A.title end if bx=="rarity"then return A.data and A.data.rarity end
if bx=="player"then return O end if bx=="plot"then return j.plot end if bx=="stand"or bx=="model"then local oj=j.plot and j.plot:FindFirstChild("CrateStand")
if bx=="stand"or not oj then return oj end for VO,w7 in ipairs(oj:GetChildren())do if wx(w7 .Name)then return w7 end end
return nil end local w8={}for Ju,Jv in pairs(jT)do w8[Ju]=A.resolve(Jv)end return w8 end function A.classify(ol)
if A.directOff then return end local jU={}for VP,om in ipairs(A.calls)do if om.t<=ol+0.05 and ol-om.t<=6 then jU[#jU+1]=om end
end if#jU==0 then return end if not aG(function()return(A.heldAt or 0)>=ol-1 end,2.5)then return end local gO={}
for VQ,gP in ipairs(jU)do local w9={}for w_=1,gP.n do local Jw,xa=A.slot(gP.args[w_],gP)if xa then K("crate call has "..xa.." - keeping the button method")
return end w9[w_]=Jw end gO[#gO+1]={m=gP.m,n=gP.n,args=w9}end local oo=A.learned A.learned={seq=gO,mode=oo and oo.mode or nil}
ay.dirty=true if not oo then K(("learned how to open crates directly (%d call%s)"):format(#gO,#gO==1 and""or"s"))end
end function A.replay()local xb=A.learned local xc=ar:FindFirstChild("Remotes")local op=xc and xc:FindFirstChild("CrateAction")
if not(xb and op)then return false end local xd=table.unpack or unpack A.replaying=true for VR,gQ in ipairs(xb.seq)do
local oq={}for xe=1,gQ.n do oq[xe]=A.resolve(gQ.args[xe])end task.spawn(function()pcall(function()if gQ.m=="InvokeServer"then op:InvokeServer(xd(oq,1,gQ.n))
else op:FireServer(xd(oq,1,gQ.n))end end)end)task.wait(0.2)end A.replaying=false return true end function A.esc(Jx)return(Jx:gsub("[%%|;=,\n]",function(Jy)return("%%%02X"):format(Jy:byte())end))end
function A.enc(dL)local jV=type(dL)if jV=="string"then return"s"..A.esc(dL)end if jV=="number"then return"n"..tostring(dL)end
if jV=="boolean"then return dL and"b1"or"b0"end if jV=="nil"then return"z"end if dL.__slot then return"k"..dL.__slot end
local ot={}for Jz,JA in pairs(dL)do ot[#ot+1]=A.enc(Jz).."="..A.enc(JA)end return"t"..table.concat(ot,",")end
function A.dec(xf)local gR,gS=xf:sub(1,1),xf:sub(2)local function JB(JC)return(JC:gsub("%%(%x%x)",function(JD)return string.char(tonumber(JD,16))end))end
if gR=="s"then return JB(gS)end if gR=="n"then return tonumber(gS)end if gR=="b"then return gS=="1"end if gR=="k"then return{__slot=gS}end
if gR=="t"then local xg={}for JE in gS:gmatch("[^,]+")do local xh,JF=JE:match("^(.-)=(.*)$")if xh then local xi=A.dec(xh)
if xi~=nil then xg[xi]=A.dec(JF)end end end return xg end return nil end function A.goneOrNew(JG)return function()
if not A.waiting then return true end local xj=al()return xj~=nil and xj~=JG end end function A.near()local xk=ar:FindFirstChild("Remotes")
local ou=xk and xk:FindFirstChild("CrateAction")local jW=aD()local ov=j.plot and j.plot:FindFirstChild("CrateStand")
local ow=ov and ov:FindFirstChild("Spot")if not(ou and jW and ow)then K(("crate: cannot open %s right now (%s)"):format(tostring(A.title),
not ou and"no CrateAction remote"or not jW and"no character (respawning?)"or"no crate stand"))return false,"no crate stand or remote"
end local ox=jW.HumanoidRootPart local jX=ox.CFrame local xl,oy=A.title,"no answer"local JH=al()local xm=ov:FindFirstChild("Holder")
local function xn()if not xm then return A.waiting or A.on end for VS,JI in ipairs(xm:GetChildren())do if JI:IsA("Model")then return true end end
return false end for JJ=1,3 do if not(A.waiting or A.on)or not xn()then A.waiting,A.on,A.quietUntil=false,false,H()+4
return true,"already gone"end if(ox.Position-ow.Position).Magnitude>8 then dI(ow,A.prompt)end ao(0.12+0.15*JJ)
local bP={}A.replaying=true task.spawn(function()bP.ok,bP.v=pcall(function()return ou:InvokeServer("open")end)
bP.done=true end)aG(function()return bP.done end,6)A.replaying=false local dM=bP.v if bP.done and bP.ok and type(dM)=="table"and dM.ok then
j.crates,A.fails,A.nearFails=j.crates+1,0,0 A.waiting,A.on,A.quietUntil=false,false,H()+4 K(("OPENED %s -> %s (no window)"):format(xl,dM.prize and ax(ab(tostring(dM.prize)))or"?"))
aG(function()local xo=al()return xo~=nil and xo~=JH end,1.5)if(ox.Position-jX.Position).Magnitude>8 then pcall(function()a5(jW,jX.Position,jX.Position+jX.LookVector)end)end
return true,"opened"end oy=(bP.done and bP.ok and type(dM)=="table")and tostring(dM.reason or"refused, no reason given")
or(bP.done and("error: "..tostring(dM))or"no answer in 6s")ao(0.3)if not xn()then A.waiting,A.on,A.quietUntil=false,false,H()+4
return true,"already gone"end end A.nearFails=(A.nearFails or 0)+1 K(("crate: the server would not open %s next to the stand (%s)"):format(xl,oy))
return false,oy end A.GIVEUP=600 function A.drop()local xp=ar:FindFirstChild("Remotes")local xq=xp and xp:FindFirstChild("CrateAction")
local xr=j.plot and j.plot:FindFirstChild("CrateStand")local oz=xr and xr:FindFirstChild("Spot")local xs=aD()
if oz and xs and(xs.HumanoidRootPart.Position-oz.Position).Magnitude>8 then dI(oz,A.prompt)ao(0.3)end local oA,cf=false,nil
if xq then oA,cf=pcall(function()return xq:InvokeServer("discard")end)end K(("DISCARDED %s after %d min of failed opens (%s)"):format(tostring(A.title),math.floor(A.GIVEUP/60),(oA and type(cf)=="table"and cf.ok)and"done"or("answer: "..tostring(type(cf)=="table"and(cf.reason or cf.ok)or cf))))
A.waiting,A.on,A.quietUntil=false,false,H()+4 A.summonFails,A.nearFails,A.lastFail,A.at,A.prompt=0,0,0,nil,nil
if not(oA and type(cf)=="table"and cf.ok)then e3(false)end end function A.smart()local oB=A.title if(A.nearFails or 0)<3 then
local JK=A.near()if JK then return true end if A.nearFails>=3 then K("opening next to the stand failed 3 times - trying the older ways")end
end local dN=A.learned if dN then local oC=al()if A.on then A.replay()if aG(A.goneOrNew(oC),3.5)then j.crates=j.crates+1
K("OPENED "..oB.." (direct)")return true end else if dN.mode~="window"then A.replay()if aG(A.goneOrNew(oC),3.5)then
j.crates,A.fails=j.crates+1,0 if dN.mode~="direct"then dN.mode,ay.dirty="direct",true K("crates now open directly - the window never comes up")
end K("OPENED "..oB.." (direct, no window)")return true end end if od()then A.replay()if aG(A.goneOrNew(oC),3.5)then
j.crates,A.fails=j.crates+1,0 if dN.mode~="window"then dN.mode,ay.dirty="window",true K("crates need their window up first - it shows briefly")
end K("OPENED "..oB.." (direct, window up)")return true end end end A.fails=(A.fails or 0)+1 A.lastBad,A.learned,ay.dirty=dN,nil,true
if A.fails>=3 then A.directOff=true K("direct crate opening failed 3 times - using the button for now")else K("the learned crate call did not work - back to pressing Open")
end end return e3(true)end function M.snap()return{rules=O:GetAttribute("AutoRollRules"),stop=O:GetAttribute("AutoRollStop"),
on=O:GetAttribute("AutoRollOn"),main=O:GetAttribute("AutoRoll")}end M.cache={}function M.watchCache()M.cache=M.snap()
for JL,xt in pairs({rules="AutoRollRules",stop="AutoRollStop",on="AutoRollOn",main="AutoRoll"})do aA(O:GetAttributeChangedSignal(xt):Connect(function()M.cache[JL]=O:GetAttribute(xt)end))
end end function M.isOn()return O:GetAttribute("AutoRollOn")==true end function M.saw(JM,...)local jY=M.cache
local JN={m=JM,n=select("#",...),args={...},before={rules=jY.rules,stop=jY.stop,on=jY.on,main=jY.main}}task.delay(1.5,function()
if j.alive then pcall(M.learnOne,JN)end end)end function M.learnOne(gT)local aX,gU=M.snap(),gT.before local jZ=(aX.rules~=gU.rules)or(aX.stop~=gU.stop)
local xu=(aX.on~=gU.on)or(aX.main~=gU.main)if not jZ and not xu then return end local xv={}for xw=1,gT.n do local bh=gT.args[xw]
local dO=type(bh)if dO=="string"and bh~=""and bh==aX.rules then bh={__slot="rules"}elseif dO=="string"and bh~=""and jZ and bh==aX.stop and aX.stop~=gU.stop then bh={__slot="stop"}
elseif dO=="table"then local xx={}for JO,e4 in pairs(bh)do if type(e4)=="table"or(type(e4)=="userdata")then M.msg="Auto Roll sends something I cannot repeat"return
end xx[JO]=(type(e4)=="string"and e4~=""and e4==aX.rules)and{__slot="rules"}or e4 end bh=xx elseif dO~="string"and dO~="number"and dO~="boolean"and dO~="nil"then
if bh==O then bh={__slot="player"}else M.msg="Auto Roll sends something I cannot repeat"return end end xv[xw]=bh
end local e5={m=gT.m,n=gT.n,args=xv}if jZ then local oD=false for JP=1,e5 .n do local gV=e5 .args[JP]if type(gV)=="table"and gV.__slot=="rules"then oD=true end
if type(gV)=="table"and not gV.__slot then for VT,xy in pairs(gV)do if type(xy)=="table"and xy.__slot=="rules"then oD=true end end
end end if oD then M.rec.rules={e5}else table.insert(M.rec.rules,e5)if#M.rec.rules>60 then table.remove(M.rec.rules,1)end
end end if xu then if aX.on==true then M.rec.on=e5 else M.rec.off=e5 end y.AutoRoll=(aX.on==true)end if aX.rules and aX.rules~=""then y.ARrules,y.ARstop=aX.rules,aX.stop or""end
ay.dirty=true M.msg=""K(("learned an Auto Roll %s message"):format(jZ and"choices"or(aX.on and"on"or"off")))end
function M.resolve(e6)if type(e6)~="table"then return e6 end if e6 .__slot=="rules"then return y.ARrules~=""and y.ARrules or O:GetAttribute("AutoRollRules")end
if e6 .__slot=="stop"then return y.ARstop~=""and y.ARstop or O:GetAttribute("AutoRollStop")end if e6 .__slot=="player"then return O end
local xz={}for JQ,JR in pairs(e6)do xz[JQ]=M.resolve(JR)end return xz end function M.replay(xA,JS)local xC=table.unpack or unpack
for VU,gW in ipairs(JS)do local oE={}for xD=1,gW.n do oE[xD]=M.resolve(gW.args[xD])end M.replaying=true pcall(function()
if gW.m=="InvokeServer"then task.spawn(function()pcall(function()xA:InvokeServer(xC(oE,1,gW.n))end)end)else xA:FireServer(xC(oE,1,gW.n))end
end)M.replaying=false task.wait(0.25)end end function M.apply(xE,JT)if M.busy or not j.alive then return end M.busy=true
pcall(function()local xF=ar:FindFirstChild("Remotes")local oF=xF and xF:FindFirstChild("AutoRollAction")if not oF then M.msg="this game has no AutoRollAction"return end
local cO=y.AutoRoll if cO and y.ARrules~=""and O:GetAttribute("AutoRollRules")~=y.ARrules then if#M.rec.rules==0 then
M.msg="pick your Auto Roll choices once in the game's menu so I can learn them"K(M.msg)else M.replay(oF,M.rec.rules)
if aG(function()return O:GetAttribute("AutoRollRules")==y.ARrules end,4)then K("Auto Roll choices put back")else
M.msg="Auto Roll choices did not come out the same - set them in the game, then SAVE"K(M.msg)end end end if cO==M.isOn()or(not cO and not JT)then return end
local j0=cO and M.rec.on or M.rec.off if not j0 then local gX=cO and M.rec.off or M.rec.on local xG=gX~=nil for JU=1,gX and gX.n or 0 do
if type(gX.args[JU])=="boolean"then xG=false end end if xG then j0=gX end end if not j0 then M.msg=("switch Auto Roll %s once in the game's menu so I can learn it"):format(cO and"on"or"off")
K(M.msg)return end M.replay(oF,{j0})if aG(function()return M.isOn()==cO end,4)then M.msg=""K(("Auto Roll switched %s%s"):format(cO and"ON"or"OFF",xE and(" ("..xE..")")or""))
else M.msg="Auto Roll did not switch - do it once in the game so I can relearn it"K(M.msg)end end)M.busy=false
end D.HS=game:GetService("HttpService")D.uid=(function()local JV,JW=pcall(function()return O.UserId end)return JV and JW or 0 end)()
D.buyMsg,D.wishMsg,D.wishN="","",0 function D.info()if D.I then return D.I end local JX,oG=pcall(function()return require(ar:WaitForChild("Modules",5):WaitForChild("PetInfo",5))end)
if JX and type(oG)=="table"and type(oG.Pets)=="table"then D.I=oG end return D.I end function D.order()if D.list then return D.list end
local cP=D.info()if not cP then return{}end local dP={}if type(cP.Order)=="table"and#cP.Order>0 then for VV,xH in ipairs(cP.Order)do if cP.Pets[xH]then dP[#dP+1]=xH end end
else for JY in pairs(cP.Pets)do dP[#dP+1]=JY end table.sort(dP,function(JZ,J0)return(cP.Pets[JZ].price or 0)<(cP.Pets[J0].price or 0)end)
end D.list=dP return dP end function D.nice(xI,oH)local xJ=D.info()local xK=xJ and xJ.Pets[xI]return((oH and oH~="")and(oH.." ")or"")..(xK and xK.displayName or tostring(xI))
end function D.data()local j1=O:GetAttribute("PetsData")if type(j1)~="string"then return nil end if j1==D.rawD then return D.lastD end
local J1,gY=pcall(function()return D.HS:JSONDecode(j1)end)gY=(J1 and type(gY)=="table")and gY or nil D.rawD,D.lastD=j1,gY
return gY end function D.pen()return ar:FindFirstChild("PetMeadowSpawns")end function D.srv()return aw:GetServerTimeNow()end
function D.money()local oI=O:FindFirstChild("MoneyValue")if oI and type(oI.Value)=="number"then return oI.Value end
return bw()or 0 end function D.wishes()local xL=D.pen()local xM=xL and xL:GetAttribute("Wishes")local oJ,xN={},D.srv()
if type(xM)~="string"then return oJ end local J2,xO=pcall(function()return D.HS:JSONDecode(xM)end)if J2 and type(xO)=="table"then
for J3,oK in pairs(xO)do if type(oK)=="number"and oK>xN then oJ[J3]=oK-xN end end end return oJ end function D.call(...)
local xP=ar:FindFirstChild("Remotes")local xQ=xP and xP:FindFirstChild("PetRequest")if not xQ then return nil end
local xR=table.pack(...)local dQ={}task.spawn(function()dQ.ok,dQ.v=pcall(function()return xQ:InvokeServer(table.unpack(xR,1,xR.n))end)
dQ.done=true end)local J4=H()while not dQ.done and H()-J4<6 do task.wait(0.05)end if dQ.done and dQ.ok then return dQ.v end
return nil end function D.want(J5)return y.Pets[J5]end function D.closeNaming(oL)local xT=pcall(function()local xS=O:FindFirstChild("PlayerScripts")
local J6=xS and xS:FindFirstChild("Naming",true)require(J6).close()end)ao(0.5)if oL.Visible then pcall(function()local xU=oL:FindFirstChild("NameBox",true)if xU then xU:ReleaseFocus()end end)
oL.Visible=false xT=false end return xT end function D.skipNaming()D.namingUntil=H()+10 if D.namingOn then return end
D.namingOn=true task.spawn(function()while j.alive and H()<D.namingUntil do local xV=O:FindFirstChildOfClass("PlayerGui")
local xW=xV and xV:FindFirstChild("MainGui")local j2=xW and xW:FindFirstChild("PetNameGui")if j2 and j2 .Visible then
ao(0.4)if j2 .Visible then D.namingShut=(D.namingShut or 0)+1 pcall(D.closeNaming,j2)break end end ao(0.25)end
D.namingOn=false end)end function D.buyTick()if not y.PetBuy then D.buyMsg="auto adopt is off"return end local oM,xX,j3=D.info(),D.pen(),D.data()
if not(oM and xX and j3)then D.buyMsg="pet data not loaded yet"return end D.tryAt=D.tryAt or{}local gZ,oN=#(j3 .pets or{}),tonumber(j3 .maxOwned)or 60
local J7,xY,g0=D.srv(),{},nil for VW,by in ipairs(xX:GetChildren())do xY[by.Name]=true local dR,j4=by:GetAttribute("Pet"),by:GetAttribute("Variant")or""
local oO=dR and D.want(dR)if oO and oO.b and oM.Pets[dR]and(not oO.g or j4=="Big")and F.wantMore(dR,j4,j3)and not by:GetAttribute("A_"..D.uid)
and(tonumber(by:GetAttribute("ExpiresAt"))or 0)>J7+1 and H()>=(D.tryAt[by.Name]or 0)then local g1,xZ=D.nice(dR,j4),oM.Pets[dR].price or 0
if gZ>=oN then g0=("%s is in the pen, but you have %d/%d pets"):format(g1,gZ,oN)D.tryAt[by.Name]=H()+15 elseif D.money()<xZ then
g0=("%s is in the pen - need $%s"):format(g1,aS(xZ))D.tryAt[by.Name]=H()+5 else D.tryAt[by.Name]=H()+8 local cQ=D.call("adopt",by.Name)
if type(cQ)=="table"and cQ.ok then gZ=gZ+1 D.buys=(D.buys or 0)+1 D.recent=D.recent or{}local J8=type(cQ.pet)=="table"and cQ.pet or{}
table.insert(D.recent,{id=tostring(J8 .id or("?"..H())),name=dR,variant=j4,at=H()})if#D.recent>30 then table.remove(D.recent,1)end
K("ADOPTED "..g1)D.skipNaming()g0="adopted "..g1 else local x0=type(cQ)=="table"and tostring(cQ.reason or"no reason given")or"no answer"
K(("adopt %s failed: %s"):format(g1,x0))g0="adopt failed: "..x0 if type(cQ)=="table"and cQ.bagFull then D.tryAt[by.Name]=H()+60 end
end end end end for x1 in pairs(D.tryAt)do if not xY[x1]then D.tryAt[x1]=nil end end D.buyMsg=g0 or("watching the pen (%d/%d pets)"):format(gZ,oN)
end function D.stacks()local x2=D.pen()local J9=x2 and x2:GetAttribute("WishStacks")local J_,x3=pcall(function()return D.HS:JSONDecode(J9)end)
return(J_ and type(x3)=="table")and x3 or{}end function D.stackTick(Ka,Kb)local j5=D.info()local x4=(type(j5 .Wish)=="table"and tonumber(j5 .Wish.maxStacks))or 1
if x4<=1 then return end local Kc=D.stacks()D.stackTry=D.stackTry or{}for VX,bz in ipairs(D.order())do local x5=D.want(bz)
local j6=tonumber(Kc[bz])or 1 if x5 and x5 .w and Ka[bz]and j6<x4 and F.wantMore(bz,"",Kb)and H()>=(D.stackTry[bz]or 0)then
local Kd,j7=pcall(j5 .wishPrice,bz,j6+1)j7=Kd and tonumber(j7)or((j5 .Pets[bz].price or 0)*2*3^j6)D.stackTry[bz]=H()+5
if j7<=D.money()*0.01 then local x6=D.call("wish",bz)if type(x6)=="table"and x6 .ok then D.wishN=D.wishN+1 K(("WISH x%d on %s ($%s)"):format(j6+1,D.nice(bz),aS(j7)))
else D.stackTry[bz]=H()+60 end return end end end end function D.wishTick()if not y.PetWish then D.wishMsg="auto wish is off"return end
local j8=D.info()if not(j8 and D.pen())then D.wishMsg="pet data not loaded yet"return end D.wishTry,D.wishWhy=D.wishTry or{},D.wishWhy or{}
local cR,oP,cS=D.wishes(),0,nil local Ke=(type(j8 .Wish)=="table"and j8 .Wish.cashShare)or 2 local x7=D.data()
for VY,a6 in ipairs(D.order())do local x8=D.want(a6)if x8 and x8 .w and F.wantMore(a6,"",x7)then oP=oP+1 if not cR[a6]and H()>=(D.wishTry[a6]or 0)then
local oQ=tonumber(O:GetAttribute("PetWishCredits"))or 0 local oR=math.floor((j8 .Pets[a6].price or 0)*Ke)if oQ<=0 and D.money()<oR then
D.wishTry[a6]=H()+10 cS=("need $%s to wish for %s"):format(aS(oR),D.nice(a6))D.wishWhy[a6]=cS else D.wishTry[a6]=H()+3
local Kf=oQ>0 and"wishCredit"or"wish"local j9=D.call(Kf,a6)if type(j9)=="table"and j9 .ok then D.wishN,D.wishWhy[a6]=D.wishN+1,nil
K(("WISHED for %s (%s)"):format(D.nice(a6),oQ>0 and"free wish"or("$"..aS(oR))))else local oS=type(j9)=="table"and tostring(j9 .reason or"no reason given")or"no answer"
if oS:lower():find("already",1,true)then D.wishTry[a6]=H()+2 else K(("wish %s failed: %s"):format(D.nice(a6),oS))cS="wish failed: "..oS end
end end end end end pcall(D.stackTick,cR,x7)if not cS then for VZ,j_ in ipairs(D.order())do local x9=D.want(j_)
if x9 and x9 .w and not cR[j_]and D.wishWhy[j_]then cS=D.wishWhy[j_]break end end end if not cS then local e7={}
for V0,g2 in ipairs(D.order())do local x_=D.want(g2)local ya=tonumber(D.stacks()[g2])or 1 if x_ and x_.w and cR[g2]then e7[#e7+1]=("%s%s %dm"):format(D.nice(g2),ya>1 and(" x"..ya)or"",math.ceil(cR[g2]/60))end
end local ka for V1,kb in ipairs(D.order())do local yb=D.want(kb)if yb and yb.w and cR[kb]and(not ka or cR[kb]<ka)then ka=cR[kb]end
end cS=oP==0 and"no pet has WISH ticked"or(#e7==0 and"running: none yet")or(#e7<=3 and("running: "..table.concat(e7,", ")))
or("%d running, the next one ends in %dm"):format(#e7,math.ceil((ka or 0)/60))end D.wishMsg=cS end J.switches,J.glazed,J.finished=0,0,0
J.done,J.doneN,J.later={},0,{}function J.teams()local oT=D.data()return(oT and oT.teams)or{},oT end function J.current(e8,yc)
e8=e8 or D.data()if not e8 then return""end local oU local yd={}for V2,Kg in ipairs(e8 .equipped or{})do yd[tostring(Kg)]=true end
for V3,kc in ipairs(e8 .teams or{})do local ye=kc.pets or{}local oV=#ye==#(e8 .equipped or{})if oV then for V4,Kh in ipairs(ye)do if not yd[tostring(Kh)]then oV=false break end end end
if oV then if yc==nil or kc.name==yc then return kc.name end oU=oU or kc.name end end return oU or""end function J.equip(kd)
local Ki,Kj=J.teams()local oW for Kk,Kl in ipairs(Ki)do if Kl.name==kd then oW=Kk break end end if not oW then J.msg="no saved team called "..tostring(kd)return false end
if J.current(Kj,kd)==kd then return true end for V5=1,4 do local yf=D.call("teamEquip",oW)if type(yf)=="table"and yf.ok then
J.switches=J.switches+1 return true end task.wait(0.4)end return false end function J.left(Km)local yg=Km:FindFirstChild("SquishyPlaceHolder")
local yh=yg and yg:FindFirstChild("TimerGui")local yi=yh and yh:FindFirstChildWhichIsA("TextLabel",true)local oX=yi and yi.Text
if type(oX)~="string"or oX:find("-",1,true)then return nil end local oY,yj,yk=oX:match("^%s*(%d+):(%d+):?(%d*)%s*$")
if not oY then return nil end local yl=yk~=""and(tonumber(oY)*3600+tonumber(yj)*60+tonumber(yk))or(tonumber(oY)*60+tonumber(yj))
return yl>0 and yl or nil end function J.waxes()local g3={}local ym=j.plot and j.plot:FindFirstChild("WaxStations")
if not ym then return g3 end local yn=D.srv()for V6,bQ in ipairs(ym:GetChildren())do local oZ=tonumber(bQ:GetAttribute("PourEnd"))
local yo=bQ:GetAttribute("PourOwner")if bQ:GetAttribute("HasSquishy")and bQ:GetAttribute("PourId")and(yo==nil or yo==D.uid)then
local o0=J.left(bQ)local yp=o0 and(yn+o0)or((oZ and oZ>yn)and oZ or nil)if yp then local yq,yr=bQ:FindFirstChild("SquishyPlaceHolder"),"?"
if yq then for V7,ys in ipairs(yq:GetChildren())do if ys:IsA("Model")then yr=ys.Name break end end end local Kn=tostring(bQ:GetAttribute("Helpers")or"")
local o1=0 for V8 in Kn:gmatch("%d+")do o1=o1+1 end g3[#g3+1]={st=bQ,ends=yp,sure=o0~=nil,id=bQ:GetAttribute("PourId"),name=yr,helps=o1,
long=bQ:GetAttribute("PourLong")==true}end end end table.sort(g3,function(Ko,Kp)return Ko.ends<Kp.ends end)return g3
end function J.glazeCount()local yt=ar:FindFirstChild("Remotes")local yu=yt and yt:FindFirstChild("EditStack")
if not yu then return nil end local Kq,g4=pcall(function()return yu:InvokeServer("State",nil)end)if not(Kq and type(g4)=="table"and type(g4 .state)=="table")then return nil end
local o2,o3=0,{}for V9,ke in ipairs(g4 .state.entries or{})do if ke.glaze and ke.glaze~=""then o2=o2+1 o3[ke.glaze]=(o3[ke.glaze]or 0)+1 end
end return o2,o3,#(g4 .state.entries or{}),g4 .state.capacity end function J.finishedOne(kf,g5)J.finished=J.finished+1
task.wait(6)local g6,Kr,yv,Ks=J.glazeCount()if g5 and J.gSeen and J.gSeen>g5 then g5=J.gSeen end if g6 then J.gSeen=g6 end
if g6 and g5 and g6>g5 then J.glazed=J.glazed+1 local o4={}for Kt,Ku in pairs(Kr)do o4[#o4+1]=Kt.." "..Ku end
K(("GLAZED! %s on station %s finished glazed (%s glazed now: %s)"):format(ax(ab(kf.name)),kf.st.Name,g6,table.concat(o4,", ")))
else K(("wax done on station %s: %s, no glaze%s"):format(kf.st.Name,ax(ab(kf.name)),yv and(" (stack "..yv.."/"..tostring(Ks)..")")or""))
end end function J.tail()return tonumber(aB.SAB_GLAZETAIL)or 7 end function J.placeTeam()if aB.SAB_GLAZEPLACE==true and y.TeamGlaze~=""then return y.TeamGlaze end
return y.TeamWax end function J.lead()local yw=aB.SAB_GLAZELEAD if yw==false then return y.GlazeLead end return math.min(y.GlazeLead,tonumber(yw)or 4)
end function J.tick()J.list=J.waxes()if J.editing and H()-(J.editingSince or H())>120 then J.editing=false end
if J.editing then J.msg="rebuilding teams..."return end if not y.Teams then J.want,J.msg="","auto teams is off"return end
local dS=D.srv()local ba=J.glazeFor if ba then local g7=ba.st local yx=g7 .Parent and g7:GetAttribute("HasSquishy")and g7:GetAttribute("PourId")==ba.id
local yy=yx and J.left(g7)if yy then ba.ends=dS+yy end if not yx then J.glazeFor,J.afterUntil=nil,H()+J.tail()
if not J.done[ba.id or"?"]then J.done[ba.id or"?"],J.doneN=true,J.doneN+1 if J.doneN>400 then J.done,J.doneN={[ba.id or"?"]=true},1 end
local Kv=ba.before task.spawn(function()pcall(J.finishedOne,ba,Kv)end)end elseif ba.ends-dS>J.lead()*3+60 or dS>ba.ends+90 then
J.glazeFor,J.afterUntil=nil,H()+1.5 J.later[ba.id or"?"]=H()+120 K(("station %s is not finishing yet (%s left) - glaze team off again"):format(g7 .Name,J.clock(ba.ends-dS)))
end end if y.TeamGlaze~=""and aB.SAB_GLAZEANY~=false then local g8={}for V_,yz in ipairs(J.list)do g8[yz.id or"?"]=yz.st end
for kg,kh in pairs(J.running or{})do if not g8[kg]and kh.Parent and kh:GetAttribute("PourId")==kg then g8[kg]=kh
elseif not g8[kg]and kh.Parent then J.afterUntil=math.max(J.afterUntil or 0,H()+J.tail())end end J.running=g8
end if y.TeamGlaze~=""and not J.glazeFor then local Kw=J.speedRatio(y.TeamGlaze)for Wa,dT in ipairs(J.list)do
if dT.sure and(dT.ends-dS)*Kw[dT.long and 2 or 1]<=J.lead()and H()>=(J.later[dT.id or"?"]or 0)and not J.done[dT.id or"?"]then
J.glazeFor=dT task.spawn(function()dT.before=J.glazeCount()end)break end end end local aY,g9="",""local e9=y.SnapGlaze~=false and E.snapAt and(E.snapAt-dS)
if e9 and e9<-8 then E.snapAt,e9=nil,nil end if y.TeamGlaze~=""and e9 and e9<=20 then aY,g9=y.TeamGlaze,(" - the admin snap finishes every wax in %ds"):format(math.max(0,math.floor(e9)))
elseif y.TeamGlaze~=""and(J.glazeFor or H()<(J.afterUntil or 0))then aY,g9=y.TeamGlaze,J.glazeFor and(" - station "..J.glazeFor.st.Name.." finishes soon")or""
elseif J.placeTeam()~=""and(J.placing or J.aboutToPlace())then aY,g9=J.placeTeam()," - placing a butter"elseif y.TeamFull~=""and J.allBusy()then
aY,g9=y.TeamFull," - every station is busy"else aY=y.TeamNormal end J.want=aY local g_=J.current(nil,aY~=""and aY or nil)
J.cur=g_ if aY~=""and g_~=aY and H()>=(J.nextTry or 0)then J.nextTry=H()+1.1 if J.equip(aY)then K("team: "..aY..g9)
else J.nextTry=H()+3 end end local o5=J.list[1]J.msg=("on: %s%s | next wax done %s"):format(g_~=""and g_ or"(not a saved team)",(aY~=""and aY~=g_)and(" -> "..aY)or"",
o5 and("in "..J.clock(o5 .ends-dS).." (st "..o5 .st.Name..")")or"- none running")end function J.clock(cT)cT=math.max(0,math.floor(cT))
if cT>=3600 then return("%d:%02d:%02d"):format(math.floor(cT/3600),math.floor((cT%3600)/60),cT%60)end return("%d:%02d"):format(math.floor(cT/60),cT%60)
end function J.allBusy()local Kx,Ky=gk()return Ky>0 and Kx==0 end function J.aboutToPlace()if not j.running then return false end
local dU=al()if not dU and j.matchSince and aB.SAB_EARLYWAX~=false then local yA=ca()dU=yA and yA.name or nil
end if not(dU and a3(dU))then return false end if(y.NoWax and not E.isLimited(dU)and not(type(y.WaxOk)=="table"and y.WaxOk[ab(dU)]))or(E.isLimited(dU)and not E.limitedHere())then return false end
local Kz=gk()return Kz>0 end function J.mult(yB,KA,yC)return{(1+yB)*(1+yC),(1+yB+KA)*(1+yC)}end function J.speedNow()
local function o6(KB)return tonumber(O:GetAttribute(KB))or 0 end return J.mult(o6("PetWaxSpeed"),o6("PetLongWax"),o6("PetSocialWax"))
end function J.speedOf(KC)local KD,yD=J.teams()if not yD then return nil end for Wb,yE in ipairs(KD)do if yE.name==KC then
local o7={}for Wc,KE in ipairs(yE.pets or{})do for Wd,yF in ipairs(yD.pets or{})do if tostring(yF.id)==tostring(KE)then o7[#o7+1]=yF break end end
end local yG=F.caps()local yH,KF=F.stats(o7)return J.mult(math.min(yH.waxSpeed or 0,yG.waxSpeed or 0.25),math.min(yH.longWax or 0,yG.longWax or 0.3),KF.socialWax or 0)
end end return nil end function J.speedRatio(KG)local yI,o8=J.speedNow(),J.speedOf(KG)if not o8 then return{1,1}end
return{yI[1]/o8[1],yI[2]/o8[2]}end function J.glazeSoon()return y.Teams and y.TeamGlaze~=""and(J.glazeFor~=nil or H()<(J.afterUntil or 0))
end F.CAPS={income=0.5,price=0.25,waxSpeed=0.25,offline=1,luck=3,waxStirPerMinute=30,cratePulls=4,glaze=0.25,glazeUp=0.5,headStart=0.4,cashGiftPerMinute=9,newFind=2,longWax=0.3}
F.ROUND={luck=true,luckyPull=true,crate=true,waxStir=true,socialLuck=true,cashGift=true}F.buildMsg,F.fuseMsg,F.fused,F.builds="","",0,0
function F.needFor(KH)local o9=D.info()if o9 and type(o9 .fuseNeed)=="function"then local KI,o_=pcall(o9 .fuseNeed,O,KH or"")
if KI and tonumber(o_)and tonumber(o_)>=2 then return tonumber(o_)end end if O:GetAttribute("FusePass")==true or O:GetAttribute("FusePass4")==true then return 3 end
if O:GetAttribute("FusePass5")==true then return 5 end return 7 end function F.need()return F.needFor("")end function F.unit(yJ)
if yJ=="Huge"then return F.needFor("")*F.needFor("Big")end if yJ=="Big"then return F.needFor("")end return 1 end
function F.nextOf(yK)return(yK==""and"Big")or(yK=="Big"and"Huge")or nil end F.HCAPS={income=0.6,price=0.3,waxSpeed=0.3,offline=1.25,luck=4,waxStirPerMinute=36,cratePulls=3,glaze=0.3,
glazeUp=0.6,headStart=0.5,cashGiftPerMinute=11,newFind=2.5,longWax=0.4,rollSpeed=0.5}F.CAPKEY={luckyPull="luck",waxStir="waxStirPerMinute",cashGift="cashGiftPerMinute",crate="cratePulls"}
function F.hcaps()local pa=D.info()return(pa and type(pa.HugeCaps)=="table")and pa.HugeCaps or F.HCAPS end function F.cosmic()local pb=D.info()return(pb and type(pb.CosmicCaps)=="table")and pb.CosmicCaps or{StarWhale=0.1}end
function F.slots()local yL=D.data()return tonumber(yL and yL.slots)or(3+(tonumber(O:GetAttribute("PetEquipBought"))or 0))
end function F.caps()local pc=D.info()return(pc and type(pc.Caps)=="table")and pc.Caps or F.CAPS end function F.value(yM,dV)
local ki=D.info()local dW=ki and ki.Pets[yM]if not(dW and type(dW.boost)=="table")then return nil end local dX
if type(ki.boostValue)=="function"then local KJ,KK=pcall(ki.boostValue,yM,(dV~=""and dV)or nil)dX=KJ and tonumber(KK)or nil
end if not dX then local ha=dW.boost.value or 0 dX=ha if dV=="Big"or dV=="Huge"then local yN=ha*(dV=="Huge"and 1.75 or 1.5)
dX=F.ROUND[dW.boost.kind]and math.max(ha+(dV=="Huge"and 2 or 1),math.floor(yN+0.5))or yN if dV=="Huge"and F.ROUND[dW.boost.kind]then dX=math.max(dX,math.max(ha+1,math.floor(ha*1.5+0.5))+1)end
end end return dW.boost.kind,dX,dW.boost.every end function F.stats(KL)local dY,pd,yO,hb={},{},{},{}local KM=F.cosmic()
for We,e_ in ipairs(KL)do local aL,hc,yP=F.value(e_.name,e_.variant or"")if aL then if e_.variant=="Huge"then yO[F.CAPKEY[aL]or aL]=true end
if aL:sub(1,6)=="social"then pd[aL]=math.max(pd[aL]or 0,hc)elseif aL=="waxStir"or aL=="cashGift"then dY[aL]=(dY[aL]or 0)+hc*60/(yP or 60)
elseif aL=="luckyPull"then dY.luckyPull=(dY.luckyPull or 0)+hc/(yP or 10)else dY[aL]=(dY[aL]or 0)+hc if KM[e_.name]then hb[aL]=hb[aL]or{}hb[aL][e_.name]=(hb[aL][e_.name]or 0)+hc end
end end end return dY,pd,yO,hb end function F.glazeGain(KN,kj)local hd,pe,Wf={0.003,0.0005,0.0002},{1.5,2,2.5},nil
local KO=hd[1]+hd[2]+hd[3]local KP=tonumber(O:GetAttribute("GuildUpGlaze"))or 0 local fa={}for kk=1,3 do fa[kk]=hd[kk]+KN*hd[kk]/KO+(kk==1 and KP or 0)end
local pf={fa[1]*(1-kj),fa[2]*(1-kj)+fa[1]*kj,fa[3]+fa[2]*kj}return pf[1]*(pe[1]-1)+pf[2]*(pe[2]-1)+pf[3]*(pe[3]-1)
end function F.score(kl,KQ)local KR,KS,KT=F.caps(),F.hcaps(),F.cosmic()local km,kn,KU,yQ=F.stats(KQ)local function pg(ph)return(KU[ph]and KS[ph])or KR[ph]or math.huge end
local function cg(ko)local pj,pk=km[ko]or 0,pg(ko)local pl=math.min(pj,pk)if yQ[ko]and pj>pk then local pm=0 for KV,KW in pairs(yQ[ko])do pm=pm+math.min(KW,KT[KV]or 0)end
pl=pl+math.min(pj-pk,pm)end return pl end local KX=(1+cg("income"))*(1+(kn.socialIncome or 0))*(1+math.min(km.cashGift or 0,pg("cashGiftPerMinute"))/60)
local KY=1+cg("luck")+(km.luckyPull or 0)+(kn.socialLuck or 0)local yR=KY*(1+cg("newFind"))*(1+cg("rollSpeed"))
local he=math.log(KX)local KZ=math.max(tonumber(O:GetAttribute("WaxStations"))or 18,1)local pn=(1+cg("waxSpeed")+cg("longWax"))*(1+(kn.socialWax or 0))
+math.min(km.waxStir or 0,pg("waxStirPerMinute"))/60/KZ local K0=1-(1-cg("headStart"))*(1-(kn.socialHeadStart or 0))
if kl=="farm"then return he+0.7*math.log(yR)+(tonumber(y.FarmSpeed)or 0.1)*math.log(pn)end if kl=="full"then return he+0.4*math.log(pn)+0.02*math.log(yR)end
if kl=="glaze"then return F.glazeGain(cg("glaze"),cg("glazeUp"))+0.001*he end if kl=="wax"then return-math.log(1-0.5*K0)+0.001*he+0.001*math.log(pn)end
return he end function F.kinds(K1)local yS,po={},{}for Wg,hf in ipairs(K1)do local yT=hf.name.."|"..(hf.variant or"")
local cU=yS[yT]if not cU then cU={name=hf.name,variant=hf.variant or"",n=0,ids={}}yS[yT]=cU po[#po+1]=cU end cU.n=cU.n+1
cU.ids[#cU.ids+1]=hf.id end return po end F.SIZE={[""]=0,Big=1,Huge=2}function F.sizeSum(K2)local pp=0 for Wh,K3 in ipairs(K2)do pp=pp+(F.SIZE[K3 .variant or""]or 0)end return pp end
function F.bestKinds(yU,cj,K4,yV,pq)local aZ,cV={},{}local K5=not pq and y.HugeFirst~=false local function ps(K6)
local yW,hg={},{}for K7,pt in ipairs(K6)do yW[K7]=cj[pt]hg[pt]=(hg[pt]or 0)+1 end local dZ=F.score(yU,yW)if yV then for K8,K9 in pairs(hg)do dZ=dZ+1e-7*math.min(K9,yV[K8]or 0)end end
if K5 then for K_,La in pairs(hg)do dZ=dZ+3e-7*La*(F.SIZE[cj[K_].variant]or 0)end end if pq then for Lb,Lc in pairs(hg)do dZ=dZ-1e-8*Lc*pq[cj[Lb].variant]end end
return dZ end for Wi=1,K4 do local hh,pu for kp=1,#cj do if(cV[kp]or 0)<cj[kp].n then aZ[#aZ+1]=kp local yX=ps(aZ)
aZ[#aZ]=nil if not pu or yX>pu+1e-12 then hh,pu=kp,yX end end end if not hh then break end cV[hh]=(cV[hh]or 0)+1
aZ[#aZ+1]=hh if#cj>40 then task.wait()end end for Wj=1,6 do task.wait()local yY,yZ=false,ps(aZ)for pv=1,#aZ do
for fb=1,#cj do local kq=aZ[pv]if fb~=kq and(cV[fb]or 0)<cj[fb].n then aZ[pv]=fb local y0=ps(aZ)if y0>yZ+1e-9 then cV[kq],cV[fb],yZ,yY=cV[kq]-1,(cV[fb]or 0)+1,y0,true
else aZ[pv]=kq end end end end if not yY then break end end local y1={}for Ld,Le in ipairs(aZ)do y1[Ld]=cj[Le]end
return aZ,F.score(yU,y1)end function F.best(Lf,Lg,Lh,kr)kr=kr or{}local pw=F.kinds(Lg)local px={}for y2,Li in ipairs(pw)do for Wk,Lj in ipairs(Li.ids)do if kr[tostring(Lj)]then px[y2]=(px[y2]or 0)+1 end end end
local Lk,Ll=F.bestKinds(Lf,pw,Lh,px)local py,pz={},{}for Wl,Lm in ipairs(Lk)do local y3,hi=pw[Lm],nil for Wm,pA in ipairs(y3 .ids)do if kr[tostring(pA)]and not py[pA]then hi=pA break end end
if not hi then for Wn,y4 in ipairs(y3 .ids)do if not py[y4]then hi=y4 break end end end py[hi]=true pz[#pz+1]=tostring(hi)
end return pz,Ll end function F.dream()local y5=D.info()if not(y5 and type(y5 .Pets)=="table")then return nil end
local pB=F.slots()local y6=F.needFor("").."|"..F.needFor("Big").."|"..pB.."|"..y.TeamNormal..y.TeamFull..y.TeamGlaze..y.TeamWax..tostring(y.DreamAllHuge).."|"..tostring(y.FarmSpeed)
if F.dreamSig==y6 and F.dreamT then return F.dreamT end if F.dreaming then return F.dreamT end F.dreaming=true
local Ls=pcall(function()local kt={}for Wo,Ln in ipairs(D.order())do for Wp,Lo in ipairs(y.DreamAllHuge~=false and{"Huge"}or{"","Big","Huge"})do kt[#kt+1]={name=Ln,variant=Lo,n=pB,ids={}}end
end local hj,pC={},{}for Wq,ku in ipairs(F.ROLES)do if y[ku[1]]~=""then local Lp,Lq=F.bestKinds(ku[2],kt,pB,nil,{[""]=1,Big=F.unit("Big"),Huge=F.unit("Huge")})
local pD,kv={},{}for Wr,y7 in ipairs(Lp)do pD[y7]=(pD[y7]or 0)+1 end for Lr,pE in pairs(pD)do local cW=kt[Lr]
hj[cW.name]=hj[cW.name]or{[""]=0,Big=0,Huge=0}hj[cW.name][cW.variant]=math.max(hj[cW.name][cW.variant],pE)kv[#kv+1]=(pE>1 and(pE.."x ")or"")..D.nice(cW.name,cW.variant)
end table.sort(kv)pC[#pC+1]={role=ku[2],team=y[ku[1]],names=kv,score=Lq}end end F.dreamT,F.dreamTeams,F.dreamSig=hj,pC,y6
end)F.dreaming=false if not Ls then F.dreamSig=nil end return F.dreamT end function F.owned(kw)local y8,pF={},{}
for Ws,Lt in ipairs(kw and kw.arriving or{})do y8[tostring(Lt)]=true end for Wt,cX in ipairs(kw and kw.pets or{})do
if not y8[tostring(cX.id)]then pF[#pF+1]={id=tostring(cX.id),name=cX.name,variant=cX.variant or"",named=cX.named or cX.locked or(cX.nickname and cX.nickname~="")}
end end return pF end function F.have(y9,Lu,Lv)local bR={[""]=0,Big=0,Huge=0}local y_={}for Wu,hl in ipairs(F.owned(Lu))do
y_[hl.id]=true if hl.name==y9 and bR[hl.variant]then bR[hl.variant]=bR[hl.variant]+1 end end if Lv then for Wv,fc in ipairs(D.recent or{})do
if fc.name==y9 and not y_[fc.id]and H()-fc.at<20 and bR[fc.variant or""]then bR[fc.variant or""]=bR[fc.variant or""]+1 end
end end return bR,bR[""]+bR.Big*F.unit("Big")+bR.Huge*F.unit("Huge")end function F.goal(za)local zb=y.Pets[za]
if zb and tonumber(zb.f)==-1 then return nil,0 end local zc=F.dream()local hm=zc and zc[za]if not hm then return nil,0 end
return hm,hm[""]+hm.Big*F.unit("Big")+hm.Huge*F.unit("Huge")end function F.wantMore(pG,Ww,zd)if not zd then return true end
local pH=y.Pets[pG]if pH and(tonumber(pH.f)==-1 or pH.s)then return true end local Lw,Lx=F.goal(pG)if not Lw then return true end
local Wx,Ly=F.have(pG,zd,true)return Ly<Lx+F.need()end function F.status(hn,ze)if not ze then return nil end local zf=y.Pets[hn]
if zf and tonumber(zf.f)==-1 then return"KEEP: never fused"end local d0,zg=F.goal(hn)if not d0 then return F.dream()and"in no best team: bought as ticked"or nil end
local pI,Lz=F.have(hn,ze)local d1={}if d0 .Huge>0 then d1[#d1+1]=("Huge %d/%d"):format(pI.Huge,d0 .Huge)end if d0 .Big>0 then d1[#d1+1]=("Big %d/%d"):format(pI.Big,d0 .Big)end
if d0[""]>0 then d1[#d1+1]=("plain %d/%d"):format(pI[""],d0[""])end local LA=F.blocked and F.blocked[hn]and(" | "..F.blocked[hn])or""
return("%s | %d/%d copies%s"):format(table.concat(d1," "),math.min(Lz,zg),zg,LA)end function F.wear(pJ)local pK={}
for Wy,LB in ipairs(pJ)do pK[tostring(LB)]=true end for Wz=1,3 do local fd=D.data()if not fd then return false end
for WA,zh in ipairs(fd.equipped or{})do if not pK[tostring(zh)]then D.call("unequip",zh)task.wait(0.3)end end
fd=D.data()local zi={}for WB,LC in ipairs(fd.equipped or{})do zi[tostring(LC)]=true end for WC,zj in ipairs(pJ)do
if not zi[tostring(zj)]then D.call("equip",zj)task.wait(0.3)end end task.wait(0.4)fd=D.data()local pL,zk=0,true
for WD,LD in ipairs(fd.equipped or{})do pL=pL+1 if not pK[tostring(LD)]then zk=false end end if zk and pL==#pJ then return true end
end return false end function F.saveTeam(zl,zm)if not F.wear(zm)then return false,"could not put the pets on"end
local LE=J.teams()local d2 for LF,LG in ipairs(LE)do if LG.name==zl then d2=LF break end end local fe if d2 then
fe=D.call("teamSave",d2)else fe=D.call("teamNew")if type(fe)=="table"and fe.ok and fe.index then d2=fe.index task.wait(0.3)
D.call("teamRename",{index=d2,name=zl})end end task.wait(0.4)local pM=D.data()local zn=pM and pM.teams and d2 and pM.teams[d2]
if not zn then return false,"the game did not save it"end local zo={}for WE,LH in ipairs(zn.pets or{})do zo[tostring(LH)]=true end
for WF,LI in ipairs(zm)do if not zo[tostring(LI)]then return false,"saved, but not with these pets"end end return true
end F.ROLES={{"TeamNormal","farm"},{"TeamFull","full"},{"TeamGlaze","glaze"},{"TeamWax","wax"}}function F.quiet()
if J.placing or J.glazeSoon()then return false end local LJ=D.srv()for WG,LK in ipairs(J.list or{})do if LK.ends-LJ<(y.GlazeLead or 45)+90 then return false end end
return true end function F.plan()local ho=D.data()if not ho then return{}end local zp={}for WH,LL in ipairs(ho.arriving or{})do zp[tostring(LL)]=true end
local hp={}for WI,kx in ipairs(ho.pets or{})do if not zp[tostring(kx.id)]then hp[#hp+1]={id=tostring(kx.id),name=kx.name,variant=kx.variant or""}end
end local pN={}for WJ,zq in ipairs(hp)do pN[zq.id]=zq end local zr=tonumber(ho.slots)or 3 local pO,zs={},{}for WK,ky in ipairs(F.ROLES)do
local hq=y[ky[1]]if hq~=""and not zs[hq]then zs[hq]=true local pP,ff,zt={},{},false for WL,zu in ipairs(ho.teams or{})do
if zu.name==hq then for WM,LM in ipairs(zu.pets or{})do local pQ=pN[tostring(LM)]if pQ then pP[pQ.id]=true ff[#ff+1]=pQ else zt=true end
end end end local kz,pR=F.best(ky[2],hp,zr,pP)local pS=F.score(ky[2],ff)local zv=#kz==#ff for WN,LN in ipairs(kz)do if not pP[LN]then zv=false end end
local pT={}for WO,LO in ipairs(kz)do pT[#pT+1]=pN[tostring(LO)]end local LP=y.HugeFirst~=false and F.sizeSum(pT)>F.sizeSum(ff)and pR>=pS-1e-6
if not zv and(zt or#ff<math.min(zr,#hp)or pR>pS+1e-4 or LP)then pO[#pO+1]={team=hq,role=ky[2],ids=kz,gain=pR-pS}
end end end return pO end function F.rebuild(LQ)local zw=F.plan()if#zw==0 then F.buildMsg="teams are already the best your pets allow"return true end
if not F.quiet()then F.buildMsg="a wax finishes soon - rebuilding the teams after it"return false end J.editing,J.editingSince=true,H()
local kA=true local LU,LV=pcall(function()for WP,hr in ipairs(zw)do local LR,LS=F.saveTeam(hr.team,hr.ids)local zx=D.data()
local pU={}for WQ,LT in ipairs(hr.ids)do for WR,pV in ipairs(zx and zx.pets or{})do if tostring(pV.id)==LT then pU[#pU+1]=D.nice(pV.name,pV.variant)end
end end if LR then K(("TEAM %s rebuilt (%s): %s"):format(hr.team,LQ or"pets changed",table.concat(pU,", ")))else kA=false K(("TEAM %s: %s"):format(hr.team,tostring(LS)))end
end end)J.editing,J.nextTry=false,0 if not LU then kA=false K("TEAM BUILD ERR "..tostring(LV))end F.builds=F.builds+1
F.buildMsg=kA and("teams rebuilt "..os.date("%H:%M"))or"a team could not be saved - see the log"return kA end
function F.roleScores(zy)local cY={}for WS,zz in ipairs(zy)do cY[#cY+1]=zz.name..zz.variant end table.sort(cY)
cY=table.concat(cY,",")F.rsCache=F.rsCache or{}if F.rsCache[cY]then return F.rsCache[cY]end local LW,LX,pW=F.kinds(zy),F.slots(),{}
for WT,pX in ipairs(F.ROLES)do if y[pX[1]]~=""then local WU,LY=F.bestKinds(pX[2],LW,LX)pW[pX[2]]=LY end end F.rsN=(F.rsN or 0)+1
if F.rsN>40 then F.rsCache,F.rsN={},0 end F.rsCache[cY]=pW return pW end function F.noLoss(zA,LZ,L0,L1)local zB,hs={},{}
for WV,L2 in ipairs(LZ)do zB[L2]=true end for WW,zC in ipairs(zA)do if not zB[zC.id]then hs[#hs+1]=zC end end
hs[#hs+1]={id="new",name=L0,variant=L1}local L3,zD=F.roleScores(zA),F.roleScores(hs)local zE=false for pY,zF in pairs(L3)do
if(zD[pY]or-math.huge)<zF-1e-6 then return false,pY end if(zD[pY]or 0)>zF+1e-6 then zE=true end end return true,zE
end F.ROLENAME={farm="farm",full="full",glaze="glaze",wax="wax"}function F.fuseTick()if not y.AutoFuse or J.editing then return end
local ht=D.data()if not ht then return end local zG=F.owned(ht)local kB,hu={},{}for WX,L4 in ipairs(ht.teams or{})do for WY,L5 in ipairs(L4 .pets or{})do kB[tostring(L5)]=true end end
for WZ,L6 in ipairs(ht.equipped or{})do hu[tostring(L6)]=true end F.failUntil,F.blocked=F.failUntil or{},{}for W0,bc in ipairs(D.order())do
local kC=F.goal(bc)if kC then local pZ=F.have(bc,ht)for W1,ck in ipairs({"Big",""})do local fg,p0=F.nextOf(ck),F.needFor(ck)
local L7=(ck=="Big"and pZ.Huge<kC.Huge)or(ck==""and pZ.Big<kC.Big+F.needFor("Big")*math.max(0,kC.Huge-pZ.Huge))
local hv={}for W2,p1 in ipairs(zG)do if p1 .name==bc and p1 .variant==ck then hv[#hv+1]=p1 end end if L7 and#hv>=p0 and H()>=(F.failUntil[bc..ck]or 0)then
table.sort(hv,function(kD,kE)local zH=(hu[kD.id]and 4 or 0)+(kB[kD.id]and 2 or 0)+(kD.named and 1 or 0)local zI=(hu[kE.id]and 4 or 0)+(kB[kE.id]and 2 or 0)+(kE.named and 1 or 0)
if zH~=zI then return zH<zI end return kD.id<kE.id end)local d3,p2,zJ={},{},false for fh=1,p0 do d3[fh]=hv[fh].id
if hu[d3[fh]]then p2[#p2+1]=d3[fh]end if hu[d3[fh]]or kB[d3[fh]]then zJ=true end end local L8,zK=F.noLoss(zG,d3,bc,fg)
if not L8 then F.blocked[bc]=("%s waits: it would weaken the %s team now"):format(fg,F.ROLENAME[zK]or tostring(zK))
elseif zJ and not F.quiet()then F.blocked[bc]=fg.." fuse waits for a quiet moment"F.fuseMsg=("%s %s waits: a wax finishes soon"):format(fg,D.nice(bc))
return else J.editing,J.editingSince=true,H()for W3,L9 in ipairs(p2)do D.call("unequip",L9)task.wait(0.3)end local kF=D.call("fuse",{ids=d3})
J.editing,J.nextTry=false,0 if type(kF)=="table"and kF.ok then F.fused=F.fused+1 F.dirtyAt=H()K(("FUSED %d %s -> %s"):format(p0,D.nice(bc,ck),D.nice(bc,fg)))
F.fuseMsg=("fused a %s %s"):format(D.nice(bc,fg),os.date("%H:%M"))else F.failUntil[bc..ck]=H()+120 K(("fuse %s failed: %s"):format(D.nice(bc,ck),type(kF)=="table"and tostring(kF.reason or"no reason given")or"no answer"))
end return end end end end end end function F.tick()pcall(F.fuseTick)if not y.AutoBuild or not y.Teams then return end
local zL=D.data()if not zL then return end local d4={}for W4,L_ in ipairs(zL.pets or{})do d4[#d4+1]=tostring(L_.id)end
table.sort(d4)d4=table.concat(d4,",")if d4~=F.sig then F.sig,F.dirtyAt=d4,H()end local Ma=(F.dirtyAt and H()-F.dirtyAt>8)or H()-(F.lastBuild or 0)>900
if Ma and not J.editing then local Mb=F.rebuild(F.dirtyAt and"pets changed"or"check")if Mb then F.dirtyAt,F.lastBuild=nil,H()end
end end o.bb,o.fx,o.post,o.hud=setmetatable({},{__mode="k"}),setmetatable({},{__mode="k"}),{},{}o.watch=setmetatable({},{__mode="k"})
o.mem,o.memPeak,o.fps=0,0,0 function o.isFx(d5)return d5:IsA("ParticleEmitter")or d5:IsA("Trail")or d5:IsA("Beam")or d5:IsA("Fire")or d5:IsA("Smoke")
or d5:IsA("Sparkles")or d5:IsA("Light")end function o.muteOne(cl)if not y.Lite or not cl.Parent then return end
local kG=(cl:IsA("BillboardGui")and o.bb)or(o.isFx(cl)and o.fx)or nil if not kG or kG[cl]~=nil then return end
if kG==o.fx and o.gameLow and not cl:IsA("Beam")then return end kG[cl]=cl.Enabled if cl.Enabled then cl.Enabled=false end
end function o.sweep()if o.sweeping then return end o.sweeping=true pcall(o.sweepRun)o.sweeping=false end function o.sweepRun()
local p3={}for W5,Mc in ipairs({o.bb,o.fx})do for Md in pairs(Mc)do p3[#p3+1]=Md end end local zM=os.clock()for Me,hw in ipairs(p3)do
if y.Lite and hw.Parent and hw.Enabled then local Mf=o.bb[hw]~=nil and o.bb or o.fx Mf[hw]=true hw.Enabled=false
end if Me%200==0 and os.clock()-zM>0.002 then task.wait()zM=os.clock()end end end function o.lite(zN)y.Lite=zN
if zN then task.spawn(function()for Mg,Mh in ipairs(aw:GetDescendants())do if not y.Lite then return end pcall(o.muteOne,Mh)
if Mg%600==0 then task.wait()end end end)if not o.addConn then o.queue,o.muteI={},1 o.addConn=aA(aw.DescendantAdded:Connect(function(p4)
if y.Lite and(p4:IsA("BillboardGui")or o.isFx(p4))then o.queue[#o.queue+1]=p4 end end))end local p5=game:GetService("Lighting")
for W6,hx in ipairs(p5:GetChildren())do if hx:IsA("PostEffect")and hx.Enabled and o.post[hx]==nil then o.post[hx]=true hx.Enabled=false end
end pcall(function()o.oldShadows=o.oldShadows==nil and p5 .GlobalShadows or o.oldShadows p5 .GlobalShadows=false end)
pcall(function()o.oldDeco=o.oldDeco==nil and aw.Terrain.Decoration or o.oldDeco aw.Terrain.Decoration=false end)
task.spawn(o.extras,true)else o.extras(false)for W7,Mi in pairs(o.watch)do pcall(function()Mi:Disconnect()end)end
for zO,Mj in pairs(o.bb)do pcall(function()if zO.Parent then zO.Enabled=Mj end end)end for zP,Mk in pairs(o.fx)do pcall(function()if zP.Parent then zP.Enabled=Mk end end)end
for zQ in pairs(o.post)do pcall(function()if zQ.Parent then zQ.Enabled=true end end)end o.bb,o.fx=setmetatable({},{__mode="k"}),setmetatable({},{__mode="k"})
o.watch,o.post,o.queue,o.muteI=setmetatable({},{__mode="k"}),{},{},1 local Ml=game:GetService("Lighting")if o.oldShadows~=nil then pcall(function()Ml.GlobalShadows=o.oldShadows end)o.oldShadows=nil end
if o.oldDeco~=nil then pcall(function()aw.Terrain.Decoration=o.oldDeco end)o.oldDeco=nil end end end function o.fxPatch(zR)
local Mm,p6=pcall(function()return require(ar:FindFirstChild("Packages"):FindFirstChild("ClientEffects"))end)
if not Mm or type(p6)~="table"then return end if zR and not o.ceOld then o.ceOld={}for W8,zS in ipairs({"Fireworks","Confetti"})do
local kH=p6[zS]if type(kH)=="table"and type(kH.Play)=="function"then o.ceOld[zS]=kH.Play pcall(function()kH.Play=function()return{Pieces={},Destroyed=true,Destroy=function()end}end end)
end end elseif not zR and o.ceOld then for Mn,Mo in pairs(o.ceOld)do pcall(function()p6[Mn].Play=Mo end)end o.ceOld=nil
end end function o.topsFind()if o.tc then return o.tc end if type(getgc)~="function"or type(hookfunction)~="function"then return nil end
local p7,kI for W9,hy in ipairs(getgc(false))do if type(hy)=="function"and(type(islclosure)~="function"or islclosure(hy))then
local Mp,zT,zU=pcall(debug.info,hy,"sn")if Mp and type(zT)=="string"and zT:find("ToppingCullHandler",1,true)then
if zU=="poll"then p7=hy elseif zU=="retarget"then kI=hy end end end end if not(p7 and kI)then return nil end local Mq,kJ=pcall(debug.getupvalues,kI)
local zV=Mq and type(kJ)=="table"and kJ[3]if type(zV)~="function"or debug.info(zV,"n")~="targetFor"or(kJ[1]~=nil and type(kJ[1])~="number")then return nil end
o.tc={poll=p7,re=kI}return o.tc end function o.tops(zW)local bi=o.topsFind()if not bi then return false end if zW and not bi.old then
local Mr,Ms=pcall(hookfunction,bi.poll,function()end)if not Mr then return false end bi.old=Ms pcall(debug.setupvalue,bi.re,1,-1000)
pcall(bi.re)elseif not zW and bi.old then local Mt=type(restorefunction)=="function"and pcall(restorefunction,bi.poll)
if not Mt then pcall(hookfunction,bi.poll,bi.old)end bi.old=nil pcall(bi.poll)end return true end o.lit,o.boardsOff={},{}
function o.lights(Mu)local zX=aw:FindFirstChild("Plots")local zY=os.clock()if Mu then for W_,Mv in ipairs(zX and zX:GetChildren()or{})do
local zZ=Mv:FindFirstChild("SkinProps")local z0=zZ and zZ:FindFirstChild("FairyLights")for Xa,z1 in ipairs(z0 and z0:GetChildren()or{})do
for Xb,hz in ipairs(z1:GetChildren())do if hz:IsA("BasePart")and(hz.Name=="Bulb"or hz.Name=="Wire")then o.lit[hz]=z1 hz.Parent=nil end
end if os.clock()-zY>0.002 then task.wait()zY=os.clock()end end end for Xc,Mw in ipairs({"Leaderboards","ClanBoard"})do
local p8=aw:FindFirstChild(Mw)if p8 then o.boardsOff[p8]=true p8 .Parent=nil end end else for Mx,z2 in pairs(o.lit)do pcall(function()if z2 .Parent then Mx.Parent=z2 end end)end
for z3 in pairs(o.boardsOff)do pcall(function()if not z3 .Parent then z3 .Parent=aw end end)end o.lit,o.boardsOff={},{}
end end o.reel={}function o.rollFx(My)if My then local z4=ar:FindFirstChild("Remotes")if not z4 or type(getconnections)~="function"then return end
for Xd,Mz in ipairs({"SquishyRollAnimation","CountSquishyStack"})do local z5=z4:FindFirstChild(Mz)local z6,z7=false,nil
if z5 then z6,z7=pcall(getconnections,z5 .OnClientEvent)end for Xe,kK in ipairs(z6 and z7 or{})do local p9=""
pcall(function()p9=debug.info(kK.Function,"s")end)if type(p9)=="string"and p9:find("SquishyHandler",1,true)and not o.reel[kK]then
if pcall(function()kK:Disable()end)then o.reel[kK]=true end end end end else for MA in pairs(o.reel)do pcall(function()MA:Enable()end)end
o.reel={}end end o.quiet={}function o.quietPlots(MB)if not MB then for Xf,MC in pairs(o.quiet)do pcall(function()MC:Enable()end)end
o.quiet={}return end if type(getconnections)~="function"then return end local function p_(MD,ME)local MF,MG=pcall(getconnections,MD)
for Xg,kL in ipairs(MF and MG or{})do local qa=""pcall(function()qa=debug.info(kL.Function,"s")end)local qb=kL.Function
if qb and type(qa)=="string"and qa:find(ME,1,true)and not o.quiet[qb]then if pcall(function()kL:Disable()end)then o.quiet[qb]=kL end
end end end local z8=aw:FindFirstChild("Plots")for Xh,kM in ipairs(z8 and z8:GetChildren()or{})do if kM~=j.plot then
p_(kM:GetAttributeChangedSignal("StackBandScale"),"ToppingCullHandler")local z9,z_=kM:FindFirstChild("WaxStations"),kM:FindFirstChild("SquishyStack")
if z9 then p_(z9 .DescendantAdded,"LocalToppingsHandler")end if z_ then p_(z_.ChildAdded,"LocalToppingsHandler")end
end end end function o.litPrune()for Aa,MH in pairs(o.lit)do if not MH:IsDescendantOf(game)then o.lit[Aa]=nil pcall(function()Aa:Destroy()end)end
end end function o.passText()local aM=function(MI)return O:GetAttribute(MI)end local qc={}local function cZ(MJ,MK)qc[#qc+1]=(MJ and"[x] "or"[  ] ")..MK end
cZ(aM("VIP")==true,"VIP: money x1.5, offline +50%")cZ(aM("AutoRoll")==true,"Auto Roll: the farm sets what it stops on"..(aM("AutoRoll")==true and""or" (without it nothing rolls: the farm never pulls)"))
local ML=aM("SuperFastWax")==true and"Super Fast Wax: waxes take half the time"or(aM("FastWax")==true and"Fast Wax: waxes take 2/3 of the time")or"Fast Wax / Super Fast Wax: no"
cZ(aM("FastWax")==true or aM("SuperFastWax")==true,ML.." (the farm times by the game's own timers)")local Ab=(aM("FusePass")==true and"Fuse Pass")or(aM("FusePass4")==true and"Fuse Pass 4")or(aM("FusePass5")==true and"Fuse Pass 5")or nil
cZ(Ab~=nil,("%s: %d per fuse, %d Bigs -> Huge"):format(Ab or"Fuse pass",F.needFor(""),F.needFor("Big")))local kN=D.data()
local MM=tonumber(kN and kN.maxOwned)or 60 cZ(aM("PetInventory50")==true or aM("PetInventory100")==true,("Pet bag: %d / %d pets%s"):format(kN and#(kN.pets or{})or 0,MM,(aM("PetInventory50")==true and aM("PetInventory100")==true)and" (both bag passes)"or""))
local Ac=tonumber(aM("PetEquipBought"))or 0 cZ(Ac>0,("Pet slots: %d worn (%d of 3 extra slots bought)"):format(F.slots(),Ac))
local Ad=tonumber(aM("PetWishCredits"))or 0 if Ad>0 then cZ(true,("%d free wishes: used before cash"):format(Ad))end
local Ae=tonumber(aM("FinishAllCredits"))or 0 if Ae>0 then cZ(true,("%d finish-all credits (yours to use)"):format(Ae))end
return table.concat(qc,"\n")end function o.extras(kO)pcall(o.quietPlots,kO and j.plot~=nil)pcall(o.fxPatch,kO)
pcall(o.tops,kO)pcall(o.lights,kO)end o.MINE={SABFarmGui=true,SABToggle=true,SABError=true,SAB_Bridge=true,SABBlack=true}
function o.hideHud(Af)y.HideHud=Af local qe=O:FindFirstChildOfClass("PlayerGui")if not qe then return end if Af then
for Xi,hA in ipairs(qe:GetChildren())do if hA:IsA("ScreenGui")and not o.MINE[hA.Name]and hA.Enabled then o.hud[hA]=true hA.Enabled=false end
end if not o.hudConn then o.hudConn=aA(qe.ChildAdded:Connect(function(hB)if y.HideHud and hB:IsA("ScreenGui")and not o.MINE[hB.Name]then
task.defer(function()if y.HideHud and hB.Enabled then o.hud[hB]=true hB.Enabled=false end end)end end))end else
for Ag in pairs(o.hud)do pcall(function()if Ag.Parent then Ag.Enabled=true end end)end o.hud={}end end o.CAPS={0,30,15,10}
function o.cap(qf)y.FpsCap=qf local Ah=(type(setfpscap)=="function"and setfpscap)or(type(set_fps_cap)=="function"and set_fps_cap)
if not Ah then return false end return pcall(Ah,qf==0 and 60 or qf)end o.unseen=setmetatable({},{__mode="k"})
function o.hideOne(aH)if aH:IsA("BasePart")or aH:IsA("Decal")or aH:IsA("Texture")then if aH.Transparency<1 then o.unseen[aH]=aH.Transparency aH.Transparency=1 end
elseif aH:IsA("BillboardGui")or aH:IsA("SurfaceGui")or aH:IsA("ParticleEmitter")or aH:IsA("Beam")or aH:IsA("Trail")or aH:IsA("Light")or aH:IsA("Fire")or aH:IsA("Smoke")or aH:IsA("Sparkles")then
if aH.Enabled then o.unseen[aH]=true aH.Enabled=false end end end function o.notMine(MN)return y.HideMine or(j.plot and not MN:IsDescendantOf(j.plot))end
o.hideQ,o.hideI={},1 o.dropQ,o.dropI,o.dropped,o.dropSeen={},1,0,setmetatable({},{__mode="k"})function o.dropIt(kP)
local qg=kP.Parent local qh=qg and qg.Name=="SquishyStack"and qg.Parent if qh and qh~=j.plot and j.plot and qh.Parent==j.plot.Parent and not o.dropSeen[kP]then
o.dropSeen[kP]=true o.dropQ[#o.dropQ+1]={kP,H()+3}end end function o.dropScan()local Ai=j.plot and j.plot.Parent
if not(y.HideBases and Ai)then return end for Xj,Aj in ipairs(Ai:GetChildren())do local Ak=Aj~=j.plot and Aj:FindFirstChild("SquishyStack")
for Xk,MO in ipairs(Ak and Ak:GetChildren()or{})do o.dropIt(MO)end end end function o.dropStep(MP)local qi=o.dropQ
while o.dropI<=#qi and os.clock()-MP<0.003 do local qj=qi[o.dropI]if qj[2]>H()then break end o.dropI=o.dropI+1
if y.HideBases and qj[1].Parent then pcall(function()qj[1]:Destroy()end)o.dropped=o.dropped+1 end end if o.dropI>#qi then o.dropQ,o.dropI={},1 end
end function o.hideStep()local qk=os.clock()local hC=o.queue if y.Lite and hC and#hC>0 then o.muteI=o.muteI or 1
while o.muteI<=#hC and os.clock()-qk<0.0015 do pcall(o.muteOne,hC[o.muteI])o.muteI=o.muteI+1 end if o.muteI>#hC then o.queue,o.muteI={},1 end
end if o.dropI<=#o.dropQ then pcall(o.dropStep,qk)end local kQ=o.hideQ if o.hideI>#kQ then return end while o.hideI<=#kQ and os.clock()-qk<0.004 do
local ql=kQ[o.hideI]o.hideI=o.hideI+1 if y.HideBases and ql.Parent and o.notMine(ql)then pcall(o.hideOne,ql)end
end if o.hideI>#kQ then o.hideQ,o.hideI={},1 end end o.BASES={[0]="BASES: ALL DRAWN","BASES: OTHERS HIDDEN","BASES: ALL HIDDEN"}
function o.basesMode()return y.HideBases and(y.HideMine and 2 or 1)or 0 end function o.setBases(Al)if y.HideBases then o.bases(false)end
y.HideMine=Al==2 if Al>0 then o.bases(true)end end function o.bases(Am)y.HideBases=Am local qm=aw:FindFirstChild("Plots")
if not qm then return end if Am then task.spawn(function()local qo=0 for Xl,kR in ipairs(qm:GetChildren())do local An=kR~=j.plot and j.plot and kR:FindFirstChild("SquishyStack")
for Xm,MQ in ipairs(An and An:GetChildren()or{})do o.dropIt(MQ)end if kR~=j.plot or y.HideMine then for Xn,MR in ipairs(kR:GetDescendants())do
if not y.HideBases then return end pcall(o.hideOne,MR)qo=qo+1 if qo%600==0 then task.wait()end end end end end)
if not o.basesConn then o.basesConn=aA(qm.DescendantAdded:Connect(function(fi)if y.HideBases and o.notMine(fi)then
pcall(o.hideOne,fi)o.hideQ[#o.hideQ+1]=fi if fi.Parent and fi.Parent.Name=="SquishyStack"then o.dropIt(fi)end
end end))end else for qp,Ao in pairs(o.unseen)do pcall(function()if not qp.Parent then return end if type(Ao)=="number"then qp.Transparency=Ao else qp.Enabled=true end
end)end o.unseen=setmetatable({},{__mode="k"})end end function o.blackOn(MS)local qq=O:FindFirstChildOfClass("PlayerGui")
local bS=qq and qq:FindFirstChild("SABBlack")if not MS then if bS then bS:Destroy()end return end if bS then return end
bS=Instance.new("ScreenGui")bS.Name,bS.ResetOnSpawn,bS.IgnoreGuiInset,bS.DisplayOrder="SABBlack",false,true,-1000
local fj=Instance.new("Frame")fj.Name,fj.Size,fj.BorderSizePixel="Black",UDim2 .fromScale(1,1),0 fj.BackgroundColor3,fj.BackgroundTransparency=Color3 .new(0,0,0),0
fj.Parent=bS bS.Parent=qq end function o.render(qr)y.NoRender=qr pcall(function()game:GetService("RunService"):Set3dRenderingEnabled(not qr)end)
pcall(o.blackOn,qr and y.RenderBlack~=false)end o.CALM={"LocalScript.SquishyHandler","LocalScript.GlazeHandler","LocalScript.ConveyorHandler","LocalScript.DeckHandler",
"PetHandler.Walker","PetHandler.Animator","PetHandler.Meadow","FloorTeleportHandler.SignDodge","BaseSkinHandler.Cannon","BaseSkinHandler.TeleportPads"}
o.calmed,o.calmedF={},setmetatable({},{__mode="k"})function o.calmScan()if not y.Calm or type(getconnections)~="function"then return 0 end
local MT=game:GetService("RunService")local qs=0 for Xo,MU in ipairs({"RenderStepped","PreRender","Heartbeat","Stepped"})do
local MV,Ap=pcall(function()return MT[MU]end)local Aq,qt=false,nil if MV and Ap then Aq,qt=pcall(getconnections,Ap)end
if Aq and type(qt)=="table"then for Xp,kS in ipairs(qt)do local qu=""pcall(function()local Ar=getfenv(kS.Function).script qu=Ar and Ar:GetFullName()or""end)
if qu~=""then for Xq,MW in ipairs(o.CALM)do if qu:find(MW,1,true)then local qv=kS.Function if qv and not o.calmedF[qv]and pcall(function()kS:Disable()end)then
o.calmedF[qv]=true o.calmed[#o.calmed+1]=kS qs=qs+1 end break end end end end end end if#o.calmed>200 then local qw={}for MX=#o.calmed-49,#o.calmed do qw[#qw+1]=o.calmed[MX]end o.calmed=qw
end return qs end function o.walker()local MY,qx=pcall(function()return require(O.PlayerScripts.LocalScript.PetHandler.Walker)end)
return(MY and type(qx)=="table"and type(qx.walkTo)=="function")and qx or nil end function o.walkers(MZ)local As={}
local M0,M1=pcall(debug.getupvalues,MZ.destroy)for Xr,At in ipairs(M0 and M1 or{})do if type(At)=="table"then
for kT in pairs(At)do if type(kT)=="table"and rawget(kT,"model")~=nil and rawget(kT,"position")~=nil then As[kT]=true end end
end end return As end function o.walkPatch(Au)local hD=o.walker()if not hD then return 0 end if Au and not o.wkOld then
local Av=hD.walkTo o.wkOld=Av hD.walkTo=function(hE,hF,M2,qy)local M3=hF~=nil and pcall(function()return hF.X+hF.Z end)
if not y.Calm or not M3 then return Av(hE,hF,M2,qy)end hE.target,hE.onArrive=nil,nil pcall(function()hE:teleport(hF)hE:render(0)end)
if qy then task.spawn(qy)end end elseif not Au then if o.wkOld then hD.walkTo,o.wkOld=o.wkOld,nil end return 0
end local qz=0 for bd in pairs(o.walkers(hD))do if bd.target and not bd.destroyed then local Aw=bd.model and bd.model:FindFirstChild("Body")and bd.model.Body:FindFirstChild("PetBillboard")
local Ax=Aw and Aw:FindFirstChild("TimerLabel",true)if Ax and tostring(Ax.Text):find("'s plot!",1,true)then pcall(function()bd:destroy()end)
pcall(function()bd.model:Destroy()end)else local M4,Ay=bd.target,bd.onArrive bd.target,bd.onArrive=nil,nil pcall(function()bd:teleport(M4)bd:render(0)end)
if Ay then task.spawn(Ay)end end qz=qz+1 end end return qz end function o.calm(Az)y.Calm=Az if Az then local M5=o.calmScan()
local qA=0 pcall(function()qA=o.walkPatch(true)end)K(("NO ANIMATIONS: %d of the game's animation loops switched off%s"):format(M5,qA>0 and(", "..qA.." stuck pet walks cleared")or""))
else for Xs,M6 in ipairs(o.calmed)do pcall(function()M6:Enable()end)end o.calmed,o.calmedF={},setmetatable({},{__mode="k"})
pcall(o.walkPatch,false)end end function o.restoreAll()pcall(o.unpin)pcall(o.calm,false)if y.HideBases then pcall(o.bases,false)end
if Q.arPaused then pcall(Q.resume,"script stopped")end pcall(o.lite,false)pcall(o.hideHud,false)pcall(function()game:GetService("RunService"):Set3dRenderingEnabled(true)end)
pcall(o.blackOn,false)if(y.FpsCap or 0)~=0 then pcall(o.cap,0)end end function o.rejoinSame(AA)if j.rejoining then return end
K("REJOIN this server ("..AA..")")pcall(i3)if j.autoload then pcall(eV,j.autoload)end vZ()local M7=pcall(function()
game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId,game.JobId,O)end)task.delay(25,function()if j.alive then gx(AA..", same server failed")end end)
return M7 end function o.tick()if y.Lite then task.spawn(o.sweep)end if y.HideBases and H()-(o.dropAt or 0)>5 then o.dropAt=H()pcall(o.dropScan)end
if y.Lite and H()-(o.extraAt or 0)>5 then o.extraAt=H()o.gameLow=O:GetAttribute("GraphicsLow")==true pcall(o.litPrune)
pcall(o.lights,true)pcall(o.fxPatch,true)if j.plot then pcall(o.quietPlots,true)end if not next(o.reel)then pcall(o.rollFx,true)end
if not(o.tc and o.tc.old)and H()-(o.topsTry or-100)>60 then o.topsTry=H()pcall(o.tops,true)end end local AB=y.Lite and j.plot and j.plot:FindFirstChild("WaxStations")
if AB then for Xt,M8 in ipairs(AB:GetChildren())do local AC=M8:FindFirstChild("SquishyPlaceHolder")local d6=AC and AC:FindFirstChild("TimerGui")
if d6 and d6:IsA("BillboardGui")then if o.bb[d6]==nil then pcall(o.muteOne,d6)elseif d6 .Enabled then o.bb[d6]=true d6 .Enabled=false end
end end end local M9,fk=pcall(function()return game:GetService("Stats"):GetTotalMemoryUsageMb()end)if M9 and type(fk)=="number"then
o.mem=fk o.memPeak=math.max(o.memPeak,fk)if H()-(o.memRealAt or-100)>=30 then o.memRealAt=H()pcall(function()
local M_,kU=game:GetService("Stats"),0 for Xu,Na in ipairs(Enum.DeveloperMemoryTag:GetEnumItems())do kU=kU+M_:GetMemoryUsageMbForTag(Na)end
if kU>0 then o.memReal=kU end end)end if(y.MemLimit or 0)>0 and fk>y.MemLimit then o.over=(o.over or 0)+((fk>y.MemLimit+250)and 20 or 1)
if o.over>=20 and not j.busy then o.over=-600 o.rejoinSame(("memory %d MB > %d MB"):format(fk,y.MemLimit))end
elseif(o.over or 0)>0 then o.over=0 end end if H()-(o.noteAt or 0)>1800 then o.noteAt=H()K(("health: %d fps, %d MB (peak %d)%s"):format(math.floor(o.fps+0.5),o.mem,o.memPeak,o.memReal and(", really %.1f GB"):format(o.memReal/1024)or""))
end end j.sellWords={"sell","trash","discard","dispose","bin"}local function qB(kV)if type(kV)~="string"then return false end
kV=kV:lower()for Xv,Nb in ipairs(j.sellWords)do if kV:find(Nb,1,true)then return true end end return false end
local function Nc()local AD=ar:FindFirstChild("Remotes")local qC=AD and AD:FindFirstChild("SellSquishy")if not(qC and qC:IsA("RemoteEvent"))then return false end
if not pcall(function()qC:FireServer()end)then return false end return aG(function()return al()==nil end,1.5)
end local function Nd()if j.sellSpot and j.sellSpot.Parent then return j.sellSpot end if H()-j.sellSearchAt<20 then return nil end
j.sellSearchAt=H()local AE=aD()local AF=AE and AE.HumanoidRootPart.Position local hG,AG for Xw,fl in ipairs((j.plot or aw):GetDescendants())do
if fl:IsA("ProximityPrompt")and(qB(fl.ActionText)or qB(fl.ObjectText)or qB(fl.Name))then local AH=uW(fl)local qD=(AH and AF)and(AH-AF).Magnitude or 1e9
if qD<=400 and(not hG or qD<AG)then hG,AG=fl,qD end end end j.sellSpot=hG j.noSellSpot=(hG==nil)return hG end
local function qE()local kW=al()if not kW then j.holding=false return false end if a3(kW)then return false end
if E.isLimited(kW)then return false end local qF=ax(ab(kW))if Nc()then j.sold,j.holding,j.sellFails=j.sold+1,false,0
j.carryBlind,j.attrStale=H()+2.5,0 K("SOLD "..qF)return true end local fm=Nd()if fm then local AI=gj(fm)if AI then
dI(AI,fm)local AJ=al()if AJ and not a3(AJ)then local Ne,Nf=gD(fm,function()return al()==nil end,function()return fm.Enabled end)
if Ne then j.sold,j.holding,j.sellFails=j.sold+1,false,0 K(("SOLD %s at %s via %s"):format(qF,iY(fm),Nf))return true
end end end end j.sellFails=j.sellFails+1 K("could not sell "..qF.." ("..j.sellFails..")")return false end local Ng={"bounce","lift","lever","wheel","holder","waxstation","squishystack","shadow","crate","skin"}
local function Nh(fn)local kX=iY(fn):lower()for Xx,Ni in ipairs(Ng)do if kX:find(Ni,1,true)then return 0 end end
local bT,aI=fn.Name:lower(),0 local function bA(Nj,Nk)return Nj:find(Nk,1,true)~=nil end if bA(bT,"collect")then aI=aI+60 end
if bA(bT,"cash")or bA(bT,"money")then aI=aI+45 end if bA(bT,"income")or bA(bT,"claim")then aI=aI+35 end if bA(bT,"coin")or bA(bT,"earn")or bA(bT,"green")then aI=aI+20 end
if bT=="pad"or bT=="touch"then aI=aI+25 end if aI==0 and(bA(kX,"collect")or bA(kX,"cash")or bA(kX,"money"))then aI=25 end
if aI==0 then return 0 end local hH=fn.Color if hH.G>0.5 and hH.G>hH.R*1.4 and hH.G>hH.B*1.4 then aI=aI+15 end
if math.min(fn.Size.X,fn.Size.Y,fn.Size.Z)<2 then aI=aI+5 end return aI end local function Nl()if j.padPart and j.padPart.Parent then return j.padPart end
if not j.plot or H()-j.padSearchAt<20 then return nil end j.padSearchAt=H()local kY,hI,qG={},nil,29 for Xy,kZ in ipairs(j.plot:GetDescendants())do
if kZ:IsA("BasePart")then local k0=Nh(kZ)if k0>0 then kY[#kY+1]={s=k0,p=kZ}if k0>qG then hI,qG=kZ,k0 end end end
end table.sort(kY,function(Nm,Nn)return Nm.s>Nn.s end)j.padCands,j.padPart=kY,hI if hI then K("collect pad: "..iY(hI).." (score "..qG..")")end
return hI end local qH="SAB_pad_v1.txt"local function No(Np)if type(writefile)=="function"then pcall(writefile,qH,table.concat({Np:GetComponents()},","))end
end local function Nq()if type(isfile)~="function"or type(readfile)~="function"then return nil end local Nr,AK=pcall(function()if isfile(qH)then return readfile(qH)end end)
if not Nr or type(AK)~="string"then return nil end local k1={}for Ns in AK:gmatch("[^,]+")do k1[#k1+1]=tonumber(Ns)end
if#k1==12 then return CFrame.new(unpack(k1))end end local function Nt(qI,k2,Nu)local Nv=eY(qI)local qJ=j.plot and j.plot:FindFirstChild("RolledSquishyPlaceHolder")
local bB=(qJ and qJ:IsA("BasePart"))and(qJ.Position-k2)or Vector3 .new(1,0,0)bB=Vector3 .new(bB.X,0,bB.Z)if bB.Magnitude<0.05 then bB=Vector3 .new(1,0,0)end
bB=bB.Unit for Nw=0,7 do local k3=Nw*math.pi/4 local Nx=Vector3 .new(bB.X*math.cos(k3)-bB.Z*math.sin(k3),0,bB.X*math.sin(k3)+bB.Z*math.cos(k3))
local k4=k2+Nx*(Nu+5)local qK=jD(k4 .X,k2 .Y,k4 .Z)if qK and math.abs(qK.Y-k2 .Y)<8 then a5(qI,Vector3 .new(k4 .X,qK.Y+Nv,k4 .Z))
if nU(qI,0.7)then return true end end end return false end local function Ny()j.lastCollect=H()local hJ=aD()if not hJ then return end
local AL,Nz=hJ.HumanoidRootPart,eY(hJ)local hK,AM,hL,qL=nil,4,nil,"?"local qM=j.plot and j.plot:FindFirstChild("RolledSquishyPlaceHolder")
if j.manualPad and qM and qM:IsA("BasePart")then hK,qL=(qM.CFrame*j.manualPad).Position,"manual pad"else local cm=Nl()
if cm then hK=Vector3 .new(cm.Position.X,cm.Position.Y+cm.Size.Y/2+Nz,cm.Position.Z)AM,hL,qL=math.max(cm.Size.X,cm.Size.Z)/2,cm,cm.Name
end end if not hK then K("COLLECT: pad not found - stand on it and tap SET PAD")return end local qN=bw()a5(hJ,hK)
if hL and type(firetouchinterest)=="function"then pcall(firetouchinterest,AL,hL,0)end ao(y.PadDwell)if hL and type(firetouchinterest)=="function"then pcall(firetouchinterest,AL,hL,1)end
ao(0.5)j.collected=j.collected+1 local qO=bw()K(("COLLECTED (%s) %s"):format(qL,(qN and qO and qO>qN)and("+$"..aS(qO-qN))or"no cash change seen"))
Nt(hJ,hK,AM)end E.disc,E.need,E.best,E.waxing,E.order,E.placedAt=nil,{},{},{},{},{}E.discAt,E.modAt,E.sentAt,E.msg,E.nNeed,E.nWax,E.fails=-100,-100,-100,"",0,0,0
function E.on()return y.AutoIndex or(y.Best or 0)>0 or y.BestCrate end E.limNames={pecanpie=true,turkey=true}
function E.isLimited(AN)if type(AN)~="string"then return false end local qP=ab(AN)if E.limNames[qP]or ac.rar[qP]=="Limited"then return true end
pcall(E.mods)for NA,AO in pairs(E.si or{})do if type(AO)=="table"and AO.rarity=="Limited"and ab(NA)==qP then return true end
end return false end function E.limitedHere()local qQ=y.MainAccount return type(qQ)~="string"or qQ==""or qQ:lower()==O.Name:lower()
end function E.mods()if E.si and H()-E.modAt<120 then return true end local qR=ar:FindFirstChild("Modules")if not qR then return false end
local function k5(NB)local AP=qR:FindFirstChild(NB)if not AP then return nil end local NC,AQ=pcall(require,AP)
return(NC and type(AQ)=="table")and AQ or nil end E.si,E.arm,E.ci=k5("SquishyInfo"),k5("AutoRollRules"),k5("CrateInfo")
E.modAt=H()pcall(function()for Xz,qS in ipairs(qR:GetChildren())do if qS:IsA("ModuleScript")and qS.Name:match("^%u%a+Config$")then
local k6=k5(qS.Name)for XA,qT in ipairs({"freeButter","paidButter"})do if k6 and type(k6[qT])=="string"and k6[qT]~=""then E.limNames[ab(k6[qT])]=true end
end end end end)if not E.si then return false end local qU={}if E.arm and type(E.arm.tierOf)=="table"then for qV in pairs(E.arm.tierOf)do
local k7=E.si[qV]if type(k7)=="table"and k7 .rarity~="Limited"and not k7 .incomeType and not k7 .hiddenAfter then qU[ab(qV)]=qV end
end end E.roll=qU local k8={}for ND,NE in pairs(qU)do local hM=E.si[NE]if type(hM)=="table"and type(hM.income)=="number"and not hM.incomeType then
k8[#k8+1]={k=ND,inc=hM.income,pr=tonumber(hM.price)or 0}end end table.sort(k8,function(qW,qX)if qW.inc~=qX.inc then return qW.inc>qX.inc end return qW.pr>qX.pr end)
E.order=k8 local k9,qY,qZ local NF=(E.ci and type(E.ci.crates)=="table")and E.ci.crates or{}for NG,q0 in pairs(NF)do
local q1=type(q0)=="table"and tonumber(q0 .price)if q1 and(not qY or q1>qY)then k9,qY,qZ=NG,q1,q0 .title end end
E.bestCrate,E.bestCrateName=k9 and W.key(k9),k9 E.bestCrateTitle=qZ and W.key(qZ)or nil return true end function E.rank(NH)
local NI,NJ=pcall(function()return E.arm.rankOf(NH)end)return(NI and tonumber(NJ))or 0 end function E.loadDisc(AS)
if type(AS)~="table"then return end local AT={}for NK,NL in pairs(AS)do if NL then AT[ab(tostring(NK))]=true end end
E.disc,E.discAt=AT,H()end function E.fetch()E.discAt=H()local AU=ar:FindFirstChild("Remotes")local AV=AU and AU:FindFirstChild("GetSquishiesDiscovered")
if not AV then return end local NM,NN=pcall(function()return AV:InvokeServer()end)if NM then E.loadDisc(NN)end
end function E.scanWax()local q2={}local AW=j.plot and j.plot:FindFirstChild("WaxStations")if AW then for XB,AX in ipairs(AW:GetChildren())do
local AY=AX:FindFirstChild("SquishyPlaceHolder")if AY and AX:GetAttribute("HasSquishy")then for XC,AZ in ipairs(AY:GetChildren())do if AZ:IsA("Model")then q2[ab(AZ.Name)]=true end end
end end end for A0,NO in pairs(E.placedAt)do if H()-NO<20 then q2[A0]=true else E.placedAt[A0]=nil end end E.waxing=q2
end function E.compute()local A1,q3,q4={},0,0 if E.disc then for q5 in pairs(E.roll or{})do if not E.disc[q5]then
if E.waxing[q5]then q4=q4+1 else A1[q5],q3=true,q3+1 end end end end E.need,E.nNeed,E.nWax=A1,q3,q4 local A2,q6={},y.Best or 0
local q7=(q6==4)and E.stackMin or nil for NP,A3 in ipairs(E.order)do if(q7 and A3 .inc>q7)or(not q7 and NP<=(q6==4 and 1 or q6))then A2[A3 .k]=true end
end E.best=A2 end function E.readStack()E.stackAt=H()local A4=ar:FindFirstChild("Remotes")local A5=A4 and A4:FindFirstChild("EditStack")
if not A5 then return end local NQ,fo=pcall(function()return A5:InvokeServer("State",nil)end)if not(NQ and type(fo)=="table"and type(fo.state)=="table"and type(fo.state.entries)=="table")then return end
local k_ for XD,A6 in ipairs(fo.state.entries)do local hN=type(A6)=="table"and E.si and E.si[tostring(A6 .name)]
if type(hN)=="table"and type(hN.income)=="number"and not hN.incomeType and(not k_ or hN.income<k_)then k_=hN.income end
end E.stackMin=k_ E.stackFull=#fo.state.entries>=(tonumber(fo.state.capacity)or 100)end function E.want(q8)if(y.Best or 0)>0 and(next(E.best)or(y.Best==4 and E.stackMin))then
if E.best[q8]then return true end elseif y.Targets[q8]then return true end return y.AutoIndex==true and E.need[q8]==true
end function E.any()return next(y.Targets)~=nil or((y.Best or 0)>0 and next(E.best)~=nil)or(y.AutoIndex and next(E.need)~=nil)
or y.Best==4 end function E.placed(NR)local hO=ab(NR)E.placedAt[hO],E.waxing[hO]=H(),true if E.need[hO]then E.need[hO],E.nNeed,E.nWax=nil,math.max(0,E.nNeed-1),E.nWax+1
K(("INDEX: %s is waxing - it counts once it finishes, not buying it again"):format(ax(hO)))if E.on()then task.spawn(pcall,E.sync,true)end
end end function E.rulesNow()local fp,hP={},{}for NS,NT in pairs(E.roll or{})do if E.want(NS)then fp[NT]=true end end
local NU=type(getgenv)=="function"and getgenv()or _G local NV=y.Campfire and next(fp)~=nil and NU.SAB_CAMP_CRATES~=true and P.seat()~=nil
for A7,q9 in pairs((not NV and E.ci and type(E.ci.crates)=="table")and E.ci.crates or{})do if W.wanted(A7)or(type(q9)=="table"and type(q9 .title)=="string"and W.wanted(q9 .title))then hP[A7]=true end
end if not next(fp)and not next(hP)then return nil end if E.arm and type(E.arm.encode)=="function"then local NW,A8=pcall(E.arm.encode,{rarities={},butters=fp,crates=hP,index=false})
if NW and type(A8)=="string"then return A8 end end local function A9(NX)local la={}for NY in pairs(NX)do la[#la+1]=NY end table.sort(la)return table.concat(la,",")end
local hQ="adv:"if next(fp)then hQ=hQ..";butters:"..A9(fp)end if next(hP)then hQ=hQ..";crates:"..A9(hP)end return hQ
end function E.canon(NZ)local lb={}for A_ in tostring(NZ or""):gmatch("[^;]+")do local q_,Ba=A_:match("^(%a+):(.*)$")
if not q_ then q_,Ba="r",A_:gsub("^adv:","")end for N0 in Ba:gmatch("[^,]+")do lb[#lb+1]=q_.."="..N0 end end table.sort(lb)
return table.concat(lb,"|")end function E.sync(N1)if O:GetAttribute("AutoRoll")~=true then return end if H()<(E.pauseUntil or 0)then return end
local d7=E.rulesNow()if not d7 or#d7>1900 then return end if E.canon(O:GetAttribute("AutoRollRules"))==E.canon(d7)then E.fails=0 return end
if not N1 and H()-E.sentAt<4 then return end local Bb=ar:FindFirstChild("Remotes")local Bc=Bb and Bb:FindFirstChild("AutoRollAction")
if not Bc then return end E.fails=E.fails+1 if E.fails>4 then E.fails,E.pauseUntil=0,H()+300 K("the game did not take the Auto Roll choices - trying again in 5 min")
return end E.sentAt=H()M.replaying=true pcall(function()Bc:FireServer("Rules",d7)end)M.replaying=false y.ARrules=d7
local lc,ld=0,0 for XE in(d7:match("butters:([^;]*)")or""):gmatch("[^,]+")do lc=lc+1 end for XF in(d7:match("crates:([^;]*)")or""):gmatch("[^,]+")do ld=ld+1 end
local Bd=lc.."/"..ld if E.told~=Bd then E.told=Bd K(("auto roll now stops on %d butters and %d crates"):format(lc,ld))end
end function E.tick()if not E.mods()then E.msg="index: the game's butter list cannot be read"return end if H()-E.discAt>30 then E.fetch()end
E.scanWax()if y.Best==4 and H()-(E.stackAt or-100)>60 then E.readStack()end E.compute()if E.on()then E.sync(false)end
local bj={}if y.AutoIndex then bj[#bj+1]=not E.disc and"index: reading..."or(E.nNeed+E.nWax==0 and"index: complete"
or("index: %d to get, %d waxing"):format(E.nNeed,E.nWax))end if y.Best==4 then local hR=0 for XG in pairs(E.best)do hR=hR+1 end
bj[#bj+1]=hR==0 and"upgrades: none better than your stack - stations kept free"or("upgrades: %d butter%s"):format(hR,hR==1 and""or"s")
elseif(y.Best or 0)>0 and E.order[1]then bj[#bj+1]="best: "..ax(E.order[1].k)end if y.BestCrate and E.bestCrateName then bj[#bj+1]="crate: "..E.bestCrateName:gsub("(%l)(%u)","%1 %2")end
if ad.got>0 then bj[#bj+1]="shower: "..ad.got end E.msg=#bj>0 and table.concat(bj," | ")or"index / best: off"
end E.heard={}E.feed={}function E.feedAdd(N2)E.feed[#E.feed+1]=os.date("%H:%M ")..N2 if#E.feed>40 then table.remove(E.feed,1)end
end function E.admin(Be,aT,le)if Be~="Effect"then E.feedAdd(tostring(Be)..(aT~=nil and(": "..tostring(aT):sub(1,80))or""))
return end if aT~="ShowerTaken"and aT~="GoalPoint"then E.feedAdd(tostring(aT))end if aT=="Shower"then ad.add(le)return end
if aT=="ShowerTaken"then ad.gone(le)return end if aT=="ShowerClear"then ad.drops={}return end if aT=="WaxGlow"then
local ra=type(le)=="table"and tonumber(le.SnapAt)if ra then E.snapAt=ra K(("ADMIN: every wax finishes in %ds%s"):format(math.floor(ra-D.srv()),(y.SnapGlaze~=false and y.Teams and y.TeamGlaze~="")and" - glaze team on for it"or""))
end return end aT=tostring(aT)dE("Admin "..aT)if aT~="GoalPoint"and H()-(E.heard[aT]or-100)>30 then E.heard[aT]=H()
K("ADMIN: "..aT)end end ad.drops,ad.tried,ad.got,ad.miss={},{},0,0 function ad.add(rb)if type(rb)~="table"or type(rb.Pieces)~="table"then return end
for XH,bC in pairs(rb.Pieces)do if type(bC)=="table"and bC.Id~=nil and bC.Position~=nil then ad.drops[bC.Id]={id=bC.Id,butter=tostring(bC.Butter or"?"),rar=tostring(bC.Rarity or"?"),star=bC.Star==true,
pos=bC.Position,opens=tonumber(bC.OpensAt)or 0,ends=tonumber(bC.ExpiresAt)or 0}end end end function ad.gone(hS)
if type(hS)~="table"or hS.Id==nil then return end ad.drops[hS.Id]=nil if tonumber(hS.UserId)==D.uid then ad.mine=hS.Id end
end function ad.pick()local rc=D.srv()local rd,Bf for Bg,d8 in pairs(ad.drops)do if rc>=d8 .ends-0.3 then ad.drops[Bg]=nil
elseif rc>=d8 .opens-0.2 and(ad.tried[Bg]or 0)<3 then local Bh=(a3(d8 .butter)and 1e6 or 0)+(d8 .star and 1e5 or 0)+E.rank(d8 .rar)*100-(d8 .ends-rc)
if not rd or Bh>Bf then rd,Bf=d8,Bh end end end return rd end function ad.due()return y.Shower and j.running and next(ad.drops)~=nil and not al()and ad.pick()~=nil
end function ad.grab()local bk,rf=ad.pick(),aD()if not(bk and rf)then return end ad.tried[bk.id]=(ad.tried[bk.id]or 0)+1
if o.hold then pcall(o.unpin,true)end a5(rf,bk.pos+Vector3 .new(0,eY(rf)+0.5,0))aG(function()return ad.mine==bk.id or al()~=nil or not ad.drops[bk.id]end,1.5)
if ad.mine==bk.id or al()then ad.got,ad.drops[bk.id]=ad.got+1,nil K(("GRABBED %s [%s]%s from the admin shower"):format(ax(ab(bk.butter)),bk.rar,bk.star and" (star)"or""))
elseif not ad.drops[bk.id]then ad.miss=ad.miss+1 end end local d9 local function Bi()if j.capHit then if y.AutoStart and H()-(j.capAt or 0)>300 then
j.capHit,j.placeFails=false,0 K("trying again after being stopped for 5 minutes")d9(true,true)else return nil,j.capMsg,"bad"
end end if j.busy then return nil,j.busyText,"ok"end if not aD()then return nil,"waiting for character","wait"end
if not j.plot or not j.plot.Parent then j.plot,j.padPart,j.sellSpot=dz(),nil,nil if not j.plot then return nil,"own plot not found yet","wait"end
end if not E.any()then return nil,"nothing ticked - pick a butter in the BUTTERS tab","bad"end local rg,Bj=gk()
local d_=al()if d_ then local c0=ax(ab(d_))if E.isLimited(d_)and not E.limitedHere()then return nil,("holding %s - Limited butters go to %s, never waxed or sold here"):format(c0,y.MainAccount),"wait"
end if not a3(d_)and not E.isLimited(d_)then local rh=(am.gift and ab(am.gift)==ab(d_)and H()-am.giftAt<600)and"gift"or"not ticked"
if not y.SellJunk then return nil,("holding %s (%s) - selling is off"):format(c0,rh),"bad"end if j.sellFails>=3 then
return nil,("holding %s (%s) - selling is not working, tap SELL"):format(c0,rh),"bad"end return"sell",("selling %s (%s)"):format(c0,rh),"warn"
end if y.NoWax and not(type(y.WaxOk)=="table"and y.WaxOk[ab(d_)])then return nil,("holding %s - no waxing on this account (it is given away)"):format(c0),"wait"end
if rg<1 then return nil,("holding %s - 0 free stations"):format(c0),"wait"end if J.glazeSoon()then return nil,("holding %s - glaze team is on for a wax that is finishing, placing right after"):format(c0),"wait"end
return"place",("waxing %s (%d free)"):format(c0,rg),"ok"end j.holding=false if y.Crates and not A.waiting and H()-(A.scanAt or 0)>1 and H()>(A.quietUntil or 0)then
A.scanAt=H()local ri=j.plot:FindFirstChild("CrateStand")if ri then for XI,hT in ipairs(ri:GetDescendants())do
if hT:IsA("ProximityPrompt")and hT.Enabled and ob(hT)then local cn=hT.ObjectText if cn==""then cn=eP(ri,"TitleLabel")or""end
if cn~=""and W.wanted(cn)then local N3=b7(cn):gsub("crate$","")local Bk for Bl in pairs(ac.members)do if b7(Bl)==N3 then Bk=Bl end end
A.waiting,A.at,A.title,A.prompt=true,H(),cn,hT A.data={name=(cn:gsub("%s","")),rarity=Bk,title=cn}K(cn.." found waiting on your stand")
end break end end end end local Bm=W.wanted(A.data and A.data.name)or W.wanted(A.title)if y.Crates and(A.on or A.waiting)and Bm then
local bD=A.title if H()<(A.ignoreUntil or 0)then return nil,("%s - its buttons do not respond to me, press Open yourself"):format(bD),"bad"
end if A.on then if j.crateFails>=3 then A.ignoreUntil,j.crateFails=H()+120,0 K("could not press the "..bD.." buttons 3 times - leaving it to you for 2 min")
return nil,("%s window open - press Open yourself"):format(bD),"bad"end if H()-A.lastFail<8 then return nil,("%s window open - could not press its buttons"):format(bD),"bad"
end if A.byYou and H()-A.openedAt<60 then return nil,("%s window is yours - tap Open or Discard (I step in after %ds)"):format(
bD,math.ceil(60-(H()-A.openedAt))),"idle"end return"cratesmart",("opening %s"):format(bD),"ok"end if A.at and H()-A.at>A.GIVEUP then
return"cratedrop",("%s could not be opened for %d min - discarding it so rolling goes on"):format(bD,math.floor(A.GIVEUP/60)),"bad"
end if A.summonFails>=3 then if H()-A.lastFail<45 then return nil,("%s waiting - could not open it (trying again in %ds)"):format(bD,
math.ceil(45-(H()-A.lastFail))),"bad"end A.summonFails,A.nearFails,A.prompt=0,0,nil K("trying the "..bD.." again")
end if H()-A.lastFail<8 then return nil,("%s waiting - retrying shortly"):format(bD),"wait"end return"cratesmart",("%s waiting - opening it%s"):format(bD,(A.learned and A.learned.mode~="window")and" directly"or""),"ok"
end if(A.on or A.waiting)and not Bm then local Bn=A.title..tostring(A.rolledAt)if A.told~=Bn then A.told=Bn K(A.title.." is not ticked - leaving it to the game")
end end if A.rolled and not A.waiting and H()-A.rolledAt<6 and W.wanted(A.rolled)then return nil,A.rolled.." rolled - waiting for it to land","wait"
end if rg<1 then j.matchSince=nil return nil,("0 free stations (%d/%d busy) - waiting for wax"):format(Bj,Bj),"wait"
end local rj=i0()if not rj then return nil,"BuyPrompt of RolledSquishyPlaceHolder missing","bad"end local fq=ca()
if fq and wx(fq.name)then j.matchSince=nil if not y.Crates then return nil,("%s on the pad - crate opening is off"):format(fq.name),"idle"end
if H()-A.lastFail<8 then return nil,("%s on the pad - could not open it"):format(fq.name),"bad"end if not wQ()then return nil,("%s rolled - waiting for it to land on the stand"):format(fq.name),"wait"end
return"cratewin",("%s on the pad - opening its window"):format(fq.name),"ok"end local c1=nS()if c1 .state~="match"then
j.matchSince=nil if c1 .state=="skip"and not rj.Enabled then return nil,c1 .text.." (sold out)","idle"end return nil,c1 .text,c1 .level
end if not rj.Enabled then j.matchSince=nil return nil,"target on pad but Buy is off","wait"end local fr=H()if fr<j.noCashUntil then
local Bo,N4=cH()if Bo then return nil,("cash short: have $%s, price ~$%s"):format(aS(Bo),aS(N4)),"bad"end return nil,(cH()and"cash short - have $%s, retry in %ds"or"buy did not go through - have $%s, again in %ds"):format(
aS(bw()),math.ceil(j.noCashUntil-fr)),cH()and"bad"or"wait"end if fr-j.lastBuyAt<y.BuyGap then return nil,"cooldown after last buy","wait"end
do local Bp,Bq=cH()if Bp then j.noCashUntil=fr+8 return nil,("cash short: have $%s, price %s - not buying"):format(aS(Bp),Bq==math.huge and"unreadable"or("~$"..aS(Bq))),"bad"
end end j.matchSince=j.matchSince or fr local Br=fr-j.matchSince if Br<y.Confirm then return nil,("confirming %s (%.2fs)"):format(c1 .shown,Br),"ok"end
return"buy",("buying %s via %s"):format(c1 .shown,c1 .src),"ok"end o.DEPTH=11 function o.pinTick()local Bs=o.hold
if not Bs then return end local rk=O.Character local rl=rk and rk:FindFirstChild("HumanoidRootPart")if not rl then return end
rl.CFrame=Bs rl.AssemblyLinearVelocity=Vector3 .new(0,0,0)for XJ,lf in ipairs(rk:GetChildren())do if lf:IsA("BasePart")and lf.CanCollide then o.noclip[lf]=true lf.CanCollide=false end
end end o.noclip=setmetatable({},{__mode="k"})function o.pin(N5,Bt)o.hold=N5 if Bt then o.surface=Bt end end function o.unpin(N6)
if not o.hold then return end o.hold=nil for Bu in pairs(o.noclip)do pcall(function()if Bu.Parent then Bu.CanCollide=true end end)end
o.noclip=setmetatable({},{__mode="k"})local Bv=aD()if Bv and o.surface and not N6 then a5(Bv,o.surface.Position,o.surface.Position+o.surface.LookVector)
ao(0.1)end end function o.home()local co,Bw=j.plot and j.plot:FindFirstChild("RolledSquishyPlaceHolder"),aD()
if not(co and co:IsA("BasePart")and Bw)then return nil end local Bx=uZ()or co.Position local lg=Vector3 .new(Bx.X-co.Position.X,0,Bx.Z-co.Position.Z)
lg=lg.Magnitude>0.1 and lg.Unit or Vector3 .new(0,0,1)local lh=co.Position+lg*6 local By=jD(lh.X,co.Position.Y,lh.Z,{co})
return CFrame.new(lh.X,(By and By.Y or co.Position.Y)+eY(Bw),lh.Z)end function o.ground(N7,Bz,N8)local rm,rn={O.Character},nil
for XK=1,12 do local ro=RaycastParams.new()ro.FilterType=Enum.RaycastFilterType.Exclude ro.FilterDescendantsInstances=rm
local li=aw:Raycast(Vector3 .new(N7,Bz,N8),Vector3 .new(0,-2000,0),ro)if not li then break end rn,Bz=li,li.Position.Y-0.05
rm[#rm+1]=li.Instance end return rn and rn.Position.Y end function o.parkHome()local rp=o.home()if not rp then return false end
local fs=rp.Position local N9=o.ground(fs.X,fs.Y+300,fs.Z)or(fs.Y-3)o.pin(CFrame.new(fs.X,N9-8,fs.Z),rp)return true
end o.GHOST={[0]={"GHOST: OFF","G: OFF"},{"GHOST: HELPS ONLY","G: HELP"},{"GHOST: FULL","G: FULL"}}function o.ghostMode()return y.Ghost and 2 or(y.GhostHelps and 1 or 0)end
function o.setGhost(lj)y.Ghost,y.GhostHelps=lj==2,lj==1 if lj<2 then task.spawn(function()while j.busy do ao(0.1)end
if o.ghostMode()<2 and o.hold and not N.home then pcall(o.unpin)end end)end o.paintGhost()K("ghost: "..o.GHOST[lj][1]:sub(8):lower())
end function o.cycleGhost()o.setGhost((o.ghostMode()+1)%3)end function o.parkTick()if not(y.Ghost and j.running)or o.hold or j.busy then return end
local N_=aD()if not N_ or P.seat()then return end o.parkHome()end P.n,P.fails,P.nextAt,P.msg,P.lost=0,0,0,"no campfire right now",0
function P.uid()local Oa,Ob=pcall(function()return O.UserId end)return Oa and Ob or 0 end function P.seat()local BA=aw:FindFirstChild("NightSeats")
if BA then for XL,rq in ipairs(BA:GetChildren())do if rq.Name=="LogSeat"and rq:GetAttribute("Occupant")==P.uid()then return rq end
end end local BB=O.Character local BC=BB and BB:FindFirstChildOfClass("Humanoid")local rr=BC and BC.SeatPart return(rr and rr.Name=="LogSeat")and rr or nil
end function P.logs()local BD=aw:FindFirstChild("NightSeats")local rs,rt={},{}for XM,ea in ipairs(BD and BD:GetChildren()or{})do
local ru=ea.Name=="LogSeat"and ea:FindFirstChildOfClass("ProximityPrompt")if ru then rs[#rs+1]=ea local rv=ea:GetAttribute("Occupant")
local Oc=(rv~=nil and rv~=0 and rv~="")or(ea:IsA("Seat")and ea.Occupant~=nil)if not Oc and ru.Enabled then rt[#rt+1]={st=ea,p=ru}end
end end return rs,rt end function P.due()if not(y.Campfire and j.running)or H()<P.nextAt then return false end
local Od=aw:FindFirstChild("NightSeats")if not Od then if P.wasOn then P.wasOn,P.fails,P.lost=false,0,0 end P.msg="no campfire now (weather events)"
return false end P.wasOn=true if P.seat()then P.sitAt=P.sitAt or H()P.msg=("at the campfire: +%s%% cash (jobs that walk wait)"):format(tostring(O:GetAttribute("CampfireBoost")or"?"))
return false end if P.sitAt then P.lost,P.sitAt=P.lost+1,nil if P.lost>=4 then P.nextAt,P.msg=H()+600,"kept losing the seat - leaving the campfire for 10 min"
K(P.msg)return false end end return true end function P.sit()local Oe,hU=aw:FindFirstChild("NightSeats"),aD()
if not Oe or not hU then return end local lk,hV=P.logs()if#lk==0 then local Of=aw:FindFirstChild("NightCampfire")
local Og,rw=pcall(function()return Of:GetPivot().Position end)if not Og then P.nextAt,P.msg=H()+10,"the campfire is not loaded yet"return end
o.unpin(true)pcall(function()O:RequestStreamAroundAsync(rw,3)end)a5(hU,rw+Vector3 .new(0,3,9),rw)aG(function()lk,hV=P.logs()return#lk>0 end,6)
if#lk==0 then P.nextAt,P.msg=H()+15,"the campfire's logs did not load - trying again soon"return end end local BE=hU.HumanoidRootPart.Position
if#hV==0 then P.nextAt,P.msg=H()+10,"the campfire is full - waiting for a log"return end table.sort(hV,function(Oh,Oi)return(Oh.st.Position-BE).Magnitude<(Oi.st.Position-BE).Magnitude end)
local rx,Oj=hV[1].st,hV[1].p o.unpin(true)local ft=rx:IsA("BasePart")and rx.CFrame or CFrame.new(rx:GetPivot().Position)
a5(hU,ft.Position+ft.LookVector*2+Vector3 .new(0,2.5,0),ft.Position)ao(0.25)local Ok=gD(Oj,function()return P.seat()~=nil end)
if not Ok then a5(hU,ft.Position+Vector3 .new(0,2,0),ft.Position+ft.LookVector)aG(function()return P.seat()~=nil end,1.5)
end if P.seat()then P.n,P.fails,P.sitAt=P.n+1,0,H()K(("SAT at the campfire (+%s%% cash)"):format(tostring(O:GetAttribute("CampfireBoost")or"?")))
else P.fails=P.fails+1 P.nextAt=H()+(P.fails>=3 and 60 or 5)P.msg="could not sit at the campfire"..(P.fails>=3 and" - trying again in a minute"or"")
if P.fails<=3 then K(P.msg)end end end Q.msg,Q.nextAt,Q.at,Q.pulls,Q.claims,Q.pullLeft,Q.collectLeft,Q.events="",0,0,0,0,0,0,{}
function Q.refresh()Q.at=H()local ry=ar:FindFirstChild("Remotes")if not ry then return end local hW,rz,fu=0,0,{}
local BF,fv=pcall(function()return ry.ClanRequest:InvokeServer("state")end)if BF and type(fv)=="table"and type(fv.data)=="table"then fv=fv.data end
local BG=BF and type(fv)=="table"and fv.tasks for XN,c2 in ipairs(BG and BG.list or{})do if not c2 .done and c2 .kind=="pull"then hW=math.max(hW,(c2 .goal or 0)-(c2 .progress or 0))end
if not c2 .done then fu[#fu+1]=("%s %d/%d"):format(tostring(c2 .text),c2 .progress or 0,c2 .goal or 0)end end
Q.events={}for XO,fw in ipairs(ry:GetChildren())do if fw:IsA("RemoteFunction")and fw.Name:match("^%u%a+Action$")and fw.Name~="CrateAction"and fw.Name~="AutoRollAction"then
local Ol,hX=pcall(function()return fw:InvokeServer("state")end)if Ol and type(hX)=="table"and hX.live==true and type(hX.quests)=="table"then
Q.events[#Q.events+1]={r=fw,st=hX}for XP,bl in ipairs(hX.quests)do if not bl.done and bl.kind=="pull"then hW=math.max(hW,(bl.goal or 0)-(bl.progress or 0))end
if not bl.done and bl.kind=="collect"then rz=math.max(rz,(bl.goal or 0)-(bl.progress or 0))end if not bl.done then fu[#fu+1]=("%s %d/%d"):format(tostring(bl.text),bl.progress or 0,bl.goal or 0)end
end end end end Q.pullLeft,Q.collectLeft=hW,rz Q.msg=#fu>0 and("open: "..table.concat(fu,", "))or"all quests done for today"
end function Q.claim()for XQ,hY in ipairs(Q.events)do local BH=hY.r.Name:gsub("Action$","")for XR,fy in ipairs(hY.st.quests)do
if fy.done and not fy.claimed then local Om,BI=pcall(function()return hY.r:InvokeServer("claimQuest",fy.id)end)
if Om and not(type(BI)=="table"and BI.ok==false)then Q.claims=Q.claims+1 K(("CLAIMED %s quest: %s (+%s)"):format(BH,tostring(fy.text),tostring(fy.points or fy.treats or"?")))
end ao(0.4)end end if hY.st.bonusReady==true then local On=pcall(function()return hY.r:InvokeServer("claimBonus")end)
if On then K(("CLAIMED %s daily quest bonus"):format(BH))end ao(0.4)end end end function Q.tick()if not(y.Quests and j.running)then
if Q.arPaused then Q.resume("quests switched off")end return end if H()-Q.at<(Q.pullLeft>0 and 20 or 90)then return end
Q.refresh()pcall(Q.claim)if Q.pullLeft<=0 and Q.arPaused then Q.resume("lever quests done")end end function Q.pullDue()
return y.Quests and j.running and Q.pullLeft>0 and H()>=Q.nextAt and not M.busy end function Q.lever()local BJ=j.plot and j.plot:FindFirstChild("Lever")
local rA=BJ and BJ:FindFirstChild("Wheel")return rA and rA:FindFirstChildWhichIsA("ProximityPrompt"),rA end function Q.resume(Oo)
Q.arPaused=false if Q.arWas then Q.arWas=false y.AutoRoll=true task.spawn(M.apply,Oo)end end function Q.pull()
local hZ,rB=Q.lever()if not hZ or not rB or not rB:IsA("BasePart")then Q.nextAt,Q.msg=H()+300,"your lever was not found"return end
if not Q.arPaused then Q.arPaused=true Q.arWas=y.AutoRoll if y.AutoRoll then y.AutoRoll=false M.apply("pulling the lever for a quest",true)
if M.isOn()then Q.nextAt=H()+30 return end end K(("QUEST: pulling the lever %d times (Auto Roll's own pulls do not count)"):format(Q.pullLeft))
end if not hZ.Enabled then Q.nextAt=H()+1 return end dI(rB,hZ)Q.asked=nil if not(type(fireproximityprompt)=="function"and pcall(fireproximityprompt,hZ))then wk(hZ)end
Q.pulls=Q.pulls+1 Q.pullLeft=Q.pullLeft-1 ao(0.6)if Q.asked then Q.nextAt=H()+600 K(("QUEST: the game asks before rolling away your %s - not pulling for 10 min"):format(tostring(Q.asked)))
Q.resume("a butter the game wants kept is on the pad")return end Q.nextAt=H()+2.5 if Q.pullLeft<=0 then Q.at=0 end
end N.skip,N.skipN,N.n,N.calls,N.fails,N.nextAt,N.msg,N.tries={},0,0,0,0,0,"off",{}function N.can(c3,Op)local rC=c3:GetAttribute("PourOwner")
if type(rC)~="number"or rC==D.uid or not c3:GetAttribute("HasSquishy")then return false end if c3:GetAttribute("PourLong")~=true or c3:GetAttribute("PourFull")==true then return false end
local rD=c3:GetAttribute("PourId")if rD==nil or N.skip[rD]then return false end local BK,rE,Oq=c3:GetAttribute("Helpers"),0,tostring(D.uid)
if type(BK)=="string"then for Or in BK:gmatch("[^,%s]+")do rE=rE+1 if Or==Oq then return false end end end if rE>=6 then return false end
local ll=J.left(c3)if not ll then local BL=tonumber(c3:GetAttribute("PourEnd"))ll=BL and(BL-Op)end if not ll or ll<=75 then return false end
local rF=game:GetService("Players"):GetPlayerByUserId(rC)if not rF or rF:GetAttribute("WaxHelpOff")==true then return false end
return true,rF,rD end function N.list()local rG,Os={},D.srv()local BM=aw:FindFirstChild("Plots")for XS,BN in ipairs(BM and BM:GetChildren()or{})do
local BO=BN~=j.plot and BN:FindFirstChild("WaxStations")for XT,rH in ipairs(BO and BO:GetChildren()or{})do local Ot,Ou,Ov=N.can(rH,Os)
local rI=Ot and rH:FindFirstChild("SquishyPlaceHolder")if rI and rI:IsA("BasePart")then rG[#rG+1]={st=rH,p=Ou,id=Ov,part=rI}end
end end return rG end function N.due()local BP=(y.MemLimit or 0)>0 and math.floor(y.MemLimit*0.72)or 900 if y.Help and j.running and H()>=N.nextAt and(o.mem or 0)>BP then
N.nextAt,N.msg=H()+30,("paused - memory %d MB > %d MB (helps load other bases)"):format(o.mem,BP)return false
end return y.Help and j.running and H()>=N.nextAt end function N.skipIt(BQ,BR)N.skip[BQ],N.skipN=BR,N.skipN+1
if N.skipN>600 then N.skip,N.skipN,N.tries={[BQ]=BR},1,{}end end function N.goHome()local lm,c4=aD(),N.home N.home=nil
if not(lm and c4)then return end if y.Ghost and not P.seat()then o.unpin(true)if not o.parkHome()then pcall(a5,lm,c4 .Position,c4 .Position+c4 .LookVector)end
elseif o.hold or(lm.HumanoidRootPart.Position-c4 .Position).Magnitude>20 then o.unpin(true)pcall(a5,lm,c4 .Position,c4 .Position+c4 .LookVector)
end end function N.step()local rJ,h0=N.list(),aD()if#rJ==0 or not h0 then N.nextAt=H()+15 N.msg=("helped %d waxes here%s | none to help right now"):format(N.n,N.calls>0 and(", "..N.calls.." for the guild")or"")
N.goHome()return end local BS=h0 .HumanoidRootPart local BT=BS.Position table.sort(rJ,function(Ow,Ox)return(Ow.part.Position-BT).Magnitude<(Ox.part.Position-BT).Magnitude end)
local bE=rJ[1]N.home=N.home or(o.hold and o.surface)or BS.CFrame local c5=bE.part local h1=(c5 .Position+bE.st:GetPivot().Position)/2
local ln=N.tries[bE.id]or 0 if(y.Ghost or y.GhostHelps)and ln==0 and not P.seat()then o.pin(c5 .CFrame,N.home)
else o.unpin(true)local rK=ln==0 and jD(h1 .X,c5 .Position.Y,h1 .Z,{c5})if rK and math.abs(rK.Y-c5 .Position.Y)<8 then
a5(h0,Vector3 .new(h1 .X,rK.Y+eY(h0),h1 .Z),c5 .Position)else a5(h0,c5 .Position+Vector3 .new(0,c5 .Size.Y/2+3,0),h1)
end end ao(0.3)local h2=ar:FindFirstChild("Remotes")h2=h2 and h2:FindFirstChild("ClanRequest")if not h2 then N.nextAt,N.msg=H()+60,"the game's help remote is missing"return end
local lo,cp=pcall(function()return h2:InvokeServer("help",bE.st:GetAttribute("PourOwner"),tonumber(bE.st.Name))end)
if lo and type(cp)=="table"and cp.ok then N.n,N.fails=N.n+1,0 N.skipIt(bE.id,"helped")K(("HELPED %s's wax (station %s)"):format(bE.p.DisplayName,bE.st.Name))
N.msg=("helped %d waxes here%s"):format(N.n,N.calls>0 and(", "..N.calls.." for the guild")or"")elseif lo and type(cp)=="table"and tostring(cp.reason or""):lower():find("walk up",1,true)and ln<2 then
N.tries[bE.id]=ln+1 N.nextAt=H()+0.3 elseif lo and type(cp)=="table"and tostring(cp.reason or""):lower():find("moment",1,true)then
N.waits=(N.waits or 0)+1 N.nextAt=H()+1.6 else local BU=(lo and type(cp)=="table"and tostring(cp.reason or"refused"))or("error: "..tostring(cp))
N.skipIt(bE.id,BU)N.fails=N.fails+1 if N.fails<=3 then K(("help refused for %s's wax: %s"):format(bE.p.DisplayName,BU))end
if N.fails>=5 then N.fails,N.nextAt,N.msg=0,H()+60,"the server keeps refusing helps - trying again in a minute"
N.goHome()end end N.nextAt=math.max(N.nextAt,H()+1.2)end function N.onCall(cq)if not y.HelpGuild or type(cq)~="table"or cq.p~="help"or cq.mine or cq.u==D.uid or not cq.u then return end
task.delay(1+math.random()*2,function()if not(j.alive and y.HelpGuild)then return end local h3=ar:FindFirstChild("Remotes")
h3=h3 and h3:FindFirstChild("ClanRequest")if not h3 then return end local BV,h4=pcall(function()return h3:InvokeServer("callHelp",cq.u)end)
local BW=tostring(cq.n or cq.un or cq.u)if BV and type(h4)=="table"and h4 .ok then N.calls=N.calls+1 K(("HELPED guildmate %s's wax from here (their call)"):format(BW))
else K(("guild call from %s: %s"):format(BW,(BV and type(h4)=="table"and tostring(h4 .reason or"refused"))or tostring(h4)))
end end)end local function a0(Oy,BX,...)if j.busy then return end j.busy,j.busyText=true,Oy if o.hold and BX~=N.step then pcall(o.unpin)end
local Oz=j.gen local OA,BY=pcall(BX,...)if j.gen~=Oz then return end j.busy,j.busyText=false,""if not OA and BY~=m7 then K("ERR "..tostring(BY))end
end local function OB()if y.Campfire and P.seat()then if A.at and P.tickAt then A.at=A.at+(H()-P.tickAt)end P.tickAt=H()
P.due()j.reason,j.level=P.msg,"ok"return end P.tickAt=nil local bm,OC,OD=Bi()j.reason,j.level=OC,OD if bm=="place"then a0("waxing...",J.place)
elseif bm=="crate"then a0("opening crate...",e3,true)elseif bm=="cratesmart"then a0("opening crate...",A.smart)
elseif bm=="cratewin"then a0("opening the crate window...",od)elseif bm=="nocrate"then a0("discarding crate...",e3,false)
elseif bm=="cratedrop"then a0("discarding a crate that would not open...",A.drop)elseif bm=="sell"then a0("selling...",qE)
elseif bm=="buy"then a0("buying...",wn,false)elseif not bm and not j.matchSince and ad.due()then a0("grabbing a butter from the admin shower...",ad.grab)
elseif not bm and not j.matchSince and P.due()then a0("sitting at the campfire...",P.sit)elseif not bm and not j.matchSince and Q.pullDue()and not al()and not(ca()and a3(ca().name))then
a0("pulling the lever for a quest...",Q.pull)elseif y.Collect and not j.matchSince and H()-j.lastCollect>=(Q.collectLeft>0 and y.Quests and math.min(y.Every,15)or y.Every)then
a0("collecting money...",Ny)elseif not bm and not j.matchSince and N.due()then a0("helping a wax...",N.step)elseif N.home and not y.Help then
a0("coming back...",N.goHome)elseif not j.busy then o.parkTick()end end function d9(lp,OE)if lp==j.running then return end
j.running=lp if not OE then y.AutoStart=lp end if lp then j.capHit,j.placeFails,j.cashFails,j.sellFails,j.crateFails=false,0,0,0,0
A.lastFail,A.summonFails,A.ignoreUntil=0,0,0 j.noCashUntil,j.matchSince=0,nil j.lastCollect=H()j.plot=dz()or j.plot
K("START")else j.reason="stopped"K("STOP")end end do local bU=eU(aE.auto)if bU==nil then bU=eU(aE.autoOld)end
if type(bU)=="string"then bU=bU:gsub("%s+$","")if bU~=""then j.autoload=bU local OF=nL(bU)K(OF and("loaded config "..bU)or("config "..bU.." could not be loaded"))
end end end local function aa(OG,OH,OI)return Color3 .fromRGB(OG,OH,OI)end local z={win=aa(28,27,25),side=aa(22,21,19),surf=aa(40,39,35),ctl=aa(54,52,47),ctl2=aa(68,65,57),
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
local BZ,B0,B1,B2=Enum.Font.BuilderSansExtraBold,Enum.Font.BuilderSansBold,Enum.Font.BuilderSansMedium,Enum.Font.BuilderSans
if not(BZ and B0 and B1 and B2)then error("none")end as.x,as.b,as.m,as.r=BZ,B0,B1,B2 end)then c.face="Gotham"
for XU,B3 in pairs(c.KIND)do B3[2]=math.max(12,math.floor(B3[2]*0.83+0.5))end end pcall(function()local B4=Enum.Font.RobotoMono if B4 then as.mono=B4 end end)
pcall(function()local B5="rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json"
c.iconR,c.iconB=Font.new(B5,Enum.FontWeight.Regular),Font.new(B5,Enum.FontWeight.Bold)end)pcall(function()c.TS=game:GetService("TweenService")end)
local function V(OJ,OK,OL)local OM,rL=pcall(Instance.new,OJ)if not OM then j.uiErrs=j.uiErrs+1 return nil end
for ON,OO in pairs(OK)do if not pcall(function()rL[ON]=OO end)then j.uiErrs=j.uiErrs+1 end end rL.Parent=OL return rL
end function c.put(fz,rM)if not fz or c.shown[fz]==rM then return end c.shown[fz]=rM fz.Text=rM if c.sw[fz]then c.skin(fz)end
end function c.prop(h6,fA,rN,lq)if not h6 then return end local h7=c.was[h6]if not h7 then h7={}c.was[h6]=h7 end
if lq==nil then lq=rN end if h7[fA]==lq then return end h7[fA]=lq if c.anim and c.anim>0 and c.TS and(fA=="Position"or fA=="BackgroundTransparency")then
c.anim=c.anim-1 local OP=pcall(function()c.TS:Create(h6,TweenInfo.new(0.12),{[fA]=rN}):Play()end)if OP then return end
end h6[fA]=rN end function c.fresh(B6)for XV,OQ in ipairs(c.conns[B6]or{})do pcall(function()OQ:Disconnect()end)end
c.conns[B6]={}end function c.on(OR,OS)local rO=OR:Connect(OS)if c.scope then table.insert(c.conns[c.scope],rO)else aA(rO)end
return rO end function c.lockOf(OT)local B7=c.nameOf[OT]return B7 and c.locks[B7]or nil end local function ae(B8,OU)
c.on(B8 .MouseButton1Click,function()local B9=c.lockOf(B8)if B9 then c.toast(B9,"lock")return end OU()end)end
c.SIZES={Compact={640,460},Normal={760,540},Large={760,540}}local lr=aw.CurrentCamera local function rP()local OV,ls=pcall(function()return lr and lr.ViewportSize end)
if OV and ls and ls.X>50 and ls.Y>50 then return ls end end function c.measure()local bn=rP()or{X=1280,Y=800}
local aj={vw=bn.X,vh=bn.Y,scale=1,phone=bn.X<900 or bn.Y<500}if aj.phone then aj.w=math.min(math.clamp(math.floor(bn.X*0.75),math.min(420,bn.X-16),640),bn.X-16)
aj.h=math.clamp(bn.Y-16,200,480)aj.side,aj.top,aj.pad,aj.spad,aj.gap,aj.icons,aj.nav=52,48,14,14,10,true,8 else
local B_=c.SIZES[j.winSize]or c.SIZES.Normal aj.w,aj.h=math.min(B_[1],bn.X-24),math.min(B_[2],bn.Y-24)if j.winSize=="Large"then
aj.scale=math.clamp(math.min((bn.X-24)/aj.w,(bn.Y-24)/aj.h),1,1.2)end aj.icons=j.winSize=="Compact"aj.side,aj.top,aj.pad,aj.spad,aj.gap,aj.nav=aj.icons and 52 or 176,56,20,16,12,12
end aj.inner=aj.w-aj.side-2*aj.pad aj.sinner=aj.inner-2*aj.spad c.KIND.title[2],c.KIND.num[2]=aj.phone and 22 or 24,aj.phone and 23 or 26
c.L=aj return aj end c.ADV="2326425455845527313144572639263155355253565253485353262757575745836056626151506363234958487764655465555555636085595954313131403929485249525032535121214721755151525233462951497047494737293757"
function c.wide(Ca,OW)local Cb,rQ=c.KIND[OW]or c.KIND.body,0 for OX=1,#Ca do local lt=Ca:byte(OX)-32 rQ=rQ+((lt>=0 and lt<95)and tonumber(c.ADV:sub(2*lt+1,2*lt+2))or 50)/100
end return math.ceil(rQ*Cb[2]*(Cb[1]=="b"and 1.03 or 1)*(c.face=="Gotham"and 1.32 or 1))end local function ag(Cc,OY)V("UICorner",{CornerRadius=UDim.new(0,OY or 9)},Cc)return Cc end
function c.edge(OZ)return V("UIStroke",{Color=z.black,Thickness=1,Transparency=0.65,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},OZ)end
function c.pad(O0,Cd,Ce,O1,O2)return V("UIPadding",{PaddingLeft=UDim.new(0,Cd or 0),PaddingTop=UDim.new(0,Ce or 0),
PaddingRight=UDim.new(0,O1 or Cd or 0),PaddingBottom=UDim.new(0,O2 or Ce or 0)},O0)end function c.list(O3,O4)
return V("UIListLayout",{Padding=UDim.new(0,O4 or 0),SortOrder=Enum.SortOrder.LayoutOrder,FillDirection=Enum.FillDirection.Vertical},O3)
end function c.nextIn(Cf)local Cg=(c.ord[Cf]or 0)+1 c.ord[Cf]=Cg return Cg end function c.box(O5,O6,O7,h8,h9,Ch,Ci)
local Cj=V("Frame",{Position=UDim2 .new(0,O6,0,O7),Size=UDim2 .new(type(h8)=="table"and h8[1]or 0,type(h8)=="table"and h8[2]or h8,
type(h9)=="table"and h9[1]or 0,type(h9)=="table"and h9[2]or h9),BackgroundColor3=Ch or z.surf,BackgroundTransparency=Ch and 0 or 1,BorderSizePixel=0},O5)
if Ci then ag(Cj,Ci)end return Cj end function c.tx(O8,O9,O_,Pa,Pb,Pc,Pd)local Ck=c.KIND[O_]return V("TextLabel",{Text=O9 or"",Font=as[Ck[1]],TextSize=Ck[2],TextColor3=Pa or z.t1,BackgroundTransparency=1,
BorderSizePixel=0,Position=Pb or UDim2 .new(0,0,0,0),Size=Pc or UDim2 .new(1,0,1,0),TextWrapped=false,TextTruncate=Enum.TextTruncate.AtEnd,TextYAlignment=Enum.TextYAlignment.Center,
TextXAlignment=Pd and Enum.TextXAlignment.Right or Enum.TextXAlignment.Left},O8)end function c.rich(rR)if rR then rR.RichText=true end return rR end
function c.part(Pe,Pf,rS)local rT=c.KIND[Pf]return('<font face="%s%s" size="%d" color="rgb(%d,%d,%d)">%s</font>'):format(c.face,rT[1]=="b"and"Bold"or(rT[1]=="m"and"Medium"or""),rT[2],
math.floor(rS.R*255+0.5),math.floor(rS.G*255+0.5),math.floor(rS.B*255+0.5),Pe)end function c.icon(Pg,Ph,rU,Pi,Pj,Pk)
local lu=V("TextLabel",{Text=Ph,TextSize=rU,TextColor3=Pi,BackgroundTransparency=1,BorderSizePixel=0,Position=Pj,Size=UDim2 .new(0,rU,0,rU),Visible=false},Pg)
if lu and c.iconR then lu.Visible=pcall(function()lu.FontFace=Pk and c.iconB or c.iconR end)end return lu end
function c.dotAt(Pl,Pm,Pn,rV,Po)return c.box(Pl,Pm,Pn,rV or 8,rV or 8,Po or z.t3,math.ceil((rV or 8)/2))end function c.logo(Cl,Cm,Cn,fB)
local Co=fB and 22 or 16 c.box(Cl,Cm,Cn,fB and 19 or 14,Co,z.butter,fB and 5 or 4)c.box(Cl,Cm+(fB and 21 or 16),Cn,fB and 7 or 5,Co,z.butter,fB and 3 or 2)
end function c.btn(Pp,Cp,aN)aN=aN or{}local Cq=aN.small and"smallb"or"bodyb"local Cr=aN.big and 20 or(aN.small and 12 or 14)
local Cs=aN.w or(c.wide(Cp,Cq)+2*Cr+(aN.icon and 26 or 0))local Ct=aN.big and 44 or(aN.small and 32 or 36)local eb=V("TextButton",{Text=Cp,Font=as.b,TextSize=c.KIND[Cq][2],AutoButtonColor=true,BorderSizePixel=0,
BackgroundColor3=aN.kind=="main"and z.butter or z.ctl,BackgroundTransparency=aN.kind=="text"and 1 or 0,TextColor3=(aN.kind=="main"and z.ink)or(aN.kind=="danger"and z.bad)or(aN.kind=="text"and z.t2)or z.t1,
Size=UDim2 .new(0,Cs,0,Ct)},Pp)ag(eb,aN.big and 11 or 9)if aN.icon then eb.TextXAlignment=Enum.TextXAlignment.Left
c.pad(eb,Cr+26,0,0,0)c.ic[eb]=c.icon(eb,aN.icon,18,eb.TextColor3,UDim2 .new(0,-26,0.5,-9))end return eb,Cs,Ct
end function c.iconBtn(Pq,rW,Pr,Ps,Cu)local lv=V("TextButton",{Text=c.iconR and""or(rW=="x"and"X"or(rW=="minus"and"-"or"o")),Font=as.b,TextSize=16,TextColor3=z.t2,
Position=UDim2 .new(1,Pr,0,Ps),Size=UDim2 .new(0,32,0,32),BackgroundColor3=z.ctl,BackgroundTransparency=Cu and 0 or 1,
BorderSizePixel=0,AutoButtonColor=true},Pq)ag(lv,8)c.ic[lv]=c.icon(lv,rW,18,Cu and z.t1 or z.t2,UDim2 .new(0,7,0,7))
return lv end function c.field(Pt,Pu,Pv,Pw,Cv)local lw=V("TextBox",{Text=Pu,PlaceholderText=Pv or"",Size=UDim2 .new(0,Pw,0,36),BackgroundColor3=z.well,BorderSizePixel=0,
Font=as.m,TextSize=c.KIND.body[2],TextColor3=z.t1,PlaceholderColor3=z.t3,ClearTextOnFocus=false,TextTruncate=Enum.TextTruncate.AtEnd,
TextXAlignment=Enum.TextXAlignment.Left},Pt)ag(lw,9)c.pad(lw,12,0,12,0)if Cv then c.tx(lw,Cv,"small",z.t3,nil,nil,true)end
return lw end function c.put2(Cw,Px)local Py,Pz=pcall(function()return Cw:IsFocused()end)if not(Py and Pz)then c.put(Cw,Px)end
end function c.commit(bo,PA,rX)c.on(bo.FocusLost,function()if c.lockOf(bo)then c.shown[bo]=nil c.put(bo,rX())return end
local PB,PC=PA(bo.Text)c.shown[bo]=nil if PB then c.put(bo,rX())c.saveSoon()return end c.toast(PC or"That is not a number I can use","warn")
bo.TextColor3=z.bad task.delay(0.8,function()if j.alive and bo.Parent then bo.TextColor3=z.t1 c.shown[bo]=nil c.put(bo,rX())end
end)end)end function c.sect(Cx,Cy,Cz)local CA=V("Frame",{Size=UDim2 .new(1,0,0,26),BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=c.nextIn(Cx)},Cx)
local rY=c.wide(Cy,"sec")+8 c.tx(CA,Cy,"sec",z.t1,UDim2 .new(0,0,0,7),UDim2 .new(0,rY,0,19))if Cz then return c.tx(CA,Cz,"tiny",z.t2,UDim2 .new(0,rY,0,9),UDim2 .new(1,-rY,0,16),true)end
end function c.surf(CB,PD,PE)local lx=V("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=z.surf,BorderSizePixel=0,
LayoutOrder=c.nextIn(CB)},CB)ag(lx,12)c.list(lx,PE)c.pad(lx,c.L.spad,PD or 4)return lx end function c.plain(CC,PG,rZ)
local CD=V("Frame",{Size=UDim2 .new(1,0,0,PG),BackgroundColor3=rZ or z.win,BackgroundTransparency=rZ and 0 or 1,BorderSizePixel=0,
LayoutOrder=c.nextIn(CC)},CC)if rZ then ag(CD,12)end return CD end function c.hair(PH,PI)if PI>1 then c.box(PH,0,0,{1,0},1,z.hair)end end
function c.note(PJ,PK,r0,PL)local r1=c.plain(PJ,18)local PM=r0 and c.icon(r1,r0,16,z.t3,UDim2 .new(0,c.L.spad,0,1))or c.dotAt(r1,c.L.spad,5,8,PL or z.t3)
return c.tx(r1,PK,"small",z.t2,UDim2 .new(0,c.L.spad+17+(r0 and 8 or 0),0,0),UDim2 .new(1,-(2*c.L.spad+17),1,0)),PM
end function c.kvRow(CE,PN,ec)local CG=c.nextIn(CE)local r2=V("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,BorderSizePixel=0,
LayoutOrder=CG},CE)c.hair(r2,CG)ec=ec or 104 local CH=ec>0 and c.tx(r2,PN,"smallm",z.t1,UDim2 .new(0,0,0,9),UDim2 .new(0,ec,0,16))or nil
if not CH then ec=-12 end local fC=c.tx(r2,"","small",z.t2,UDim2 .new(0,ec+12,0,0),UDim2 .new(1,-(ec+12),0,34))
fC.AutomaticSize,fC.TextWrapped,fC.TextTruncate,fC.TextYAlignment=Enum.AutomaticSize.Y,true,Enum.TextTruncate.None,Enum.TextYAlignment.Top
c.pad(fC,0,9,0,9)return fC,CH end function c.empty(PO,PP)local CI=c.surf(PO,14)local ly=c.tx(CI,PP,"small",z.t2,nil,UDim2 .new(1,0,0,16))
ly.TextWrapped,ly.TextTruncate,ly.AutomaticSize=true,Enum.TextTruncate.None,Enum.AutomaticSize.Y return ly,CI
end function c.stats(PQ,PR,CJ)local CK=c.L local r3=c.plain(PQ,CJ and 70 or 50)local CL,lz={},{0,0.355,0.73}for fD,PS in ipairs(PR)do
local PT=((lz[fD+1]or 1)-lz[fD])local CM,lA=UDim2 .new(lz[fD],CK.spad*(1-lz[fD]),0,0),nil lA=function(PU)return UDim2 .new(PT,-(fD==3 and CK.spad*0.27 or 12),0,PU)end
local function r4(PV)return UDim2 .new(CM.X.Scale,CM.X.Offset,0,PV)end local r5={k=c.tx(r3,PS,"small",z.t2,r4(2),lA(16)),v=c.rich(c.tx(r3,"-","num",z.t1,r4(20),lA(28)))}
r5 .v.TextTruncate=Enum.TextTruncate.None if CJ then r5 .f=c.tx(r3,"","tiny",z.t2,r4(51),lA(16))end CL[fD]=r5
end return CL end function c.srow(CN,PW,PY,lB)lB=lB or{}local CO=c.nextIn(CN)local lC=V("TextButton",{Name="Row",Text="",TextTransparency=1,TextSize=8,Font=as.r,Size=UDim2 .new(1,0,0,56),
BackgroundColor3=z.surf,BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,LayoutOrder=CO},CN)c.hair(lC,CO)
local r6={b=lC,page=c.scope,ctl={},wide=lB.wide==true and c.L.phone,grow=lB.grow~=false,subText=PY,subCol=z.t2}
r6 .title=c.tx(lC,PW,"body",z.t1)c.sw[lC]=r6 return r6 end function c.add(CP,CQ,PZ,P0)CP.ctl[#CP.ctl+1]={CQ,PZ,P0}return CQ end
function c.geo(ah)local lD,CS,CT=0,#ah.ctl,ah.wide and 8 or 16 for P1,P2 in ipairs(ah.ctl)do lD=lD+P2[2]+(P1>1 and CT or 0)end
local r7=(ah.wide or CS==0)and c.L.sinner or c.L.sinner-lD-16 local fE=ah.locked or ah.subText local r8=ah.locked and c.iconR and 20 or 0
local lE=(fE and ah.grow and c.wide(fE,"tiny")>r7-r8)and 2 or 1 local lF=fE and(20+16*lE)or 19 local CU=ah.wide and(lF+20+(CS>0 and 44 or 0))or math.max(56,lF+20)
local h_=ah.wide and 10 or math.floor((CU-lF)/2)ah.b.Size=UDim2 .new(1,0,0,CU)ah.title.Position,ah.title.Size=UDim2 .new(0,0,0,h_),UDim2 .new(0,r7,0,19)
if fE and not ah.sub then ah.sub=c.tx(ah.b,"","tiny",z.t2)end if ah.sub then ah.sub.Visible=fE~=nil ah.sub.Position,ah.sub.Size=UDim2 .new(0,r8,0,h_+20),UDim2 .new(0,r7-r8,0,16*lE)
ah.sub.TextWrapped,ah.sub.TextYAlignment=lE>1,lE>1 and Enum.TextYAlignment.Top or Enum.TextYAlignment.Center c.put(ah.sub,fE or"")
c.prop(ah.sub,"TextColor3",ah.locked and z.t2 or ah.subCol)end if ah.locked and not ah.lockI then ah.lockI=c.icon(ah.b,"lock-closed",14,z.t2,UDim2 .new(0,0,0,h_+21))end
if ah.lockI then ah.lockI.Visible,ah.lockI.Position=ah.locked~=nil and c.iconR~=nil,UDim2 .new(0,0,0,h_+21)end
local lG=ah.wide and 0 or-lD for XW,lH in ipairs(ah.ctl)do lH[1].Position=ah.wide and UDim2 .new(0,lG,0,h_+lF+8+math.floor((36-lH[3])/2))or UDim2 .new(1,lG,0.5,-math.floor(lH[3]/2))
lG=lG+lH[2]+CT end return ah.b end function c.sub(be,ia,r9)if not be then return end if be.subText==ia and be.subCol==(r9 or z.t2)then return end
if be.locked or(be.subText==nil)~=(ia==nil)then be.subText,be.subCol=ia,r9 or z.t2 c.geo(be)return end be.subText,be.subCol=ia,r9 or z.t2
c.put(be.sub,ia)c.prop(be.sub,"TextColor3",be.subCol)end c.OFF={OFF=true,GAME=true,["ALL DRAWN"]=true}function c.skin(CV)
local aJ=c.sw[CV]if not aJ then return end local r_=tostring(CV.Text or""):match(":%s*(.-)%s*$")or""local ed=aJ.locked and 0.45 or 0
if aJ.pill then local lI=r_~=""and not c.OFF[r_]c.prop(aJ.pill,"BackgroundColor3",lI and z.t1 or z.ctl)c.prop(aJ.knob,"BackgroundColor3",lI and z.win or z.t3)
c.prop(aJ.knob,"Position",UDim2 .new(0,lI and 19 or 3,0,3),lI)c.prop(aJ.pill,"BackgroundTransparency",ed)c.prop(aJ.knob,"BackgroundTransparency",ed)
end if aJ.opts then c.prop(aJ.track,"BackgroundTransparency",ed)for P3,sa in pairs(aJ.opts)do local CW=P3==r_
c.prop(sa,"BackgroundTransparency",CW and ed or 1)c.prop(sa,"TextColor3",CW and z.t1 or z.t2)c.prop(sa,"TextTransparency",ed)
end end if aJ.box then c.prop(aJ.box,"BackgroundTransparency",ed)c.prop(aJ.box,"TextTransparency",ed)pcall(function()aJ.box.TextEditable=aJ.locked==nil end)
end c.prop(aJ.title,"TextColor3",aJ.locked and z.t2 or z.t1)end function c.switch(P4,P5,P6,P7,lJ)local cr=c.srow(P4,P6,P7,lJ)
if lJ and lJ.pre then lJ.pre(cr)end cr.pill=c.add(cr,ag(c.box(cr.b,0,0,40,24,z.ctl),12),40,24)cr.knob=ag(c.box(cr.pill,3,3,18,18,z.t3),9)
c.geo(cr)c.put(cr.b,P5)return cr.b end function c.segs(P8,P9,P_,Qa,Qb,Qc,Qd)local bp=c.srow(P8,P_,Qa,Qd)local ib=3
bp.track,bp.opts=ag(c.box(bp.b,0,0,10,34,z.well),9),{}for Qe,lK in ipairs(Qb)do local CX=c.wide(lK[1],"smallm")+22
local sb=V("TextButton",{Text=lK[1],Font=as.m,TextSize=c.KIND.smallm[2],TextColor3=z.t2,BackgroundColor3=z.ctl2,
BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=true,Position=UDim2 .new(0,ib,0,3),Size=UDim2 .new(0,CX,0,28)},bp.track)
ag(sb,7)bp.opts[lK[2]]=sb ib=ib+CX c.on(sb.MouseButton1Click,function()local CY=c.lockOf(bp.b)if CY then c.toast(CY,"lock")return end
c.did(function()Qc(Qe,lK[2])end)end)end bp.track.Size=UDim2 .new(0,ib+3,0,34)c.add(bp,bp.track,ib+3,34)c.geo(bp)
c.put(bp.b,P9)return bp.b end function c.chip(Qf,Qg,Qh,Qi)local CZ=V("TextButton",{Text=Qg,Font=as.m,TextSize=c.KIND.smallm[2],TextColor3=z.t2,BackgroundColor3=z.surf,BorderSizePixel=0,
AutoButtonColor=true,Position=UDim2 .new(1,Qh,0,2),Size=UDim2 .new(0,Qi,0,32)},Qf)ag(CZ,8)return CZ end function c.lit2(C0,C1)
c.prop(C0,"BackgroundColor3",C1 and z.ctl2 or z.surf)c.prop(C0,"TextColor3",C1 and z.t1 or z.t2)end function c.sync(C2)
local C3,C4=c.def[C2],rawget(c,C2)if C3 and C4 then c.put(C4,C3 .get())end end function c.syncPage(Qj)for XX,C5 in ipairs(c.names[Qj]or{})do if c.def[C5]then c.sync(C5)end end end
function c.syncAll()for Qk in pairs(c.built)do c.syncPage(Qk)end end function c.did(Ql)c.anim=2 local C6,Qm=pcall(Ql)
if C6 then pcall(c.syncAll)end c.anim=nil if not C6 then K("UI ERR "..tostring(Qm))end if c.paintNow then pcall(c.paintNow)end
c.saveSoon()end function c.saveSoon()j.saveDue=H()+2.5 if j.savePend then return end j.savePend=true task.spawn(function()
while j.alive and H()<j.saveDue do task.wait(0.3)end j.savePend=false if not j.alive or not j.autoload or j.autoload==""then return end
local c6=c.tm()if c6 and not c.stopped(c6)and type(c6 .hk)=="table"and c6 .hk.saveAt then c6 .hk.saveAt=0 return end
local Qn,C7=j.config,y.AutoStart if C7==false and not j.autoTap then local Qo=(eU(aE.cfg.."/"..j.autoload..".txt")or""):match("B|AutoStart|(%d)")
y.AutoStart=Qo~="0"end if c6 and type(c6 .uiSave)=="function"then pcall(c6 .uiSave,j.autoload)else pcall(eV,j.autoload)end
y.AutoStart,j.config=C7,Qn end)end function c.managed(sc,C8)local lL=type(sc)=="string"and sc or c.nameOf[sc]
if not lL then return false end if c.locks[lL]==C8 then return true end c.locks[lL]=C8 c.lockShow(lL)return true
end function c.lockShow(sd)local C9=rawget(c,sd)local ie=C9 and c.sw[C9]if ie and ie.locked~=c.locks[sd]then ie.locked=c.locks[sd]c.geo(ie)c.skin(ie.b)end
end function c.tm()local se=aB.SAB_TEAM return type(se)=="table"and se.alive==true and se or nil end function c.stopped(sf)
if not sf or type(sf.userStop)~="function"then return false end local Qp,Qq=pcall(sf.userStop)return Qp and Qq==true
end function c.isOn()return j.running or(y.AutoStart and not j.capHit and c.tm()~=nil)end function c.toggleRun()
j.autoTap=nil if not c.isOn()then j.stopAsk=nil d9(true)else j.stopAsk=true if j.running then d9(false)else y.AutoStart,j.reason=false,"stopped"K("STOP")end
end if c.paintNow then pcall(c.paintNow)end end function c.holdStop()if not j.stopAsk then return end if y.AutoStart then j.stopAsk=nil elseif j.running then d9(false)end
end function c.teamSync()local fF=c.tm()local C_=c.stopped(fF)if fF==c.teamSeen and C_==c.stopSeen then return end
c.teamSeen,c.stopSeen=fF,C_ for XY,Qr in ipairs(c.copyKeys(c.locks))do c.managed(Qr,nil)end if fF and type(fF.managedUI)=="function"then pcall(fF.managedUI,c)end
end function c.copyKeys(Qs)local sh={}for Qt in pairs(Qs)do sh[#sh+1]=Qt end return sh end function c.money(fG,Qu)
if type(fG)~="number"then return"-"end local cs=1 while math.abs(fG)>=1000 and cs<#eL do fG,cs=fG/1000,cs+1 end
local fH=string.format(Qu and(fG>=100 and"%.0f"or"%.1f")or"%.2f",fG)if fH:find(".",1,true)then fH=fH:gsub("%.?0+$","")end
if fH=="1000"and cs<#eL then fH,cs="1",cs+1 end return fH..(cs>1 and((cs>4 and" "or"")..eL[cs])or"")end function c.dur(bF)
bF=math.max(0,math.floor(tonumber(bF)or 0))if bF>=86400 then return("%d d %d h"):format(math.floor(bF/86400),math.floor(bF%86400/3600))end
if bF>=3600 then return("%d h %d min"):format(math.floor(bF/3600),math.floor(bF%3600/60))end if bF>=60 then return("%d min"):format(math.floor(bF/60))end
return bF.." s"end function c.bare(Qv)return(tostring(Qv):gsub("%s*Butter$",""))end function c.nice(Qw)return((c.bare(ax(Qw)):gsub("(%l)(%u)","%1 %2")))end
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
{"^running: (.*)",function(Qx)return"Wishing for "..Qx:gsub(" (%d+)m",", %1 min").."."end},{"^(%d+) running, the next one ends in (%d+)m","%1 wishes running, the next ends in %2 min."},
{"^need %$(%S+) to wish for (.*)","Needs $%1 to wish for %2."},{"^teams are already the best.*","Already the best you can have."},
{"^a wax finishes soon.*","Waits: a wax finishes soon."},{"^teams rebuilt (%S+)","Rebuilt at %1."},{"^building%.+","Working on it."},
{"^auto teams is off","Off: you keep the pets you wear."},{"^rebuilding teams.*","Rebuilding the teams."},}function c.say(fI)
fI=tostring(fI or""):gsub("^%[stopped%] ?",""):gsub("%.%.%.$","")for XZ,sj in ipairs(c.WORDS)do if fI:find(sj[1])then fI=fI:gsub(sj[1],sj[2],1)break end
end return c.tidy(fI)end function c.tidy(sk)sk=tostring(sk):gsub(" %- ",", "):gsub(" | ",". "):gsub("%s%s+"," "):gsub("%f[%u](%u%u%u%u+)%f[%A]",function(Qy)return Qy:lower()end)
return(sk:gsub("^%l",string.upper))end function c.sayIndex(Qz)local sl={}for sm in(tostring(Qz).." | "):gmatch("(.-) | ")do
sm=sm:gsub("^index: complete","Complete"):gsub("^index: (%d+) to get, (%d+) waxing","%1 missing, %2 on the way")
:gsub("^index / best: off","Off"):gsub("^upgrades: none better.*","Nothing beats your stack"):gsub("^upgrades: (%d+) butters?","%1 butters beat your stack")
:gsub("^best: ","Best butter "):gsub("^crate: ","Best crate "):gsub("^shower: (%d+)","%1 caught in the shower")
sl[#sl+1]=c.tidy(sm)end return table.concat(sl,". ").."."end c.LOGS={{"^HELPED guildmate (.-)'s wax.*","Helped guildmate %1's wax"},{"^HELPED (.-)'s wax %(station (%w+)%)","Helped %1's wax at station %2"},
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
}function c.sayLog(Da)local Db,ig=tostring(Da):match("^(%d%d:%d%d:%d%d) (.*)$")ig=ig or tostring(Da)for X0,sn in ipairs(c.LOGS)do
if ig:find(sn[1])then return Db or"",(ig:gsub(sn[1],sn[2],1))end end return Db or"",c.tidy(ig)end c.names={farm={"startB","sBought","sPlaced","sSold","sColl"},
run={"colT","secB","sellT","arT","questT","buyB","plB","sellB","crateB","padB"},but={"ixT","bestT","butList"},
crt={"crateT","bcT","crtList","crtInfo"},pet={"pbT","pwT","pfT","petList"},team={"tmT","tmBuild","tmBuildNow","teamList"},
srv={"helpT","helpGT","gxpT","srvHelp","campT","srvCamp","ghostT","srvGhost"},adm={"admBig","admSub","shT","snapT","admStat"},
set={"startT","rejT","rejB","autoB","pfCalm","pfLite","pfBases","pfHud","pfRender","pfFps","pfMem","pfInfo","cfgName","cfgPick","cfgLoad","cfgSave","cfgAuto","killAsk","killB"},
alt={"altNote"},}for QA,QB in pairs(c.names)do for X1,QC in ipairs(QB)do c.lazy[QC]=QA end end for X2,QD in ipairs({"reason","tgt","info","log","helpL","campL","questL","arL","ixL","sFree","padL","butInfo","pInfo","planInfo",
"tmInfo","tmList","admBoost","admFeed","cfgMsg","autoMsg","rejMsg","passInfo","tmLead"})do c[QD]={Text=""}end
c.reason.Text="starting"setmetatable(c,{__index=function(so,Dc)local sp=rawget(so,"lazy")[Dc]if sp and not rawget(so,"built")[sp]and j.alive then
c.build(sp)return rawget(so,Dc)end end})function c.build(bV)if c.built[bV]or not c.pages[bV]then return end c.built[bV],c.conns[bV]=true,c.conns[bV]or{}
local QE,QF=c.scope,c.anim c.scope,c.anim=bV,nil local QG,QH=pcall(c.pages[bV],c[bV])if not QG then j.uiErrs=j.uiErrs+1 K("UI ERR "..bV..": "..tostring(QH))end
for X3,ih in ipairs(c.names[bV]or{})do local lM=rawget(c,ih)if lM then c.nameOf[lM]=ih local lN=c.def[ih]if lN then
c.put(lM,lN.get())if lN.act then c.on(lM.MouseButton1Click,function()local Dd=c.locks[ih]if Dd then c.toast(Dd,"lock")return end
c.did(lN.act)end)end end c.lockShow(ih)end end c.scope,c.anim=QE,QF end function c.evict(bG)if not c.built[bG]then return end
c.built[bG]=nil for X4,QI in ipairs(c.conns[bG]or{})do pcall(function()QI:Disconnect()end)end c.conns[bG]=nil
c.fresh(bG.."List")for X5,QJ in ipairs(c.names[bG]or{})do rawset(c,QJ,nil)end for QK,QL in pairs(c.sw)do if QL.page==bG then c.sw[QK]=nil end end
if c.gone[bG]then c.gone[bG]()end for X6,De in ipairs(c[bG]:GetChildren())do if De:IsA("GuiObject")then De:Destroy()end end
c.ord[c[bG]]=nil end local sq=O:FindFirstChildOfClass("PlayerGui")or O:WaitForChild("PlayerGui")for X7,QM in ipairs({"SABFarmGui","SABToggle"})do local Df=sq:FindFirstChild(QM)if Df then Df:Destroy()end end
local lO=V("ScreenGui",{Name="SABFarmGui",ResetOnSpawn=false,DisplayOrder=999,IgnoreGuiInset=true,ZIndexBehavior=Enum.ZIndexBehavior.Sibling},sq)
local Dg=V("ScreenGui",{Name="SABToggle",ResetOnSpawn=false,DisplayOrder=1000,IgnoreGuiInset=true,ZIndexBehavior=Enum.ZIndexBehavior.Sibling},sq)
c.measure()function c.spot(QN)local lP,Dh=QN.Position,rP()or{X=1280,Y=800}return math.floor(lP.X.Scale*Dh.X+lP.X.Offset+0.5),math.floor(lP.Y.Scale*Dh.Y+lP.Y.Offset+0.5)
end local function bq(ii,QO)local sr=rP()if not(sr and ii and ii.Parent)then return end return pcall(function()
local Di,Dj=c.spot(ii)local ij=ii.AbsoluteSize local ss=QO and math.max(ij.X,ij.Y)or 70 local Dk=math.clamp(Di,math.min(0,ss-ij.X),math.max(0,sr.X-math.min(ij.X,ss)))
local Dl=math.clamp(Dj,0,math.max(0,sr.Y-math.min(ij.Y,ss)))if Dk~=Di or Dl~=Dj then ii.Position=UDim2 .new(0,Dk,0,Dl)end
end)end local function ik(QP)return{c.spot(QP)}end local fJ={}j.dragMoved={}local function su(il,Dm,sv)aA(il.InputBegan:Connect(function(fK)
if fK.UserInputType~=Enum.UserInputType.MouseButton1 and fK.UserInputType~=Enum.UserInputType.Touch then return end
local sx={start=fK.Position,from=Dm.Position,moved=0,target=Dm,input=fK,onDrop=sv}fJ[il],j.dragMoved[il]=sx,0
local sy sy=fK.Changed:Connect(function()if fK.UserInputState==Enum.UserInputState.End and fJ[il]==sx then fJ[il]=nil
if sy then sy:Disconnect()end if sv then sv(sx.moved)end end end)end))end aA(m5 .InputChanged:Connect(function(lQ)
if lQ.UserInputType~=Enum.UserInputType.MouseMovement and lQ.UserInputType~=Enum.UserInputType.Touch then return end
for QQ,bW in pairs(fJ)do local sz=bW.target if sz and sz.Parent then local Dn,Do=lQ.Position.X-bW.start.X,lQ.Position.Y-bW.start.Y
bW.moved=math.max(bW.moved,math.abs(Dn)+math.abs(Do))j.dragMoved[QQ]=bW.moved sz.Position=UDim2 .new(bW.from.X.Scale,bW.from.X.Offset+Dn,bW.from.Y.Scale,bW.from.Y.Offset+Do)
end end end))aA(m5 .InputEnded:Connect(function(lR)if lR.UserInputType~=Enum.UserInputType.MouseButton1 and lR.UserInputType~=Enum.UserInputType.Touch then return end
for QR,lS in pairs(fJ)do if lS.input==lR or lR.UserInputType==Enum.UserInputType.MouseButton1 then fJ[QR]=nil
if lS.onDrop then lS.onDrop(lS.moved)end end end end))do local ct=c.L local Dp,Dq=math.floor((ct.vw-ct.w*ct.scale)/2),math.floor((ct.vh-ct.h*ct.scale)/2)
if j.winPos then Dp,Dq=j.winPos[1],j.winPos[2]end c.root=V("Frame",{Name="Root",Size=UDim2 .new(0,ct.w,0,ct.h),Position=UDim2 .new(0,Dp,0,Dq),BackgroundTransparency=1,
BorderSizePixel=0},lO)c.scaler=V("UIScale",{Scale=ct.scale},c.root)for X8,ee in ipairs({{10,10,0.93,26},{4,6,0.90,20}})do
local QS=V("Frame",{Position=UDim2 .new(0,-ee[1],0,ee[2]-ee[1]),Size=UDim2 .new(1,2*ee[1],1,2*ee[1]),BackgroundColor3=z.black,
BackgroundTransparency=ee[3],BorderSizePixel=0},c.root)ag(QS,ee[4])end c.body=V("Frame",{Name="Window",Position=UDim2 .new(0,0,0,0),Size=UDim2 .new(1,0,1,0),BackgroundColor3=z.win,BorderSizePixel=0,Active=true,ZIndex=2},c.root)
ag(c.body,16)c.edge(c.body)end c.railBg=V("Frame",{Size=UDim2 .new(0,c.L.side,1,0),BackgroundColor3=z.side,BorderSizePixel=0},c.body)
ag(c.railBg,16)V("Frame",{Size=UDim2 .new(0,16,1,0),Position=UDim2 .new(1,-16,0,0),BackgroundColor3=z.side,BorderSizePixel=0},c.railBg)
c.title=V("Frame",{Size=UDim2 .new(1,0,0,c.L.top),BackgroundTransparency=1,BorderSizePixel=0,Active=true},c.body)
c.brand=c.box(c.railBg,18,16,140,28)c.logo(c.brand,0,6)c.brandL=c.tx(c.brand,"Churn","now",z.t1,UDim2 .new(0,31,0,0),UDim2 .new(1,-31,1,0))
c.tabs=c.railBg local function c7(QT,QU,Dr)local im=V("TextButton",{Text="",Font=as.b,TextSize=17,TextColor3=z.t2,BackgroundColor3=z.ctl,BackgroundTransparency=1,
BorderSizePixel=0,AutoButtonColor=false},c.railBg)ag(im,9)local Ds={b=im,page=QT,name=Dr,icon=c.icon(im,QU,18,z.t2,UDim2 .new(0,11,0.5,-9))}
Ds.l=c.tx(im,Dr,"body",z.t2,UDim2 .new(0,40,0,0),UDim2 .new(1,-44,1,0))c.tabsAll[#c.tabsAll+1]=Ds return im end
c.tabFarm=c7("farm","house","Home")c.tabAlt=c7("alt","three-people","Accounts")c.tabRun=c7("run","arrow-rotate-right","Autofarm")
c.tabBut=c7("but","shopping-basket","Butters")c.tabPet=c7("pet","heart","Pets")c.tabSrv=c7("srv","two-people","Server")
c.tabAdm=c7("adm","star","Events")c.tabSet=c7("set","gear","Settings")c.PARENT={crt="but",team="pet"}c.TITLE={farm="Home",alt="Accounts",run="Autofarm",but="Butters",crt="Crates",pet="Pets",team="Teams",srv="Server",adm="Events",set="Settings"}
do c.who=V("TextButton",{Text="",BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false},c.railBg)c.tx(c.who,O.Name,"smallb",z.t1,UDim2 .new(0,0,0,6),UDim2 .new(1,0,0,17))
c.sideDot=c.dotAt(c.who,0,29,8)c.sideL=c.tx(c.who,"","tiny",z.t2,UDim2 .new(0,15,0,25),UDim2 .new(1,-15,0,16))
end local function sA(QV)return V("TextButton",{Text=QV,Font=as.b,TextSize=c.KIND.title[2],TextColor3=z.t1,BackgroundTransparency=1,BorderSizePixel=0,
AutoButtonColor=false,TextXAlignment=Enum.TextXAlignment.Left,Visible=false},c.body)end c.head,c.tabCrt,c.tabTeam=sA("Home"),sA("Crates"),sA("Teams")
c.head.Visible=true c.topDot=c.dotAt(c.body,0,0,8)c.topL=c.tx(c.body,"","small",z.t2)c.minB=c.iconBtn(c.body,"minus",-76,12)
c.xB=c.iconBtn(c.body,"x",-44,12)local function bX()local io=V("ScrollingFrame",{BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=4,ScrollBarImageColor3=z.ctl2,
ScrollBarImageTransparency=0,CanvasSize=UDim2 .new(0,0,0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollingDirection=Enum.ScrollingDirection.Y,Visible=false},c.body)
if not io then error("the window could not be made: no ScrollingFrame")end c.lit[io]={c.list(io,12),c.pad(io,20,0,14,20)}
return io end c.farm,c.run,c.but,c.crt,c.pet=bX(),bX(),bX(),bX(),bX()c.team,c.srv,c.adm,c.set,c.alt=bX(),bX(),bX(),bX(),bX()
c.tabKeys={"farm","alt","run","but","crt","pet","team","srv","adm","set"}function c.layout()local af=c.L c.root.Size,c.scaler.Scale=UDim2 .new(0,af.w,0,af.h),af.scale
c.railBg.Size=UDim2 .new(0,af.side,1,0)c.title.Position,c.title.Size=UDim2 .new(0,af.phone and af.side or 0,0,0),UDim2 .new(1,af.phone and-af.side or 0,0,af.top)
c.brand.Visible,c.brandL.Visible=not af.phone,not af.icons c.brand.Size=UDim2 .new(0,af.icons and 24 or 140,0,28)
if af.icons then c.brand.Position=UDim2 .new(0,16,0,14)else c.brand.Position=UDim2 .new(0,18,0,16)end c.who.Visible=not af.icons
c.who.Position,c.who.Size=UDim2 .new(0,18,1,-58),UDim2 .new(1,-28,0,48)local sB=af.icons and 6 or 10 local ip=af.phone and 8 or 60
local Dt=(af.phone and af.h<330)and math.max(26,math.floor((af.h-16-3*af.nav)/8))or 36 for lT,iq in ipairs(c.tabsAll)do
if lT==3 or lT==6 or(lT==8 and af.phone)then ip=ip+af.nav end iq.b.Position=(lT==8 and not af.phone)and UDim2 .new(0,sB,1,af.icons and-46 or-95)or UDim2 .new(0,sB,0,ip)
iq.b.Size=UDim2 .new(1,-2*sB,0,Dt)iq.l.Visible=not af.icons iq.b.Text=(af.icons and not c.iconR)and iq.name:sub(1,1)or""
ip=ip+Dt end for X9,QW in ipairs({c.head,c.tabCrt,c.tabTeam})do QW.TextSize=c.KIND.title[2]end c.minB.Position=UDim2 .new(1,af.phone and-72 or-76,0,af.phone and 8 or 12)
c.xB.Position=UDim2 .new(1,af.phone and-40 or-44,0,af.phone and 8 or 12)for X_,QY in ipairs(c.tabKeys)do local lU=c[QY]
lU.Position,lU.Size=UDim2 .new(0,af.side,0,af.top),UDim2 .new(1,-(af.side+(af.phone and 4 or 6)),1,-af.top-1)
c.lit[lU][1].Padding=UDim.new(0,af.gap)local sC=c.lit[lU][2]sC.PaddingLeft,sC.PaddingRight,sC.PaddingBottom=UDim.new(0,af.pad),UDim.new(0,af.pad-(af.phone and 4 or 6)),UDim.new(0,af.pad)
end end do local Du,Dv=c.L.phone and 20 or 24,math.floor(c.L.vh*0.45-20)if j.togPos then Du,Dv=j.togPos[1],j.togPos[2]end
c.tgRoot=V("Frame",{Size=UDim2 .new(0,52,0,52),Position=UDim2 .new(0,Du,0,Dv),BackgroundColor3=z.win,BorderSizePixel=0,Active=true},Dg)
ag(c.tgRoot,16)c.edge(c.tgRoot)c.logo(c.tgRoot,12,15,true)c.tgBtn=V("TextButton",{Text="",Size=UDim2 .new(1,0,1,0),BackgroundTransparency=1,AutoButtonColor=false,BorderSizePixel=0,ZIndex=2},c.tgRoot)
local QZ=c.dotAt(c.tgRoot,40,-4,16,z.win)c.tgDot=c.dotAt(QZ,3,3,10)c.tgGhost=V("TextButton",{Text="G: OFF",TextTransparency=1,TextSize=8,Size=UDim2 .new(0,84,0,26),Position=UDim2 .new(0.5,-42,1,6),
BackgroundColor3=z.win,AutoButtonColor=true,BorderSizePixel=0},c.tgRoot)ag(c.tgGhost,9)c.edge(c.tgGhost)c.ghostL=c.tx(c.tgGhost,"Ghost off","tinym",z.t2)
c.ghostL.TextXAlignment=Enum.TextXAlignment.Center c.nameOf[c.tgGhost]="ghostT"end ae(c.tgGhost,function()c.did(o.cycleGhost)end)
function c.chipPlace()local sD=c.spot(c.tgRoot)local Dw=math.clamp(-16,-sD+4,math.max(-sD+4,c.L.vw-sD-88))c.prop(c.tgGhost,"Position",UDim2 .new(0,Dw,1,6),Dw)
end function o.paintGhost()local lV=o.ghostMode()c.sync("ghostT")c.put(c.tgGhost,o.GHOST[lV][2])c.put(c.ghostL,lV==2 and"Ghost on"or(lV==1 and"Ghost helps"or"Ghost off"))
c.prop(c.ghostL,"TextColor3",lV>0 and z.t1 or z.t2)end do c.mini=V("Frame",{Name="Mini",Size=UDim2 .new(0,math.min(380,c.L.vw-16),0,52),BackgroundColor3=z.win,BorderSizePixel=0,Active=true,Visible=false},lO)
ag(c.mini,14)c.edge(c.mini)c.logo(c.mini,14,18)c.miniL=c.tx(c.mini,"","smallm",z.t1,UDim2 .new(0,47,0,9),UDim2 .new(1,-140,0,17))
c.miniS=c.tx(c.mini,"","tiny",z.t2,UDim2 .new(0,47,0,27),UDim2 .new(1,-140,0,16))c.miniB=c.iconBtn(c.mini,"stop-small",-84,10,true)
c.miniO=c.iconBtn(c.mini,"two-stacked-squares",-44,10)end function c.bubble(Q0,Dx,ir,Q1,lW)local sE=28+(ir and 28 or 0)
local is,lX=c.wide(Dx,"smallm")+sE,40 if lW and is>lW then local Q2=math.min(3,math.ceil((is-sE)*1.08/(lW-sE)))
is,lX=lW,22+17*Q2 end local lY=V("Frame",{Name="Bubble",Size=UDim2 .new(0,is,0,lX),BackgroundColor3=z.ctl2,BorderSizePixel=0,ZIndex=20},Q0)
ag(lY,11)if ir then c.icon(lY,ir,18,Q1,UDim2 .new(0,14,0,11))end local Q3=c.tx(lY,Dx,"smallm",z.t1,UDim2 .new(0,ir and 42 or 14,0,0),UDim2 .new(1,ir and-56 or-28,1,0))
Q3 .TextWrapped=lX>40 return lY,is,lX end function c.hint(Q4)if c.hintF then c.hintF:Destroy()c.hintF=nil end
local sF=c.spot(c.tgRoot)local ef,Dy=c.bubble(c.tgRoot,Q4,nil,nil,math.min(420,math.max(sF-20,c.L.vw-sF-72)))
if not ef then return end ef.BackgroundColor3=z.win c.edge(ef)local Q5=sF+62+Dy>c.L.vw ef.Position=UDim2 .new(0,Q5 and-(Dy+10)or 62,0,6)
c.hintF=ef task.delay(4,function()if c.hintF==ef then c.hintF=nil ef:Destroy()end end)end c.TOAST={good={"circle-check",z.good},warn={"triangle-exclamation",z.warn},lock={"lock-closed",z.t2}}
function c.toast(sG,Q6)c.toastText=sG if j.hidden or c.isMini then c.hint(sG)return end if c.toastF then c.toastF:Destroy()c.toastF=nil end
local Dz,it=c.TOAST[Q6 or"good"]or c.TOAST.good,c.L local iu,Q7,DA=c.bubble(c.body,sG,Dz[1],Dz[2],math.min(440,it.w-it.side-32))
if not iu then return end iu.Position=UDim2 .new(0,it.side+math.floor((it.w-it.side-Q7)/2),1,-16-DA)c.toastF=iu
task.delay(DA>40 and 6 or 3,function()if c.toastF==iu then c.toastF=nil iu:Destroy()end end)end function c.menuOff()
if not c.menuF then return end c.fresh("menu")c.menuF:Destroy()c.menuF=nil end function c.menu(DB,lZ,DC,Q8,Q9)
c.menuOff()if#lZ==0 then return end local eg,fL=c.L,8 local sH=V("TextButton",{Name="Menu",Text="",BackgroundTransparency=1,AutoButtonColor=false,Size=UDim2 .new(1,0,1,0),BorderSizePixel=0,ZIndex=15},c.body)
c.menuF=sH c.conns.menu={}local function l0(Q_,Ra)table.insert(c.conns.menu,Q_:Connect(Ra))end l0(sH.MouseButton1Click,c.menuOff)
pcall(function()l0(c[c.tab]:GetPropertyChangedSignal("CanvasPosition"),c.menuOff)end)l0(m5 .InputBegan,function(sI)
if sI.UserInputType~=Enum.UserInputType.MouseButton1 and sI.UserInputType~=Enum.UserInputType.Touch then return end
local l1,l2,DD=sI.Position,c.body.AbsolutePosition,c.body.AbsoluteSize if l1 .X<l2 .X or l1 .Y<l2 .Y or l1 .X>l2 .X+DD.X or l1 .Y>l2 .Y+DD.Y then c.menuOff()end
end)local DE,DF,DG=DB.AbsolutePosition,c.body.AbsolutePosition,DB.AbsoluteSize local sJ,DH,DI=(DE.X-DF.X)/eg.scale,(DE.Y-DF.Y)/eg.scale,math.max(Q9 or 0,DG.X/eg.scale)
local sK=math.min(#lZ*36+8,8*36+8,eg.h-2*fL)local sL=DH+DG.Y/eg.scale+4 if sL+sK>eg.h-fL then sL=math.max(fL,DH-sK-4)end
sJ=math.clamp(sJ,fL,math.max(fL,eg.w-DI-fL))local DJ=V("Frame",{Position=UDim2 .new(0,sJ,0,sL),Size=UDim2 .new(0,DI,0,sK),BackgroundColor3=z.ctl2,BorderSizePixel=0,Active=true},sH)
ag(DJ,9)local Rb=V("ScrollingFrame",{Position=UDim2 .new(0,0,0,4),Size=UDim2 .new(1,-4,1,-8),BackgroundTransparency=1,BorderSizePixel=0,
ScrollBarThickness=4,ScrollBarImageColor3=z.t3,CanvasSize=UDim2 .new(0,0,0,#lZ*36)},DJ)for l3,DK in ipairs(lZ)do
local DL=V("TextButton",{Text="",BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,Position=UDim2 .new(0,0,0,(l3-1)*36),
Size=UDim2 .new(1,0,0,36)},Rb)c.tx(DL,DK,l3==DC and"smallb"or"small",l3==DC and z.t1 or z.t2,UDim2 .new(0,12,0,0),UDim2 .new(1,-20,1,0))
l0(DL.MouseButton1Click,function()c.menuOff()Q8(l3,DK)end)end end function c.twice(c8,DM,Rc)if c.armed==c8 and H()<(c.armedTill or 0)then c.armed=nil Rc()return end
local Rd=c8 .Text c.armed,c.armedTill=c8,H()+4 c8 .Text=DM task.delay(4,function()if j.alive and c8 .Parent and c8 .Text==DM then c8 .Text=Rd end if c.armed==c8 then c.armed=nil end end)
end function c.vis()for Ya,DN in ipairs(c.tabKeys)do c[DN].Visible=DN==c.tab and not j.hidden and not c.isMini end end
function c.heads()local l4,l5=c.L,c.PARENT[c.tab]or c.tab local eh=(l5=="but"and c.tabCrt)or(l5=="pet"and c.tabTeam)or nil
local DO=c.PARENT[c.tab]~=nil local l6,cu=l4 .phone and 48 or 56,l4 .side+l4 .pad local DP=c.wide(c.TITLE[l5],"title")+4
c.put(c.head,c.TITLE[l5])c.head.Position,c.head.Size=UDim2 .new(0,cu,0,math.floor(l6/2)-20),UDim2 .new(0,DP,0,40)
c.head.TextColor3=DO and z.t3 or z.t1 c.tabCrt.Visible,c.tabTeam.Visible=eh==c.tabCrt,eh==c.tabTeam cu=cu+DP if eh then
local DQ=c.wide(eh.Text,"title")+4 eh.Position,eh.Size=UDim2 .new(0,cu+14,0,math.floor(l6/2)-20),UDim2 .new(0,DQ,0,40)
eh.TextColor3=DO and z.t1 or z.t3 cu=cu+14+DQ end local DR=l4 .icons and c.tab~="farm"c.topDot.Visible,c.topL.Visible=DR,DR
c.topDot.Position=UDim2 .new(0,cu+12,0,math.floor(l6/2)-4)c.topL.Position,c.topL.Size=UDim2 .new(0,cu+28,0,math.floor(l6/2)-9),UDim2 .new(1,-(cu+28+84),0,18)
end local function sM(c9)c.menuOff()for Yb,DS in ipairs(c.tabKeys)do if DS~=c9 then c.evict(DS)end end c.tab=c9
c.build(c9)c.syncPage(c9)c.anim=c.tapped local Re=c.PARENT[c9]or c9 for Yc,bY in ipairs(c.tabsAll)do local c_=bY.page==Re
c.prop(bY.b,"BackgroundTransparency",c_ and 0 or 1)c.prop(bY.icon,"TextColor3",c_ and z.butter or z.t2)c.prop(bY.b,"TextColor3",c_ and z.butter or z.t2)
c.prop(bY.l,"TextColor3",c_ and z.t1 or z.t2)c.prop(bY.l,"Font",c_ and as.b or as.m)if bY.icon and c.iconR and bY.on~=c_ then bY.on=c_ pcall(function()bY.icon.FontFace=c_ and c.iconB or c.iconR end)end
end c.anim=nil c.heads()c.vis()pcall(function()c[c9].CanvasPosition=Vector2 .new(0,0)end)if c9=="alt"then local DT=c.tm()
local DU=c.altShown or(DT and DT.paint)if type(DU)=="function"then pcall(DU)end end if c.paintNow then pcall(c.paintNow)end
end function c.go(Rf)c.tapped=2 sM(Rf)c.tapped=nil end function c.restyle()c.menuOff()c.measure()c.layout()for Yd,Rg in ipairs(c.tabKeys)do c.evict(Rg)end
sM(c.tab)end ae(c.tabFarm,function()c.go("farm")end)ae(c.tabRun,function()c.go("run")end)ae(c.tabSrv,function()c.go("srv")end)
ae(c.tabAdm,function()c.go("adm")end)ae(c.tabBut,function()c.go("but")end)ae(c.tabSet,function()c.go("set")end)
ae(c.tabCrt,function()c.go("crt")end)ae(c.tabPet,function()c.go("pet")end)ae(c.tabTeam,function()c.go("team")end)
ae(c.tabAlt,function()c.go("alt")end)ae(c.head,function()local DV=c.PARENT[c.tab]if DV then c.go(DV)end end)ae(c.who,function()c.go("farm")end)
local function aO(Rh,sN,DW)return{get=function()return Rh..(y[sN]and": ON"or": OFF")end,act=function()y[sN]=not y[sN]if DW then DW()end end}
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
function c.setFps(DX)if not o.cap(DX)and DX~=0 then K("this executor cannot cap fps")c.toast("This executor cannot limit the frame rate","warn")end end
c.def.pfFps={get=function()return"FPS CAP: "..((y.FpsCap or 0)~=0 and tostring(y.FpsCap)or"GAME")end,act=function()c.setFps(o.CAPS[((table.find(o.CAPS,y.FpsCap or 0)or 1)%#o.CAPS)+1])end}
c.def.tmT=aO("AUTO TEAMS","Teams",function()if y.Teams and y.TeamNormal==""then y.TeamNormal=J.current()end end)
c.def.tmBuild=aO("AUTO BUILD TEAMS","AutoBuild")function E.changed(Ri)task.spawn(function()pcall(E.tick)if Ri and not E.on()then E.fails,E.pauseUntil=0,0 pcall(E.sync,true)end
end)E.paint()end c.def.ixT={get=function()return"AUTO INDEX: "..(y.AutoIndex and"ON"or"OFF")end,act=function()
local Rj=E.on()y.AutoIndex=not y.AutoIndex E.discAt=-100 E.changed(Rj)end}function c.setBest(Rk)local Rl=E.on()
y.Best=Rk E.stackAt=-100 E.changed(Rl)end c.def.bestT={get=function()local sO=y.Best or 0 return sO==0 and"BEST BUTTER: OFF"or(sO==4 and"BEST: UPGRADES"or("BEST: TOP "..sO))
end,act=function()c.setBest(((y.Best or 0)+1)%5)end}c.def.bcT={get=function()return"BEST CRATE: "..(y.BestCrate and"ON"or"OFF")end,act=function()
local Rm=E.on()y.BestCrate=not y.BestCrate E.changed(Rm)end}function E.paint()for Ye,Rn in ipairs({"snapT","ixT","bestT","bcT","shT"})do c.sync(Rn)end end
function o.paint()for Yf,Ro in ipairs({"pfLite","pfCalm","pfHud","pfRender","pfBases","pfFps"})do c.sync(Ro)end
if rawget(c,"pfMem")then c.put2(c.pfMem,tostring(y.MemLimit))end end function o.applyAll()if y.Lite then o.lite(true)end
if y.Calm then o.calm(true)end if y.HideHud then o.hideHud(true)end if y.NoRender then o.render(true)end if y.HideBases then o.bases(true)end
if(y.FpsCap or 0)~=0 then o.cap(y.FpsCap)end o.paint()end c.pages.farm=function(cv)local au,ai=c.L,{}c.lit.home=ai
local fM=c.plain(cv,72,z.surf)ai.panel=fM ai.dot=c.dotAt(fM,au.spad,21,8)ai.now=c.tx(fM,"","now",z.t1,UDim2 .new(0,au.spad+17,0,14),UDim2 .new(1,-(2*au.spad+17+118),0,22))
ai.sub=c.tx(fM,"","small",z.t2,UDim2 .new(0,au.spad+17,0,39),UDim2 .new(1,-(2*au.spad+17+118),0,18))c.startB=c.btn(fM,"Start",{big=true,icon="play-small",w=106})
c.startB.Position=UDim2 .new(1,-(au.spad+106),0,14)ae(c.startB,c.toggleRun)local l7=c.box(fM,au.spad,74,{1,-2*au.spad},84)
ai.stick=l7 ai.stickL=c.tx(l7,"","body",z.t1,nil,UDim2 .new(0.65,0,0,18))ai.stickN=c.rich(c.tx(l7,"","small",z.t2,UDim2 .new(0.65,0,0,0),UDim2 .new(0.35,0,0,18),true))
local sP=ag(c.box(l7,0,26,{1,0},34,z.well),9)ai.fill=c.box(sP,0,0,10,{1,0})ag(c.box(ai.fill,0,0,{1,0},{1,0},z.butterLow),9)
V("Frame",{Position=UDim2 .new(1,-8,0,0),Size=UDim2 .new(0,8,1,0),BackgroundColor3=z.butterLow,BorderSizePixel=0},ai.fill)
ag(c.box(ai.fill,0,0,{1,0},{1,-7},z.butter),9)V("Frame",{Position=UDim2 .new(1,-8,0,0),Size=UDim2 .new(0,8,1,-7),BackgroundColor3=z.butter,BorderSizePixel=0},ai.fill)
c.box(ai.fill,0,12,{1,0},{1,-19},z.butter)ai.slice=ag(c.box(sP,0,0,7,{1,0},z.sliceLow),3)c.box(ai.slice,0,0,{1,0},{1,-7},z.slice)
ai.track,ai.marks,ai.nums=sP,{},{}ai.stats=c.stats(cv,{"Income","Guild Derby","Cash"},true)local sQ=c.plain(cv,162)
ai.two=sQ local fN=ag(c.box(sQ,0,0,{0.5,-au.gap/2},{1,0},z.surf),12)c.tx(fN,"Wax stations","sec",z.t1,UDim2 .new(0,au.spad,0,13),UDim2 .new(0.6,0,0,19))
ai.busy=c.tx(fN,"","tiny",z.t2,UDim2 .new(0.4,0,0,15),UDim2 .new(0.6,-au.spad,0,16),true)ai.cells,ai.cell=c.box(fN,au.spad,45,{1,4-2*au.spad},44),{}
ai.keys={}for Rp,Rq in ipairs({z.butter,z.cream,z.other,z.ctl2})do ai.keys[Rp]={d=ag(c.box(fN,au.spad,104,8,8,Rq),3),l=c.tx(fN,"","tiny",z.t2,UDim2 .new(0,0,0,100),UDim2 .new(0,10,0,16))}
end ai.next=c.tx(fN,"","tiny",z.t2,UDim2 .new(0,au.spad,0,128),UDim2 .new(1,-2*au.spad,0,16))local fO=ag(c.box(sQ,0,0,{0.5,-au.gap/2},{1,0},z.surf),12)
fO.Position=UDim2 .new(0.5,au.gap/2,0,0)c.tx(fO,"Today","sec",z.t1,UDim2 .new(0,au.spad,0,13),UDim2 .new(0.35,0,0,19))
ai.reset=c.tx(fO,"","tiny",z.t2,UDim2 .new(0.3,0,0,15),UDim2 .new(0.7,-au.spad,0,16),true)ai.day={}for DY=1,4 do
local sR=42+(DY-1)*27 ai.day[DY]={i=c.icon(fO,"circle",18,z.t2,UDim2 .new(0,au.spad,0,sR)),l=c.tx(fO,"","small",z.t1,UDim2 .new(0,au.spad+27,0,sR),UDim2 .new(0.62,-au.spad-27,0,18)),
v=c.tx(fO,"","tiny",z.t2,UDim2 .new(0.5,0,0,sR+1),UDim2 .new(0.5,-au.spad,0,16),true)}end c.sect(cv,"Since it started")
local DZ,cw=c.plain(cv,116,z.surf),{}for sS,Rr in ipairs({"bought","waxed","sold","cash pickups","rolls","gifts","crates opened","in your hands"})do
local sT,D0=((sS-1)%4)/4,14+math.floor((sS-1)/4)*48 local D1=au.spad*(1-2*sT)cw[sS]=c.tx(DZ,"0","sec",z.t1,UDim2 .new(sT,D1,0,D0),UDim2 .new(0.25,-12,0,19))
c.tx(DZ,Rr,"tiny",z.t2,UDim2 .new(sT,D1,0,D0+20),UDim2 .new(0.25,-8,0,16))end c.sBought,c.sPlaced,c.sSold,c.sColl=cw[1],cw[2],cw[3],cw[4]
ai.rolls,ai.gifts,ai.crates,ai.hands=cw[5],cw[6],cw[7],cw[8]c.sect(cv,"What each part is doing")local Rs=c.surf(cv,0)
ai.parts={}for Rt,Ru in ipairs({"Helping","Campfire","Quests","Auto Roll","Index"})do ai.parts[Rt]=c.kvRow(Rs,Ru)end
c.sect(cv,"Activity")ai.log=c.logRows(cv,6)end function c.logRows(Rv,Rw)local Rx,l8=c.surf(Rv,11),{}local function D2(sU)
local sV=V("Frame",{Size=UDim2 .new(1,0,0,24),BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=sU},Rx)l8[sU]={f=sV,a=c.tx(sV,"","tiny",z.t3,nil,UDim2 .new(0,62,1,0)),b=c.tx(sV,"","small",z.t1,UDim2 .new(0,66,0,0),UDim2 .new(1,-66,1,0))}
return l8[sU]end D2(1)return function(D3,Ry)for l9=1,math.max(#l8,math.min(#D3,Rw))do local da=D3[l9]local fP=l8[l9]or(da and D2(l9))
if l9==1 and not da then da={"",Ry or"Nothing yet."}end if fP then c.prop(fP.f,"Visible",da~=nil)if da then local sW=da[1]~=""
c.put(fP.a,da[1])c.put(fP.b,da[2])c.prop(fP.b,"TextColor3",sW and z.t1 or z.t2)c.prop(fP.b,"Position",UDim2 .new(0,sW and 66 or 0,0,0),sW)
end end end end end function c.stickSet(aK,sX,db)if aK.cap~=db then aK.cap=db for Yg,Rz in ipairs(aK.marks)do Rz.f:Destroy()end
for Yh,RA in ipairs(aK.nums)do RA:Destroy()end aK.marks,aK.nums={},{}for D4=10,db-1,math.max(10,math.ceil(db/200)*10)do
aK.marks[#aK.marks+1]={x=D4/db,f=V("Frame",{Position=UDim2 .new(D4/db,0,0,0),Size=UDim2 .new(0,1,0,10),BackgroundColor3=z.markOff,
BorderSizePixel=0,ZIndex=3},aK.track)}end for ei=0,3 do local D5=c.tx(aK.stick,tostring(math.floor(db*ei/3+0.5)),"tiny",z.t3,UDim2 .new(ei/3,ei==0 and 0 or(ei==3 and-40 or-20),0,66),UDim2 .new(0,40,0,16))
D5 .TextXAlignment=(ei==0 and Enum.TextXAlignment.Left)or(ei==3 and Enum.TextXAlignment.Right)or Enum.TextXAlignment.Center
aK.nums[ei+1]=D5 end end if aK.fillN==sX then return end aK.fillN=sX local cx=math.clamp(sX/math.max(1,db),0,1)
aK.fill.Visible,aK.slice.Visible=cx>=0.04,cx>0 and cx<1 aK.fill.Size=UDim2 .new(cx,cx<1 and-9 or 0,1,0)aK.slice.Position=cx<0.04 and UDim2 .new(0,0,0,0)or UDim2 .new(cx,-7,0,0)
for Yi,l_ in ipairs(aK.marks)do l_.f.Visible=math.abs(l_.x-cx)>0.017 l_.f.BackgroundColor3=l_.x<cx and z.markOn or z.markOff
end end function c.meter(cy,fQ,iv,ma,sY,D6,RB)local ej=iv+ma+sY+D6 if#cy.cell~=ej then for Yj,RD in ipairs(cy.cell)do RD:Destroy()end
cy.cell={}local D7=ej>24 and 13 or 20 for sZ=1,ej do local D8=ag(c.box(cy.cells,0,0,{1/12,-4},D7,z.ctl),ej>24 and 4 or 5)
D8 .Position=UDim2 .new(((sZ-1)%12)/12,0,0,math.floor((sZ-1)/12)*(D7+4))cy.cell[sZ]=D8 end end for s0,RE in ipairs(cy.cell)do
c.prop(RE,"BackgroundColor3",s0<=iv and z.butter or(s0<=iv+ma and z.cream or(s0<=iv+ma+sY and z.other or z.ctl)))
end local D9=math.ceil(ej/12)local s1=52+math.max(2,D9)*(ej>24 and 17 or 24)if ej>24 and D9<3 then s1=100 end
local dc,dd,RF=fQ.spad,s1,(fQ.inner-fQ.gap)/2-fQ.spad for RG,s2 in ipairs({{iv," best"},{ma,RB and" busy"or" Derby"},{sY," other"},{D6," free"}})do
local fR=cy.keys[RG]local s3=s2[1]>0 c.prop(fR.d,"Visible",s3)c.prop(fR.l,"Visible",s3)if s3 then local D_=s2[1]..s2[2]
local mb=c.wide(D_,"tiny")+1 if dc+13+mb>RF then dc,dd=fQ.spad,dd+18 end c.put(fR.l,D_)c.prop(fR.d,"Position",UDim2 .new(0,dc,0,dd+4),dc..":"..dd)
c.prop(fR.l,"Position",UDim2 .new(0,dc+13,0,dd),dc..":"..dd)c.prop(fR.l,"Size",UDim2 .new(0,mb,0,16),mb)dc=dc+13+mb+9
end end local s4=dd+(dd>s1 and 22 or 28)c.prop(cy.next,"Position",UDim2 .new(0,fQ.spad,0,s4),s4)local Ea=math.max(162,s4+34)
c.prop(cy.two,"Size",UDim2 .new(1,0,0,Ea),Ea)end c.pages.run=function(s5)local fS=c.surf(s5)c.colT=c.switch(fS,"COLLECT: ON","Collect cash","Steps on the collector by itself.",{pre=function(mc)
local Eb=c.wide("every","small")+2 c.add(mc,c.tx(mc.b,"every","small",z.t2,nil,UDim2 .new(0,Eb,0,20)),Eb,20)c.secB=c.add(mc,c.field(mc.b,tostring(y.Every),"60",92,"s"),92,36)
end})c.commit(c.secB,function(RH)local iw=tonumber(RH:match("^%s*(%d+)%s*$"))if not iw or iw<1 then K("interval must be a whole number >= 1")return false,"Use whole seconds, 1 or more"end
if iw~=y.Every then y.Every,j.lastCollect=iw,H()K("collect every "..iw.."s")end return true end,function()return tostring(y.Every)end)
c.sellT=c.switch(fS,"SELL THEM: ON","Sell the rest","Butters you did not tick are sold, never waxed.")c.arT=c.switch(fS,"AUTO ROLL: OFF","Auto Roll","Keeps the game's Auto Roll pass running.")
c.questT=c.switch(fS,"QUESTS: OFF","Event quests","Claims them, and pulls or collects when a quest asks.")c.sect(s5,"Do it once")
fS=c.surf(s5)local function md(RI,RJ,RK,RL)local mf,s6=c.srow(fS,RI,RJ,RL),{}for RM,RN in ipairs(RK)do local RO,RP,RQ=c.btn(mf.b,RN,{small=true})
s6[RM]=c.add(mf,RO,RP,RQ)end c.geo(mf)return mf,s6[1],s6[2]end local ix={}c.lit.run=ix ix.pad,c.buyB=md("Butter on the pad","Nothing right now",{"Buy"},{grow=false})
ix.held,c.plB,c.sellB=md("What you are holding","Nothing right now",{"Wax","Sell"},{grow=false})ix.crate,c.crateB=md("Crate on your stand","None right now",{"Open"},{grow=false})
ix.spot,c.padB=md("Collector spot","Found by itself",{"Use where I stand"},{grow=false})c.byHand(c.buyB,"buying (manual)...",wn,function()
local Ec=i0()if not(Ec and Ec.Enabled)then return"There is nothing on the pad to buy"end if cH()then return"Not enough cash for this one"end
end,function()return j.bought end,"Bought it","The buy did not go through",true)c.byHand(c.plB,"waxing (manual)...",wt,function()
local s7=al()if not s7 then return"There is nothing in your hands"end if not a3(s7)then return c.nice(ab(s7)).." is not ticked, so it is not waxed"end
if gk()<1 then return"Every wax station is busy"end end,function()return j.placed end,"Waxed it","Could not wax it")
c.byHand(c.sellB,"selling...",qE,function()local mg=al()if not mg then return"There is nothing in your hands"end
if E.isLimited(mg)then return"A Limited butter is never sold"end if a3(mg)then return c.nice(ab(mg)).." is ticked, so it is not sold"end
end,function()return j.sold end,"Sold it","Could not sell it")c.byHand(c.crateB,"opening crate...",e3,function()
if not(A.on or A.waiting)then return"There is no crate on your stand"end end,function()return j.crates end,"Opened it",nil,true)
ae(c.padB,function()j.plot=dz()or j.plot local Ed,s8=aD(),j.plot and j.plot:FindFirstChild("RolledSquishyPlaceHolder")
if not(Ed and s8 and s8:IsA("BasePart"))then K("SET PAD: need character and plot")c.toast("Your character or plot has not loaded yet","warn")return end
if o.hold then c.toast(c.lockOf(c.tgGhost)and"You are hidden under the ground. Tap Stop, switch the ghost off, then stand on the spot"or"You are hidden under the ground: switch the ghost off first","warn")return end
j.manualPad=s8 .CFrame:ToObjectSpace(Ed.HumanoidRootPart.CFrame)No(j.manualPad)K("collect pad saved at your position")
c.toast("Saved: cash is collected here from now on")end)end function c.byHand(RR,RS,s9,RT,Ee,RU,Ef,RV)ae(RR,function()
j.plot=dz()or j.plot if j.busy then c.toast("Busy right now: "..c.say(j.busyText):gsub("^%u",string.lower)..". Try again in a moment","warn")return end
local Eg,s_=pcall(RT)local RW=Ee()if s9==qE then j.sellFails=0 end if s9==e3 then A.lastFail,A.summonFails,A.ignoreUntil,j.crateFails=0,0,0,0 end
if Eg and s_ then c.toast(s_,"warn")end task.spawn(function()a0(RS,s9,RV)if j.alive and not(Eg and s_)then local ta=Ee()>RW
if ta or Ef then c.toast(ta and RU or Ef,ta and"good"or"warn")end end end)end)end local T={at=0,open={},rows={},heads={},view="all",rar=nil,q=""}
c.LST=T function c.tickBox(RX,RY,RZ)return ag(c.box(RX,RY,RZ,20,20,z.ctl2),6)end function c.tickShow(a7,fT)if a7 .on==fT then return end
a7 .on=fT a7 .box.BackgroundColor3=fT and z.t1 or z.ctl2 if fT and not a7 .mark then a7 .mark=c.icon(a7 .box,"check",14,z.win,UDim2 .new(0,3,0,3),true)
if a7 .mark and not c.iconR then a7 .mark.Visible,a7 .mark.Text,a7 .mark.Font=true,"x",as.b end end if a7 .mark then a7 .mark.Visible=fT end
local R0=a7 .l or a7 .b R0 .TextColor3=fT and z.t1 or z.t2 end function c.searchBar(R1,R2,tb,R3)local td=c.plain(R1,36)
local bZ,mh=0,{}if R3 then bZ=-32 mh.more=c.iconBtn(td,"arrow-rotate-right",bZ,2)bZ=bZ-4 end for te=#tb,1,-1 do
local Eh=c.wide(tb[te],"smallm")+24 bZ=bZ-Eh mh[te]=c.chip(td,tb[te],bZ,Eh)bZ=bZ-8 end local mi=c.field(td,"",R2,10)
mi.Size=UDim2 .new(1,bZ,0,36)mi:FindFirstChildOfClass("UIPadding").PaddingLeft=UDim.new(0,c.iconR and 36 or 12)
c.icon(mi,"magnifying-glass",16,z.t3,UDim2 .new(0,-24,0.5,-8))mh.box=mi return mh end c.pages.but=function(iy)
local Ei=c.surf(iy)c.ixT=c.switch(Ei,"AUTO INDEX: OFF","Fill the Index","Waxes every butter your Index is missing.")
c.bestT=c.segs(Ei,"BEST BUTTER: OFF","Best butters","The top ones, or any that beat your stack.",{{"Off","OFF"},{"Top 1","TOP 1"},{"Top 2","TOP 2"},{"Top 3","TOP 3"},{"Upgrades","UPGRADES"}},function(R4)c.setBest(R4-1)end,{wide=true})
if c.tm()then c.note(iy,"The team picks butters too, so ticks can change by themselves.","lock-closed")end local br=c.searchBar(iy,"Search butters",{"All","Ticked 00","Any rarity   "},true)
br[3].TextXAlignment=Enum.TextXAlignment.Left c.pad(br[3],12,0,0,0)c.icon(br[3],"chevron-small-down",14,z.t3,UDim2 .new(1,-22,0,9))
T.bar,T.view,T.rar,T.q=br,"all",nil,""c.on(br.box:GetPropertyChangedSignal("Text"),function()local tf=b7(br.box.Text)
if tf==T.q then return end T.q=tf task.delay(0.25,function()if j.alive and T.bar==br and T.q==tf then c.butRender()end end)
end)ae(br[1],function()T.view,T.rar="all",nil c.butRender()end)ae(br[2],function()T.view=T.view=="ticked"and"all"or"ticked"c.butRender()end)
ae(br[3],function()local mj,Ej={"Any rarity"},1 for Ek=#ac.rarOrder,1,-1 do mj[#mj+1]=c.rarName(ac.rarOrder[Ek])
if ac.rarOrder[Ek]==T.rar then Ej=#mj end end c.menu(br[3],mj,Ej,function(El)T.rar=El>1 and ac.rarOrder[#ac.rarOrder-El+2]or nil c.butRender()end,170)
end)ae(br.more,function()ac.at=0 gu()c.butRender()c.toast("Read the butters again: "..ac.n.." found")end)c.butList=V("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,BorderSizePixel=0,
LayoutOrder=c.nextIn(iy)},iy)c.list(c.butList,6)if gu()then T.open={}for R5,R6 in pairs(ac.members)do for Yk,R7 in ipairs(R6)do if y.Targets[R7]then T.open[R5]=true break end end end
if not next(T.open)then T.open[ac.rarOrder[#ac.rarOrder]or""]=true end end c.butRender()end c.gone.but=function()T.rows,T.heads,T.bar,T.at,T.q,T.view,T.rar={},{},nil,0,"","all",nil end
function c.rarName(Em)return Em=="?"and"New"or Em end function c.setTick(tg,En)y.Targets[tg]=En or nil if T.rows[tg]then c.tickShow(T.rows[tg],En==true)end
end function c.butRender()if not c.built.but or not rawget(c,"butList")then return end local Eo=c.scope c.fresh("butList")
c.scope="butList"for Yl,Ep in ipairs(c.butList:GetChildren())do if Ep:IsA("GuiObject")then Ep:Destroy()end end
c.ord[c.butList]=nil T.rows,T.heads={},{}if not gu()then c.empty(c.butList,"The butters have not loaded yet. They appear here in a moment.")
T.at=0 c.scope=Eo return end T.at=ac.at local th=0 if T.view=="ticked"then local Eq=c.plain(c.butList,32)c.tx(Eq,"Everything that is ticked","small",z.t2,nil,UDim2 .new(1,-120,1,0))
local ti=c.btn(Eq,"Untick all",{small=true,kind="text",w=96})ti.Position=UDim2 .new(1,-96,0,0)c.on(ti.MouseButton1Click,function()c.twice(ti,"Tap again",function()
for R8 in pairs(y.Targets)do y.Targets[R8]=nil end c.butRender()c.saveSoon()end)end)end for R9=#ac.rarOrder,1,-1 do
local tj=ac.rarOrder[R9]local ml={}for Ym,tk in ipairs(ac.members[tj]or{})do if(T.q==""or b7(ax(tk)):find(T.q,1,true))and(T.view~="ticked"or y.Targets[tk])then ml[#ml+1]=tk end
end if#ml>0 and(not T.rar or T.rar==tj)then th=th+1 c.butGroup(tj,ml)end end if th==0 then c.empty(c.butList,T.view=="ticked"and"Nothing is ticked. Tap All and pick what to buy and wax."or"No butter by that name.")end
c.scope=Eo c.paint.but()end function c.butGroup(de,iz)local tl=T.open[de]or T.q~=""or T.view=="ticked"or T.rar==de
local ek=V("TextButton",{Text="",BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,Size=UDim2 .new(1,0,0,34),
LayoutOrder=c.nextIn(c.butList)},c.butList)ag(c.box(ek,0,12,10,10,h5[de]or z.none),3)local tn=c.wide(c.rarName(de),"bodyb")+4
c.tx(ek,c.rarName(de),"bodyb",z.t1,UDim2 .new(0,19,0,7),UDim2 .new(0,tn,0,20))local iA={list=iz,n=c.tx(ek,"","tiny",z.t2,UDim2 .new(0,19+tn+6,0,9),UDim2 .new(1,-(19+tn+6+112),0,17)),btn=ek,rar=de}
iA.all=c.btn(ek,"Tick all",{small=true,kind="text",w=84})iA.all.Position=UDim2 .new(1,-84-22,0,1)iA.arrow=c.icon(ek,tl and"chevron-small-down"or"chevron-small-right",16,z.t3,UDim2 .new(1,-20,0,9))
T.heads[de]=iA c.on(ek.MouseButton1Click,function()T.open[de]=not tl c.butRender()end)c.on(iA.all.MouseButton1Click,function()
local Er=false for Yn,R_ in ipairs(iz)do if not y.Targets[R_]then Er=true break end end for Yo,Sa in ipairs(iz)do c.setTick(Sa,Er)end
c.paint.but()c.saveSoon()end)if not tl then return end local Sb=c.plain(c.butList,math.ceil(#iz/2)*36+12,z.surf)
for Es,iB in ipairs(iz)do local Et=(Es-1)%2 local mm=V("TextButton",{Text=c.nice(iB),Font=as.m,TextSize=c.KIND.body[2],TextColor3=z.t2,BackgroundTransparency=1,BorderSizePixel=0,
AutoButtonColor=false,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,Position=UDim2 .new(Et/2,Et==0 and c.L.spad or 6,0,6+math.floor((Es-1)/2)*36),Size=UDim2 .new(0.5,-(c.L.spad+6),0,36)},Sb)
c.pad(mm,31,0,0,0)local Eu={b=mm,on=false,box=c.tickBox(mm,-31,8)}T.rows[iB]=Eu c.tickShow(Eu,y.Targets[iB]==true)
c.on(mm.MouseButton1Click,function()c.setTick(iB,not y.Targets[iB])c.paint.but()c.saveSoon()end)end end local function Sc()if gu()then c.butRender()end end
function c.crateRows()local Ev,iC,to={},{},{}for Sd,Se in ipairs(ac.rarOrder)do to[Se]=Sd end for Yp,bs in ipairs(W.list())do
local Ew=b7(bs.title or bs.name)local bH=Ev[Ew]if not bH then bH={ks={},title=bs.title or bs.name,rar=bs.rar}Ev[Ew]=bH iC[#iC+1]=bH end
bH.ks[#bH.ks+1]=bs.k if tonumber(bs.price)and bs.price>0 and not bs.guess then bH.price=math.max(bH.price or 0,bs.price)end
if W.seen[bs.k]then bH.rar=bs.rar or bH.rar end bH.i=#iC end table.sort(iC,function(mn,mo)if(mn.price or 0)~=(mo.price or 0)then return(mn.price or 0)>(mo.price or 0)end
local Ex,Ey=to[mn.rar or""]or 1000,to[mo.rar or""]or 1000 if Ex~=Ey then return Ex>Ey end return mn.i>mo.i end)
return iC end function c.crateOn(Sf)for Yq,Sg in ipairs(Sf.ks)do if y.CrateTicks[Sg]then return true end end return false end
c.pages.crt=function(tp)local Ez=c.surf(tp)c.crateT=c.switch(Ez,"OPEN CRATES: ON","Open the crates you tick","The others stay on your stand.")
c.bcT=c.switch(Ez,"BEST CRATE: OFF","Best crate too","The game's most expensive one, also when a new one comes out.")
local tq=c.plain(tp,32)c.crtInfo=c.tx(tq,"","small",z.t2,UDim2 .new(0,0,0,0),UDim2 .new(1,-150,1,0))local tr=c.btn(tq,"Untick all",{small=true,kind="text",w=96})
tr.Position=UDim2 .new(1,-132,0,0)c.on(tr.MouseButton1Click,function()c.twice(tr,"Tap again",function()y.CrateTicks={}W.paint()c.saveSoon()end)end)
ae(c.iconBtn(tq,"arrow-rotate-right",-32,0),function()W.build()c.toast("Read the crates again")end)c.crtList=c.plain(tp,10,z.surf)
W.build()end c.gone.crt=function()W.boxes,W.rows,W.built={},{},0 end function W.paint()local ts,tt=0,0 for Yr,EA in ipairs(W.rows or{})do
local EB=c.crateOn(EA.e)ts,tt=ts+1,tt+(EB and 1 or 0)c.tickShow(EA,EB)end if rawget(c,"crtInfo")then c.put(c.crtInfo,("%d crates, %d ticked"):format(ts,tt))end
c.sync("crateT")end function W.build()if not rawget(c,"crtList")then return end local Sh=c.scope c.fresh("crtList")
c.scope="crtList"for Ys,EC in ipairs(c.crtList:GetChildren())do if EC:IsA("GuiObject")then EC:Destroy()end end
W.boxes,W.rows={},{}local ED=c.crateRows()c.crtList.Size=UDim2 .new(1,0,0,#ED*40+12)for EE,cz in ipairs(ED)do
local el=V("TextButton",{Text="",BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,Position=UDim2 .new(0,c.L.spad,0,6+(EE-1)*40),Size=UDim2 .new(1,-2*c.L.spad,0,40)},c.crtList)
local Si={b=el,e=cz,on=false,box=c.tickBox(el,0,10),l=c.tx(el,cz.title,"body",z.t2,UDim2 .new(0,50,0,0),UDim2 .new(1,-190,1,0))}
ag(c.box(el,31,15,10,10,h5[cz.rar or""]or z.none),3)c.tx(el,cz.price and("$"..c.money(cz.price))or"price unknown","small",z.t2,UDim2 .new(1,-140,0,0),UDim2 .new(0,140,1,0),true)
W.rows[EE]=Si for Yt,Sj in ipairs(cz.ks)do W.boxes[Sj]=el end c.on(el.MouseButton1Click,function()local Sk=not c.crateOn(cz)
for Sl,Sm in ipairs(cz.ks)do y.CrateTicks[Sm]=(Sk and Sl==#cz.ks)or nil end W.paint()c.saveSoon()end)end W.built=W.at
c.scope=Sh W.paint()end c.ROLES={farm="Everyday",full="All busy",glaze="Glazing",wax="Placing wax"}c.pages.pet=function(df)
local iD,aU=c.surf(df),{}c.lit.pet=aU c.pbT=c.switch(iD,"AUTO ADOPT: OFF","Adopt pets","Buys pets marked Adopt when they show up.")
c.pwT=c.switch(iD,"AUTO WISH: OFF","Make wishes","Keeps a wish going for pets marked Wish.")c.pfT=c.switch(iD,"AUTO FUSE: OFF","Fuse into Bigs and Huges","Only when no team gets weaker.")
aU.togo=c.sect(df,"Your best teams"," ")iD=c.surf(df,0)aU.team={}for Yu,EF in ipairs({"farm","full","glaze","wax"})do aU.team[EF]=c.kvRow(iD,c.ROLES[EF])end
aU.fuse=c.note(df,"")aU.note,aU.noteI=c.note(df,"The team picks what to adopt and wish for. Keep one to set it yourself.","lock-closed")
aU.note.Parent.Visible=false local mp=c.searchBar(df,"Search pets",{"All","In a team","Turned on"})aU.bar,aU.q,aU.view=mp,"",1
c.on(mp.box:GetPropertyChangedSignal("Text"),function()local tu=b7(mp.box.Text)if tu==aU.q then return end aU.q=tu
task.delay(0.25,function()if j.alive and c.lit.pet==aU and aU.q==tu then D.build()end end)end)for EG=1,3 do ae(mp[EG],function()aU.view=EG D.build()end)end
c.petList=V("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,BorderSizePixel=0,
LayoutOrder=c.nextIn(df)},df)c.list(c.petList,6)D.build()end c.gone.pet=function()D.rows,D.built,c.lit.pet={},false,nil end
D.RC=h5 function D.state(Sn)local mq=y.Pets[Sn]or{}return mq.b and(mq.g and"BIG"or"ANY")or"",mq.w==true,tonumber(mq.f)==-1
end function D.paintRow(tv)local em=D.rows and D.rows[tv]if not em then return end local mr,EH,EI=D.state(tv)
em.st={b=mr,w=EH,f=EI and"KEEP"or"AUTO"}c.put(em.b,mr==""and"Adopt"or(mr=="BIG"and"Big only"or"Any size"))local So=(c.petLocked(tv)and 0.45)or 0
for ms,EJ in pairs({[em.b]=mr~="",[em.w]=EH,[em.f]=EI})do local EK=ms~=em.f and So or 0 c.prop(ms,"BackgroundTransparency",EJ and EK or 1)
c.prop(ms,"TextColor3",EJ and z.t1 or z.t2)c.prop(ms,"TextTransparency",EK)end end function c.petLocked(Sp)return c.tm()~=nil and tonumber((y.Pets[Sp]or{}).f)~=-1 end
function D.flag(mt,fU)if fU~="f"and c.petLocked(mt)then c.toast("The team sets this one. Tap Keep first to set it yourself","lock")return end
local aP=y.Pets[mt]or{}if fU=="f"then aP.f=tonumber(aP.f)~=-1 and-1 or nil elseif fU=="b"then if not aP.b then aP.b,aP.g=true,nil elseif not aP.g then aP.g=true else aP.b,aP.g=nil,nil end
elseif aP[fU]then aP[fU]=nil else aP[fU]=true end y.Pets[mt]=(aP.b or aP.g or aP.w or aP.f)and aP or nil D.paintRow(mt)
D.liveAt=0 c.saveSoon()end function D.paintAll()for Sq in pairs(D.rows or{})do D.paintRow(Sq)end for Yv,Sr in ipairs({"pbT","pwT","pfT"})do c.sync(Sr)end
end function F.planText(Ss)local St=F.dreamT if not St then return"working the plan out..."end local Su,Sv=F.needFor(""),F.needFor("Big")
local en={("%d copies make a Big, %d Bigs a Huge | %d pets worn"):format(Su,Sv,F.slots())}for Yw,EL in ipairs(F.dreamTeams or{})do en[#en+1]=EL.team:upper()..": "..table.concat(EL.names,", ")end
local EM,EN,EO=F.toGo(Ss)en[#en+1]=(EM+EN+EO==0)and"every planned pet is there"or("to go: %d Huge, %d Big | %d more copies to find"):format(EM,EN,EO)
if F.fuseMsg~=""then en[#en+1]=F.fuseMsg end return table.concat(en,"\n")end function F.toGo(Sw)local tw,ty,tz=0,0,0
for EP,EQ in pairs(F.dreamT or{})do local ER,Sx=F.have(EP,Sw)local Yx,Sy=F.goal(EP)tw=tw+math.max(0,EQ.Huge-ER.Huge)
ty=ty+math.max(0,EQ.Big-ER.Big)tz=tz+math.max(0,Sy-Sx)end return tw,ty,tz end function c.petStatus(ES,ET)if not ET then return""end
local mu,mv=F.goal(ES)if not mu then return""end local Sz,tA=F.have(ES,ET)local iE=(mu.Huge>0 and"Huge")or(mu.Big>0 and"Big")or""
local tB,eo=Sz[iE]or 0,mu[iE]or 0 if iE==""then return("%d of %d"):format(math.min(tB,eo),eo),tA>=mv end if tA>=mv and tB>=eo then return("%s %d of %d"):format(iE,eo,eo),true end
return("%s %d of %d"):format(iE,math.min(tB,eo),eo),false,("%d/%d copies"):format(math.min(tA,mv),mv)end function D.live()
if not D.built then D.build()return end if H()-(D.liveAt or 0)<1 then return end D.liveAt=H()local EU,b0,ep=D.wishes(),D.data(),c.lit.pet
local mw=b0~=D.liveD or H()-(D.liveFull or 0)>5 D.liveD=b0 if mw then D.liveFull=H()end for iF,aQ in pairs(D.rows)do
if mw then aQ.stat=F.status(iF,b0)aQ.word,aQ.full,aQ.more=c.petStatus(iF,b0)end if mw then D.paintRow(iF)end local iG=EU[iF]and math.ceil(EU[iF]/60)
aQ.desc.Text=(iG and("wishing %dm | "):format(iG)or"")..(aQ.stat and(aQ.stat.." | ")or"")..aQ.boostText local dg=aQ.word or""
if iG then dg=(dg~=""and dg..", "or"")..("wish %d min"):format(iG)end if aQ.more and c.wide(aQ.nice.."  ","body")+c.wide(dg..", "..aQ.more,"tiny")<=c.L.sinner-194 then dg=dg..", "..aQ.more end
c.put(aQ.name,dg==""and aQ.nice or(aQ.nice.."  "..c.part(dg,"tiny",(aQ.full and not iG)and z.good or z.t2)))end
if not ep then return end c.prop(ep.note.Parent,"Visible",c.tm()~=nil)local mx,my=D.buyMsg or"",D.wishMsg or""
local EW,EX=b0 and#(b0 .pets or{})or 0,b0 and tonumber(b0 .maxOwned)or 60 local mz=tonumber(O:GetAttribute("PetWishCredits"))or 0
c.pInfo.Text=("pets %d/%d | cash $%s%s\nadopt: %s\nwish: %s"):format(EW,EX,aS(D.money()),mz>0 and(" | free wishes "..mz)or"",
mx~=""and mx or"-",my~=""and my or"-")c.sub(c.sw[c.pbT],(mx~=""and c.stop(c.say(mx))or"Watching the pen.")..(" %d of %d pets."):format(EW,EX))
c.sub(c.sw[c.pwT],(my~=""and c.stop(c.say(my))or"Looking for what to wish for.")..(mz>0 and(" %d free wishes."):format(mz)or""))
if not mw then return end c.planInfo.Text=F.planText(b0)for Yy,SA in pairs(ep.team)do c.put(SA,F.dreamT and"None"or"Working it out.")end
for Yz,tC in ipairs(F.dreamT and F.dreamTeams or{})do local EY=ep.team[tC.team]or ep.team[tostring(tC.team):lower()]
if EY then c.put(EY,(table.concat(tC.names,", "):gsub("(%d)x ","%1 ")))end end if F.dreamT then local EZ,E0,E1=F.toGo(b0)
local dh={}if EZ>0 then dh[#dh+1]=EZ.." Huge"end if E0>0 then dh[#dh+1]=E0 .." Big"end if E1>0 then dh[#dh+1]=E1 .." copies"end
c.put(ep.togo,#dh==0 and"You have every pet they need"or(table.concat(dh,", ").." to go"))end c.put(ep.fuse,("%d copies fuse into a Big, %d Bigs into a Huge.%s"):format(F.needFor(""),F.needFor("Big"),F.fuseMsg~=""and(" "..c.tidy(F.fuseMsg)..".")or""))
end function c.stop(SB)return(SB:gsub("[%.%s]+$","")).."."end function D.build()if not rawget(c,"petList")then D.built=false return end
local eq,cA,E2=D.info(),c.lit.pet or{},c.scope c.fresh("petList")c.scope="petList"for YA,E3 in ipairs(c.petList:GetChildren())do if E3:IsA("GuiObject")then E3:Destroy()end end
c.ord[c.petList]=nil D.rows,D.liveAt,D.liveFull={},0,0 if cA.bar then for E4=1,3 do c.lit2(cA.bar[E4],cA.view==E4)end end
if not eq then c.empty(c.petList,"The pets have not loaded yet. They appear here in a moment.")D.built,c.scope=false,E2
return end local er,E5={},D.order()for SC=#E5,1,-1 do local iH=E5[SC]local SD,SE,SF=D.state(iH)local SG=(cA.q or"")==""or b7(D.nice(iH)):find(cA.q,1,true)
if SG and(cA.view~=2 or F.goal(iH))and(cA.view~=3 or SD~=""or SE or SF)then local tD=eq.Pets[iH].rarity or"?"
er[tD]=er[tD]or{}table.insert(er[tD],iH)end end local fV={}for E6 in pairs(er)do if not table.find(eq.Rarities or{},E6)then fV[#fV+1]=E6 end end
for E7=#(eq.Rarities or{}),1,-1 do if er[eq.Rarities[E7]]then fV[#fV+1]=eq.Rarities[E7]end end for YB,mA in ipairs(fV)do
local E8=c.plain(c.petList,32)ag(c.box(E8,0,13,10,10,h5[mA]or z.none),3)c.tx(E8,c.rarName(mA),"bodyb",z.t1,UDim2 .new(0,19,0,8),UDim2 .new(1,-19,0,20))
local SI=c.plain(c.petList,#er[mA]*56,z.surf)for E9,iI in ipairs(er[mA])do local iJ=c.box(SI,c.L.spad,(E9-1)*56,{1,-2*c.L.spad},56)
c.hair(iJ,E9)local SJ,SK=pcall(function()return eq.describe(iI)end)local es,mB=0,{}for YC,iK in ipairs({{"f","Keep",52},{"w","Wish",52},{"b","Adopt",78}})do
es=es-iK[3]local tE=V("TextButton",{Text=iK[2],Font=as.m,TextSize=c.KIND.tinym[2],TextColor3=z.t2,BackgroundColor3=z.ctl2,BackgroundTransparency=1,
BorderSizePixel=0,AutoButtonColor=true,Position=UDim2 .new(1,es,0,13),Size=UDim2 .new(0,iK[3],0,30)},iJ)ag(tE,8)
c.on(tE.MouseButton1Click,function()D.flag(iI,iK[1])end)mB[iK[1]]=tE es=es-4 end local tF=SJ and tostring(SK)or""
D.rows[iI]={b=mB.b,w=mB.w,f=mB.f,nice=D.nice(iI),boostText=tF,row=iJ,desc={Text=tF},name=c.rich(c.tx(iJ,D.nice(iI),"body",z.t1,UDim2 .new(0,0,0,10),UDim2 .new(1,es-4,0,19)))}
c.tx(iJ,c.tidy(tF),"tiny",z.t2,UDim2 .new(0,0,0,30),UDim2 .new(1,es-4,0,16))end end if#fV==0 then c.empty(c.petList,cA.view==3 and"No pet has Adopt, Wish or Keep on."or(cA.view==2 and"No team is worked out yet."or"No pet by that name."))end
D.built=true c.scope=E2 D.paintAll()end function J.names()local tG={"(none)"}for YD,SL in ipairs((J.teams()))do tG[#tG+1]=SL.name end
return tG end function J.cycle(tH,SM)local tI=J.names()local SN=table.find(tI,y[tH]~=""and y[tH]or"(none)")or 1
J.choose(tH,tI[((SN-1+SM)%#tI)+1])end function J.choose(SO,E_)y[SO]=E_=="(none)"and""or E_ J.paint()c.saveSoon()
end c.pages.team=function(SP)c.teamList=SP J.build()end c.gone.team=function()J.built,J.pick,c.lit.team=false,{},nil end
function J.build()local fW=rawget(c,"teamList")if not fW then return end local mC,fX=c.surf(fW),{wax={}}c.lit.team=fX
J.pick={}c.tmT=c.switch(mC,"AUTO TEAMS: OFF","Switch teams by itself","The right saved team for each moment.")
c.tmBuild=c.switch(mC,"AUTO BUILD TEAMS: OFF","Rebuild teams","Again after new pets or fuses.",{pre=function(Fa)
local SQ,SR,SS=c.btn(Fa.b,"Rebuild now",{small=true})c.tmBuildNow=c.add(Fa,SQ,SR,SS)end})ae(c.tmBuildNow,function()
if J.editing then c.toast("Already working on the teams","warn")return end F.buildMsg="building..."J.paint()task.spawn(function()local ST,SU=pcall(F.rebuild,"you asked")if not ST then K("BUILD ERR "..tostring(SU))end end)
end)c.sect(fW,"Which team when")mC=c.surf(fW)local function mD(iL,SV,SW)local tJ=c.srow(mC,SV,SW)local et=V("TextButton",{Text="",Font=as.m,TextSize=c.KIND.body[2],TextColor3=z.t1,BackgroundColor3=z.well,BorderSizePixel=0,AutoButtonColor=true,
TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,Size=UDim2 .new(0,148,0,36)},tJ.b)
ag(et,9)c.pad(et,12,0,34,0)local Fb=V("TextButton",{Text=c.iconR and""or"v",Font=as.b,TextSize=15,TextColor3=z.t3,BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,
Position=UDim2 .new(1,0,0,0),Size=UDim2 .new(0,34,1,0)},et)c.icon(Fb,"chevron-small-down",16,z.t3,UDim2 .new(0,8,0.5,-8))
c.add(tJ,et,148,36)c.geo(tJ)ae(et,function()J.cycle(iL,1)end)ae(Fb,function()local tK=J.names()local Fc={}for SX,Fd in ipairs(tK)do Fc[SX]=Fd=="(none)"and"None"or Fd end
c.menu(et,Fc,table.find(tK,y[iL]~=""and y[iL]or"(none)"),function(SY)J.choose(iL,tK[SY])end)end)J.pick[iL]=et
end mD("TeamNormal","Everyday","Money and luck, most of the time.")mD("TeamFull","All stations busy","Money and wax speed.")
mD("TeamGlaze","Glazing",("Goes on %d s before a wax finishes."):format(J.lead()))mD("TeamWax","Placing wax","Gives new waxes a head start.")
fX.count=c.sect(fW,"Your waxes"," ")fX.surf=c.surf(fW,0)fX.none=c.kvRow(fX.surf,"",0)c.put(fX.none,"Waxes appear here with the time they have left.")
J.built=true J.paint()end function J.paint()if not J.built then return end for YE,SZ in ipairs({"tmT","tmBuild"})do c.sync(SZ)end
local eu,tL=c.lit.team,{}for YF,S0 in ipairs((J.teams()))do tL[S0 .name]=true end for S1,Fe in pairs(J.pick)do
local ev=y[S1]c.put(Fe,ev==""and"None"or(tL[ev]and ev or(ev..", missing")))c.prop(Fe,"TextColor3",(ev~=""and not tL[ev])and z.bad or(ev==""and z.t2 or z.t1))
end c.tmLead.Text=tostring(y.GlazeLead)c.tmInfo.Text=(J.msg or"")..("\nswitches %d | finished %d | glazed %d | fused %d"):format(J.switches,J.finished,J.glazed,F.fused)
..(F.buildMsg~=""and("\n"..F.buildMsg)or"")local tM,mE,fY=D.srv(),{},J.list or{}for YG,mF in ipairs(fY)do mE[#mE+1]=("st %-2s %-22s %9s  helps %d"):format(mF.st.Name,ax(ab(mF.name)):sub(1,22),J.clock(mF.ends-tM),mF.helps)
end c.tmList.Text=#mE>0 and table.concat(mE,"\n")or"no waxes running"if not eu then return end local Ff=tostring(J.msg or""):match("^on: (.-) | ")or tostring(J.msg or""):match("^on: ([^>|]+)")
local S2=fY[1]and("Next wax done in %s."):format(c.dur(fY[1].ends-tM))or"No wax is running."c.sub(c.sw[c.tmT],(y.Teams and Ff)and("Wearing %s. %s"):format((Ff:gsub(" %->.*","")),S2)or(y.Teams and c.stop(c.say(J.msg))or"Off: you keep the pets you wear."))
c.sub(c.sw[c.tmBuild],F.buildMsg~=""and c.stop(c.say(F.buildMsg))or"Again after new pets or fuses.")c.put(eu.count,("%d team switches, %d finished, %d glazed, %d fused"):format(J.switches,J.finished,J.glazed,F.fused))
c.prop(eu.none.Parent,"Visible",#fY==0)for iM=1,math.max(#fY,#eu.wax)do local di,cB=fY[iM],eu.wax[iM]if di and not cB then
local fZ=V("Frame",{Size=UDim2 .new(1,0,0,34),BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=10+iM},eu.surf)
c.hair(fZ,iM)cB={f=fZ,a=c.tx(fZ,"","smallm",z.t1,UDim2 .new(0,0,0,0),UDim2 .new(0,90,1,0)),b=c.tx(fZ,"","small",z.t1,UDim2 .new(0,96,0,0),UDim2 .new(1,-96-184,1,0)),
h=c.tx(fZ,"","small",z.t2,UDim2 .new(1,-180,0,0),UDim2 .new(0,80,1,0),true),t=c.tx(fZ,"","small",z.t2,UDim2 .new(1,-96,0,0),UDim2 .new(0,96,1,0),true)}
eu.wax[iM]=cB end if cB then c.prop(cB.f,"Visible",di~=nil)end if di then c.put(cB.a,"Station "..di.st.Name)c.put(cB.b,c.nice(ab(di.name)))
c.put(cB.h,di.helps..(di.helps==1 and" help"or" helps"))c.put(cB.t,c.dur(di.ends-tM))end end end c.pages.srv=function(dj)
local tN=c.surf(dj)c.helpT=c.switch(tN,"HELP WAXES: OFF","Help with waxes","Finishes other players' waxes: this earns Derby points.")
c.helpGT=c.switch(tN,"GUILD CALLS: OFF","Answer guild calls","When a guildmate asks for help.")c.gxpT=c.switch(tN,"GUILD XP BUYS: OFF","Buy Guild XP gifts","Spends your Guild Points in the guild shop.")
c.srvHelp=c.note(dj,"")c.sect(dj,"Campfire")c.campT=c.switch(c.surf(dj),"CAMPFIRE: OFF","Sit at the campfire","50% more cash for each player sitting there.")
c.srvCamp=c.note(dj,"")c.sect(dj,"Ghost")c.ghostT=c.segs(c.surf(dj),"GHOST: OFF","Hide your character","Fully means under the ground all the time.",
{{"Off","OFF"},{"While helping","HELPS ONLY"},{"Fully","FULL"}},function(S3)o.setGhost(S3-1)end,{wide=true})c.srvGhost=c.note(dj,"")
end c.pages.adm=function(dk)local ew=c.L local b1={}c.lit.adm=b1 local mG=c.plain(dk,94,z.surf)b1 .dot=c.dotAt(mG,ew.spad,17,8,z.good)
b1 .dot.Visible=false b1 .head=c.tx(mG,"Next admin show","small",z.t2,UDim2 .new(0,ew.spad,0,12),UDim2 .new(1,-2*ew.spad,0,18))
c.admBig=c.tx(mG,"-","num",z.t1,UDim2 .new(0,ew.spad,0,32),UDim2 .new(1,-2*ew.spad,0,28))c.admSub=c.tx(mG,"","small",z.t2,UDim2 .new(0,ew.spad,0,63),UDim2 .new(1,-2*ew.spad,0,18))
c.sect(dk,"During a show")local Fg=c.surf(dk)c.shT=c.switch(Fg,"GRAB SHOWER: ON","Catch the butter shower","Wanted butters first, then the rarest.")
c.snapT=c.switch(Fg,"SNAP GLAZE: ON","Glaze team for the snap","For the moment every wax finishes at once.")c.admStat=c.note(dk,"")
c.sect(dk,"Boosts right now")b1 .boost=c.surf(dk,0)b1 .none=c.kvRow(b1 .boost,"",0)c.put(b1 .none,"No admin boost is running.")
b1 .rows={}c.sect(dk,"Show feed")b1 .feed=c.logRows(dk,8)end function E.admPaint()local bf,bI=c.lit.adm,D.srv()
if not(bf and c.built.adm)then return end local cC pcall(function()E.aac=E.aac or require(ar:FindFirstChild("AdminAbuseClient"))
cC=E.aac:GetState()end)local ex,cD,iN="Nothing planned","The game has not announced one.",false if type(cC)=="table"then
local iO,bt,dl=tostring(cC.Phase or""),tonumber(cC.StartsAt),tonumber(cC.EndsAt)if bt and bt<1e9 then bt=nil end
if dl and dl<1e9 then dl=nil end if iO=="Countdown"and bt then ex,cD="Starts in "..J.clock(bt-bI),os.date("%A %H:%M",math.floor(bt))..", your time"
elseif iO=="Live"and dl then ex,cD,iN=J.clock(dl-bI).." left","The farm is grabbing, waxing and glazing through it",true
elseif iO~=""and iO~="Idle"and dl and dl>bI then ex,cD=c.tidy(iO)..", "..J.clock(dl-bI).." left","After the show"
elseif bt and bt>bI then ex,cD=os.date("%A %H:%M",math.floor(bt)),"In "..c.dur(bt-bI)..", your time"elseif bt then
cD="The last one was "..os.date("%a %d %b, %H:%M",math.floor(bt))..", your time"end local mH=tonumber(cC.NextStartsAt)
if mH and mH>bI and ex=="Nothing planned"then ex,cD=os.date("%A %H:%M",math.floor(mH)),"In "..c.dur(mH-bI)..", your time."end
if type(cC.Kind)=="string"and cC.Kind~=""then cD=c.stop(cD).." "..c.tidy(cC.Kind)end end c.put(c.admBig,ex)c.put(c.admSub,cD)
c.put(bf.head,iN and"The show is on"or"Next admin show")c.prop(bf.dot,"Visible",iN)c.prop(bf.head,"Position",UDim2 .new(0,c.L.spad+(iN and 17 or 0),0,12),iN)
local bJ,tO={},ar:FindFirstChild("AdminShow")if tO then local S4,S5=pcall(function()return tO:GetAttributes()end)
for Fh,f0 in pairs(S4 and S5 or{})do local mI=type(Fh)=="string"and Fh:match("^(.-)Mult$")local tP=mI and tonumber(tO:GetAttribute(mI.."Until"))
if mI and type(f0)=="number"and f0~=1 and f0~=0 and tP and tP>bI then bJ[#bJ+1]={(mI:gsub("(%l)(%u)","%1 %2")),("%s times, %s left"):format((f0%1==0)and tostring(f0)or("%.2f"):format(f0),J.clock(tP-bI))}
end end end table.sort(bJ,function(S6,S7)return S6[1]<S7[1]end)local mJ={}for YH,Fi in ipairs(bJ)do mJ[#mJ+1]=Fi[1].."  "..Fi[2]end
c.admBoost.Text=#mJ>0 and table.concat(mJ,"\n")or"no admin boost running right now"c.prop(bf.none.Parent,"Visible",#bJ==0)
for dn=1,math.max(#bJ,#bf.rows)do if bJ[dn]and not bf.rows[dn]then local S8=c.scope c.scope="adm"bf.rows[dn]={c.kvRow(bf.boost,"",160)}
c.scope=S8 end local tQ=bf.rows[dn]c.prop(tQ[1].Parent,"Visible",bJ[dn]~=nil)if bJ[dn]then c.put(tQ[2],bJ[dn][1])c.put(tQ[1],bJ[dn][2])end
end local mK=0 for YI in pairs(ad.drops)do mK=mK+1 end local tR=E.snapAt and(E.snapAt-bI)c.put(c.admStat,("%d caught, %d missed%s. %s"):format(ad.got,ad.miss,mK>0 and(", "..mK.." falling")or"",
tR and tR>0 and("The snap comes in "..c.dur(tR)..".")or"No snap coming."))c.admFeed.Text=#E.feed>0 and table.concat(E.feed,"\n",math.max(1,#E.feed-6))or"nothing yet"
if c.lit.feedN~=#E.feed or not bf.fed then bf.fed,c.lit.feedN=true,#E.feed local tS={}for Fj=#E.feed,math.max(1,#E.feed-7),-1 do
local S9,S_=tostring(E.feed[Fj]):match("^(%d%d:%d%d) (.*)$")tS[#tS+1]={S9 or"",(tostring(S_ or E.feed[Fj]):gsub("(%l)(%u)","%1 %2"))}
end bf.feed(tS,"What the show does appears here as it happens.")end end c.pages.set=function(b2)local tT,ey=c.L,{}
c.lit.set=ey local aR=c.surf(b2)if not tT.phone then ey.size=c.segs(aR,"WINDOW: "..(j.winSize or"Normal"),"Window size",nil,{{"Compact","Compact"},{"Normal","Normal"},{"Large","Large"}},function(YJ,Fk)
if Fk==j.winSize then return end j.winSize=Fk task.defer(function()c.restyle()bq(c.root,true)j.winPos=ik(c.root)
end)end)end c.startT=c.switch(aR,"START FARMING ON LOAD: ON","Start farming when it loads","Start and Stop change this too.")
c.rejT=c.switch(aR,"AUTO REJOIN: ON","Rejoin after a disconnect","Comes back by itself, also after a server restart.",{pre=function(Fl)
local Ta,Tb,Tc=c.btn(Fl.b,"Rejoin now",{small=true})c.rejB=c.add(Fl,Ta,Tb,Tc)end})ae(c.rejB,function()if j.rejoining then
c.toast(c.tm()and"Rejoin from Roblox yourself: from here it would be a public server"or"Already rejoining","warn")
return end c.toast("Rejoining")gx("you asked")end)local av=c.srow(aR,"Load by itself","Runs Churn every time you join the game.",{grow=false})
local ez,eA,eB=c.btn(av.b,"Install",{small=true,w=c.wide("Installed","smallb")+24})c.autoB=c.add(av,ez,eA,eB)
c.geo(av)ey.auto=av ae(c.autoB,function()if c.booted()then c.toast("Already installed: your accounts start by themselves")return end
local tU,tV=Ia()c.autoMsg.Text=tU and("installed. "..tV)or("failed: "..tV)K(c.autoMsg.Text)c.toast(tU and"Installed: it starts every time you join"or c.tidy(tV),tU and"good"or"warn")
c.paint.set()end)c.pfInfo=c.sect(b2,"Performance"," ")aR=c.surf(b2)c.pfCalm=c.switch(aR,"NO ANIMATIONS: OFF","No animations","Stack wobble, rainbows and walking pets.")
c.pfLite=c.switch(aR,"LITE MODE: OFF","Lite mode","Skips the roll show, fireworks, toppings and labels.")c.pfBases=c.segs(aR,"BASES: ALL DRAWN","Hide bases","Hidden bases also leave memory.",{{"Off","ALL DRAWN"},{"Others'","OTHERS HIDDEN"},{"All","ALL HIDDEN"}},
function(Td)o.setBases(Td-1)end)c.pfHud=c.switch(aR,"HIDE GAME HUD: OFF","Hide the game's menus")c.pfRender=c.switch(aR,"STOP 3D: OFF","Turn off 3D","Blanks the world behind this window: saves the most.")
c.pfFps=c.segs(aR,"FPS CAP: GAME","Frame rate limit","Lower keeps the computer cooler.",{{"Off","GAME"},{"30","30"},{"15","15"},{"10","10"}},function(Te)c.setFps(o.CAPS[Te])end)
av=c.srow(aR,"Rejoin when memory passes","Helping pauses before that. 0 means never.")ey.mem=av c.pfMem=c.add(av,c.field(av.b,tostring(y.MemLimit),"1250",104,"MB"),104,36)
av.box=c.pfMem c.sw[c.pfMem]=av c.geo(av)c.commit(c.pfMem,function(Tf)local tW=tonumber(Tf)if not(tW and tW>=0)then return false,"Use a number of MB, or 0 for never"end
y.MemLimit=math.floor(tW)return true end,function()return tostring(y.MemLimit)end)c.sect(b2,"Saved setups")aR=c.surf(b2)
av=c.srow(aR,"Setup","All settings of this window.",{wide=true,grow=false})ey.setup=av c.cfgName=c.add(av,c.field(av.b,j.config or"default","Name",190),190,36)
c.cfgName:FindFirstChildOfClass("UIPadding").PaddingRight=UDim.new(0,34)c.cfgPick=V("TextButton",{Text=c.iconR and""or"v",Font=as.b,TextSize=15,TextColor3=z.t3,BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,
Position=UDim2 .new(1,0,0,0),Size=UDim2 .new(0,34,1,0)},c.cfgName)c.icon(c.cfgPick,"chevron-small-down",16,z.t3,UDim2 .new(0,8,0.5,-8))
ez,eA,eB=c.btn(av.b,"Load",{small=true})c.cfgLoad=c.add(av,ez,eA,eB)ez,eA,eB=c.btn(av.b,"Save",{small=true})c.cfgSave=c.add(av,ez,eA,eB)
c.geo(av)c.cfgAuto=c.switch(aR,"LOAD IT ON LAUNCH: OFF","Load this setup at launch","Off",{grow=false})c.cfgWire()
c.sect(b2,"Your game passes")aR=c.surf(b2,0)ey.pass={}for Tg,Th in ipairs({"VIP","Auto Roll","Fast Wax","Fuse Pass","Pet bag","Pet slots","Free wishes"})do
local tX=c.kvRow(aR,Th)tX.Size=UDim2 .new(1,-(116+112),0,34)ey.pass[Tg]={tX,c.tx(tX.Parent,"","small",z.t2,UDim2 .new(1,-108,0,0),UDim2 .new(0,108,0,34),true)}
end c.sect(b2,"Shut down")av=c.srow(c.surf(b2),"Shut down Churn","Stops the farm and removes this window.")local Fm=c.wide("Tap again to shut down","smallb")+24
c.killB=c.btn(av.b,"Tap again to shut down",{small=true,kind="danger",w=Fm})c.killB.Position,c.killB.Visible=UDim2 .new(1,-Fm,0.5,-16),false
ez,eA,eB=c.btn(av.b,"Shut down",{small=true,kind="danger"})c.killAsk=c.add(av,ez,eA,eB)c.geo(av)ae(c.killAsk,function()
c.killAsk.Visible,c.killB.Visible=false,true local Fn,Ti=c.killAsk,c.killB task.delay(4,function()if j.alive and Fn.Parent then Fn.Visible,Ti.Visible=true,false end end)
end)ae(c.killB,function()c.kill()end)c.tx(c.plain(b2,18),("Churn %s for Stack A Butter Squishy. Drag the window by its top edge."):format(eK),"tiny",z.t2,UDim2 .new(0,tT.spad,0,0),UDim2 .new(1,-tT.spad,1,0))
end function c.booted()return aB.SAB_ALT_BOOT~=nil or aB.SAB_BOOTING~=nil or c.tm()~=nil end c.def.cfgAuto={get=function()return"LOAD IT ON LAUNCH: "..((j.autoload and j.autoload~="")and j.autoload or"OFF")end}
function c.passes()local aV=function(Tj)return O:GetAttribute(Tj)end local tY=function(Tk)return Tk and"Yes"or"No"end
local mL=D.data()local Tl=(aV("FusePass")==true and"Yes")or(aV("FusePass4")==true and"Fuse Pass 4")or(aV("FusePass5")==true and"Fuse Pass 5")or"No"
local Tm,Fo=tonumber(aV("PetEquipBought"))or 0,tonumber(aV("PetWishCredits"))or 0 return{{"1.5 times the money, 50% more while away",tY(aV("VIP")==true)},
{aV("AutoRoll")==true and"The farm sets what it stops on"or"Not needed: the lever is pulled for it",tY(aV("AutoRoll")==true)},
{aV("SuperFastWax")==true and"Waxes take half the time"or(aV("FastWax")==true and"Waxes take two thirds of the time"or"Shorter waxes"),
aV("SuperFastWax")==true and"Super Fast"or tY(aV("FastWax")==true)},{("%d copies per fuse"):format(F.needFor("")),Tl},
{("%d of %d pets"):format(mL and#(mL.pets or{})or 0,tonumber(mL and mL.maxOwned)or 60),(aV("PetInventory50")==true and aV("PetInventory100")==true)and"Both passes"or((aV("PetInventory50")==true or aV("PetInventory100")==true)and"Bigger"or"Standard")},
{("%d worn"):format(F.slots()),("%d of 3 extra"):format(Tm)},Fo>0 and{"Used before cash",tostring(Fo)}or false}
end c.pages.alt=function(Tn)local To=c.surf(Tn,0)local Tp=c.plain(To,62)c.altNote=c.tx(Tp,"The team module is not running on this account. Load the farm with altboot.lua to see all accounts here.","small",z.t2,UDim2 .new(0,0,0,13),UDim2 .new(1,0,0,36))
c.altNote.TextWrapped,c.altNote.TextTruncate=true,Enum.TextTruncate.None end c.gone.alt=function()c.lit.alt=nil end
function c.altBuild(Fp)local bK,Tq,aq=c.alt,c.L,{rows={}}c.build("alt")c.altNote.Parent.Parent.Visible=false local Tr=c.scope
c.scope="alt"c.lit.alt=aq aq.stats=c.stats(bK,{"Connected","Together","Derby this week"})aq.table=c.surf(bK,0)
local Fq=Tq.phone and{{"Best of 150",104,248},{"Income /s",62,134},{"",0,0},{"Derby /h",62,62}}or{{"Best butters of 150",122,346},{"Income /s",66,212},{"Stations",60,134},{"Derby /h",64,64}}
aq.cols=Fq local Fr=c.plain(aq.table,32)c.tx(Fr,"Account","tiny",z.t3,UDim2 .new(0,19,0,0),UDim2 .new(0.4,0,1,0))
aq.heads={}for Fs,tZ in ipairs(Fq)do aq.heads[Fs]=c.tx(Fr,tZ[1],"tiny",z.t3,UDim2 .new(1,-tZ[3],0,0),UDim2 .new(0,tZ[2],1,0),Fs>1)end
aq.off=c.srow(c.surf(bK),"Closing the laptop?","Every account finishes what it is doing and saves first.",{grow=false})
local Ts,Tt,Tu=c.btn(aq.off.b,"Get ready",{icon="moon"})aq.offB=c.add(aq.off,Ts,Tt,Tu)c.geo(aq.off)aq.sNext=c.sect(bK,"Coming up"," ")
aq.next=c.surf(bK,0)aq.nextRows={}aq.sMe=c.sect(bK,"This account"," ")aq.me=c.surf(bK,0)aq.meRows={}if Fp.feed then
c.sect(bK,"Main account only")aq.feedB=c.switch(c.surf(bK),"SHARE: ON","Share best butters",Fp.feed.sub)ae(aq.feedB,function()if aq.v.feed.act then c.anim=2 pcall(aq.v.feed.act)c.anim=nil end end)
end c.sect(bK,"Team activity")aq.log=c.logRows(bK,8)ae(aq.offB,function()if aq.v.off.act then pcall(aq.v.off.act)end end)
c.scope=Tr return aq end function c.altRow(t0,Ft)local YK,eC=c.L,t0 .cols local dp=V("TextButton",{Text="",BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,Size=UDim2 .new(1,0,0,50),LayoutOrder=10+Ft},t0 .table)
c.box(dp,0,0,{1,0},1,z.hair)local bu={b=dp,dot=c.dotAt(dp,0,21,8)}bu.name=c.tx(dp,"","body",z.t1,UDim2 .new(0,19,0,7),UDim2 .new(1,-(eC[1][3]+19),0,19))
bu.sub=c.tx(dp,"","tiny",z.t2,UDim2 .new(0,19,0,27),UDim2 .new(1,-(eC[1][3]+19),0,16))bu.track=ag(c.box(dp,0,0,eC[1][2]-38,6,z.well),3)
bu.track.Position=UDim2 .new(1,-eC[1][3],0,22)bu.bar=ag(c.box(bu.track,0,0,10,{1,0},z.butter),3)for t4,Fu in ipairs({"best","inc","st","dph"})do
bu[Fu]=c.tx(dp,"","body",z.t1,UDim2 .new(1,-eC[t4][3],0,0),UDim2 .new(0,eC[t4][2],1,0),true)if eC[t4][2]==0 then bu[Fu].Visible=false end
end c.on(dp.MouseButton1Click,function()if bu.why then c.toast(bu.why,"warn")end end)t0 .rows[Ft]=bu return bu
end function c.kvRows(Tv,t5,Fv)for t6=1,math.max(#Fv,#t5)do local f1,f2=Fv[t6],t5[t6]if f1 and not f2 then f2={c.kvRow(Tv,f1[1])}t5[t6]=f2 end
c.prop(f2[1].Parent,"Visible",f1~=nil)if f1 then c.put(f2[2],f1[1])c.put(f2[1],f1[2])end end end function c.altPaint(aC)
if j.hidden or c.isMini or c.tab~="alt"then return end local an=c.lit.alt if not an or not an.table.Parent or(aC.feed~=nil)~=(an.feedB~=nil)then c.evict("alt")an=c.altBuild(aC)end
an.v=aC local Tw=c.scope c.scope="alt"c.put(an.stats[1].v,aC.connected)c.put(an.stats[2].v,"$"..aC.together.." "..c.part("a second","small",z.t2))
c.put(an.stats[3].v,aC.derby.." "..c.part("points","small",z.t2))local t7=nil for YL,Tx in ipairs(aC.rows)do t7=t7 or Tx.cap end
c.put(an.heads[1],(c.L.phone and"Best of "or"Best butters of ")..tostring(t7 or 150))for t8=1,math.max(#an.rows,#aC.rows)do
local aW,a1=aC.rows[t8],an.rows[t8]if aW and not a1 then a1=c.altRow(an,t8)end c.prop(a1 .b,"Visible",aW~=nil)
if aW then local Ty=(aW.state=="gone"and z.bad)or(aW.state~="ok"and z.warn)or z.good c.prop(a1 .dot,"BackgroundColor3",Ty)
c.put(a1 .name,aW.name)c.prop(a1 .name,"Font",aW.me and as.b or as.m)c.put(a1 .sub,aW.sub)c.prop(a1 .sub,"TextColor3",aW.state~="ok"and(aW.state=="gone"and z.bad or z.warn)or z.t2)
a1 .why=aW.why local mM=tonumber(aW.best)c.put(a1 .best,mM and tostring(mM)or"-")local t9=mM and math.clamp(mM/(aW.cap or 150),0,1)or 0
c.prop(a1 .bar,"Visible",t9>0)c.prop(a1 .bar,"Size",UDim2 .new(t9,0,1,0),t9)c.put(a1 .inc,aW.inc)c.put(a1 .st,aW.stations)c.put(a1 .dph,aW.dph)
end end c.sub(an.off,aC.off.sub)if an.offB.Text~=aC.off.title then an.offB.Text=aC.off.title local Fw=c.wide(aC.off.title,"bodyb")+28+26
an.off.ctl[1][2]=Fw an.offB.Size=UDim2 .new(0,Fw,0,36)c.geo(an.off)end c.prop(an.offB,"TextColor3",aC.off.ready and z.good or z.t1)
c.kvRows(an.next,an.nextRows,aC.next)c.put(an.sMe,aC.who)c.kvRows(an.me,an.meRows,aC.me)if an.feedB then c.put(an.feedB,aC.feed.on and"SHARE: ON"or"SHARE: OFF")c.sub(c.sw[an.feedB],aC.feed.sub)end
an.log(aC.log)c.scope=Tw end c.paint.farm=function(Fx,Tz)local az,bL=c.lit.home,c.tm()if not az then return end
local t_=c.L local cE,bv=c.isOn(),HJ()c.put(az.now,j.capHit and c.say(Fx)or(cE and c.say(Fx)or"Stopped"))c.prop(az.dot,"BackgroundColor3",(j.capHit and z.bad)or(not cE and z.t3)or(Tz=="bad"and z.warn)or z.good)
c.tgt.Text=(#bv==0)and"nothing ticked - pick butters in the Butters tab"or("buying: "..((#bv<=3)and table.concat(bv,", ")or(#bv.." butters ticked")))
local f3=(cE and y.Collect)and math.max(0,math.ceil((y.Every-(H()-j.lastCollect))/5)*5)or nil local dq if#bv==0 and not E.any()then dq="Nothing is ticked. Pick butters on the Butters page."
elseif j.capHit then dq="It tries again by itself, or tap Start."elseif not cE then dq="Nothing is bought, waxed or collected until you start."
else for Fy,TA in ipairs(bv)do if Fy<=2 then bv[Fy]=c.bare(TA)end end dq=(#bv==0 and"Buying what the Index needs."or(#bv<=2 and"Buying "..table.concat(bv," and ").."."or"Buying "..#bv.." kinds of butter."))
..(f3 and((t_.phone and" Next cash in "or" Next cash pickup in ")..(f3<120 and f3 .." s"or c.dur(f3))..".")or" Cash pickup is off.")
end if c.wide(dq,"small")>t_.inner-2*t_.spad-135 then dq=dq:gsub("^Buying .- and .-%.","Buying 2 kinds of butter.")end
c.put(az.sub,dq)c.prop(az.sub,"TextColor3",(#bv==0 and not E.any())and z.warn or z.t2)c.put(c.startB,cE and"Stop"or"Start")
c.put(c.ic[c.startB],cE and"stop-small"or"play-small")c.prop(c.startB,"BackgroundColor3",cE and z.ctl or z.butter)
c.prop(c.startB,"TextColor3",cE and z.t1 or z.ink)c.prop(c.ic[c.startB],"TextColor3",cE and z.t1 or z.ink)local f4=bL and type(bL.fill)=="table"and tonumber(bL.fill.at)and bL.fill.at>-1e8 and bL.fill or nil
c.prop(az.stick,"Visible",f4~=nil)c.prop(az.panel,"Size",UDim2 .new(1,0,0,f4 and 170 or 72),f4~=nil)if f4 then
local Fz,FA=tonumber(f4 .best)or 0,tonumber(f4 .cap)or 150 c.stickSet(az,Fz,FA)c.put(az.stickL,(bL.BESTNAME and c.nice(ab(bL.BESTNAME))or"Best butters").." in the stack")
c.put(az.stickN,c.part(tostring(Fz),"smallb",z.t1).." of "..FA)end c.put(c.sBought,tostring(j.bought))c.put(c.sPlaced,tostring(j.placed))c.put(c.sSold,tostring(j.sold))c.put(c.sColl,tostring(j.collected))
c.put(az.rolls,tostring(j.rolls))c.put(az.gifts,tostring(j.gifts))c.put(az.crates,tostring(j.crates))local mN=al()
c.put(az.hands,mN and c.nice(ab(mN))or"Nothing")c.info.Text=("cash $%s | rolls %d | gifts %d | crates %d\nin hands: %s%s\nnext collect: %s"):format(aS(bw()),j.rolls,j.gifts,j.crates,
mN and ax(ab(mN))or"nothing",A.on and("   ["..A.title.." window open]")or"",f3 and("in "..f3 .."s")or"off")local FB=(y.Help or y.HelpGuild)and N.msg or"off"
local FC=y.Campfire and P.msg or(c.campOff(bL)and"the Derby comes first"or"off")local FD=y.Quests and(Q.msg~=""and Q.msg or"checking...")or"off"
local FE=(M.rec.on and"on"or"")..(M.rec.off and((M.rec.on and"/"or"").."off")or"")c.helpL.Text="help  "..FB c.campL.Text="camp  "..FC..(o.ghostMode()>0 and(o.hold and" | ghost: hidden"or" | ghost: up")or"")
c.questL.Text="quests  "..FD c.ixL.Text=E.msg or""c.arL.Text=M.msg~=""and M.msg or("auto roll  %s | knows %s%s"):format(M.isOn()and"running"or"stopped",
FE~=""and FE or"nothing yet",#M.rec.rules>0 and" + choices"or"")for TB,TC in ipairs({c.say(FB),c.say(FC),c.say(FD),c.say(c.arL.Text),c.sayIndex(c.ixL.Text)})do c.put(az.parts[TB],c.stop(TC))end
c.prop(az.parts[4],"TextColor3",M.msg~=""and z.warn or z.t2)if az.logN~=j.logN then az.logN=j.logN local FF={}
for TD,TE in ipairs(gd)do FF[TD]={c.sayLog(TE)}end az.log(FF)end c.homeStats(az,bL)c.homeStations(az,bL)c.homeDay(az,bL)
end function c.campOff(f5)if f5==nil or H()-(c.campAt or 0)<3 then return f5~=nil and c.campNo==true end c.campAt=H()
local TF,TG=pcall(function()return(type(f5 .dm)=="table"and f5 .dm.on==true)or(type(f5 .campSkip)=="function"and f5 .campSkip())end)
c.campNo=TF and TG and true or false return c.campNo end function c.homeStats(b3,f6)local FG=tonumber(O:GetAttribute("IncomePerSecond"))
c.put(b3 .stats[1].v,FG and("$"..c.money(FG,true).." "..c.part("a second","small",z.t2))or"-")local FH=f6 and type(f6 .rates)=="table"and f6 .rates or{}
local TH,FI=tostring(FH.text or""):match("^(%d+)h: income x([%d%.]+)")c.put(b3 .stats[1].f,FI and("%sx in the last %s h"):format((FI:gsub("(%.%d)%d+$","%1")),TH)or"")
local iP=f6 and type(f6 .clan)=="table"and f6 .clan or nil if iP then local FJ,ua=tonumber(FH.dph),tonumber(iP.derbyMine)
c.put(b3 .stats[2].k,"Guild Derby")c.put(b3 .stats[2].v,FJ and(("%d "):format(math.floor(FJ/60+0.5))..c.part("points a minute","small",z.t2))or"-")
local f7,FK=1,type(iP.derby)=="table"and type(iP.derby.standings)=="table"and iP.derby.standings or{}local mO
for YM,ub in ipairs(FK)do if type(ub)=="table"and ub.me then mO=tonumber(ub.s)end end for YN,uc in ipairs(FK)do if mO and type(uc)=="table"and not uc.me and(tonumber(uc.s)or 0)>mO then f7=f7+1 end end
c.put(b3 .stats[2].f,(ua and(c.money(ua,true).." this week")or"")..(mO and((ua and", "or"").."guild "..f7 ..((f7==1 and"st")or(f7==2 and"nd")or(f7==3 and"rd")or"th"))or""))
else c.put(b3 .stats[2].k,"Rolls")c.put(b3 .stats[2].v,tostring(j.rolls))c.put(b3 .stats[2].f,"since it started")
end local ud=D.data()c.put(b3 .stats[3].v,"$"..c.money(bw()))c.put(b3 .stats[3].f,ud and("%d of %d pets"):format(#(ud.pets or{}),tonumber(ud.maxOwned)or 60)or"")
end function c.homeStations(dr,b4)local mP,ue=gk()c.sFree.Text=mP.."/"..ue local mQ=J.list if not mQ then if H()-(dr.waxAt or 0)>3 then dr.waxAt,dr.waxes=H(),J.waxes()end
mQ=dr.waxes or{}end local f8,eD,ds=math.max(0,ue-mP),0,0 for YO,FL in ipairs(mQ)do if b4 and b4 .BEST and ab(FL.name)==b4 .BEST then eD=eD+1
elseif b4 and type(b4 .isDerbyWax)=="function"then local TI,TJ=pcall(b4 .isDerbyWax,FL.name)if TI and TJ then ds=ds+1 end
end end if b4 and type(b4 .dw)=="table"then ds=math.max(ds,tonumber(b4 .dw.live)or 0)end eD=math.min(eD,f8)ds=math.min(ds,f8-eD)
if b4 then c.meter(dr,c.L,eD,ds,f8-eD-ds,mP)else c.meter(dr,c.L,0,f8,0,mP,true)end c.put(dr.busy,("%d of %d busy"):format(f8,ue))
local FM=mQ[1]c.put(dr.next,FM and("Next one done in "..c.dur(FM.ends-D.srv()))or(f8>0 and"Reading the times"or"Nothing is waxing"))
end function c.homeDay(FN,dt)local mR,a2=D.srv(),{}c.put(FN.reset,"resets in "..c.dur((math.floor(mR/86400)+1)*86400-mR))
local eE=dt and type(dt.clan)=="table"and dt.clan or nil if eE and eE.inClan and(tonumber(eE.n)or 0)>0 then a2[#a2+1]={"Guild quests",("%d of %d"):format(eE.done,eE.n),eE.done>=eE.n and"circle-check"or"circle"}end
local f9,iQ=0,0 for YP,FO in ipairs(Q.events or{})do for YQ,TK in ipairs(type(FO.st)=="table"and FO.st.quests or{})do f9,iQ=f9+1,iQ+(TK.done and 1 or 0)end
end if not y.Quests then a2[#a2+1]={"Event quests","off","circle"}elseif f9>0 then a2[#a2+1]={"Event quests",iQ>=f9 and"done"or("%d of %d"):format(iQ,f9),iQ>=f9 and"circle-check"or"circle"}end
local iR=dt and type(dt.pass)=="table"and dt.pass or nil if iR and iR.live and iR.rank then a2[#a2+1]={"Event pass","rank "..tostring(iR.rank),(tonumber(iR.rank)or 0)>=20 and"circle-check"or"circle"}end
if aw:FindFirstChild("NightSeats")then a2[#a2+1]={"Campfire",c.campOff(dt)and"on, skipped"or"on now","clock"}
elseif dt then a2[#a2+1]={"Campfire","in "..c.dur((math.floor(mR/3600)+1)*3600-mR),"clock"}end if#a2==0 then a2[1]={"No quests found yet","","circle"}end
for TL,eF in ipairs(FN.day)do local du=a2[TL]c.prop(eF.l,"Visible",du~=nil)c.prop(eF.v,"Visible",du~=nil)c.prop(eF.i,"Visible",du~=nil and c.iconR~=nil)
if du then c.put(eF.i,du[3])c.put(eF.l,du[1])c.put(eF.v,du[2])c.prop(eF.i,"TextColor3",du[3]=="circle-check"and z.t2 or z.t3)
end end end c.paint.run=function()local mS=c.lit.run c.put2(c.secB,tostring(y.Every))local FP,uf,FQ=i0(),ca(),al()
c.sub(c.sw[mS.pad.b],(uf and uf.name)and(c.nice(ab(uf.name))..((FP and FP.Enabled)and""or", sold out"))or"Nothing right now")
c.sub(c.sw[mS.held.b],FQ and c.nice(ab(FQ))or"Nothing right now")c.sub(c.sw[mS.crate.b],(A.on or A.waiting)and tostring(A.title)or"None right now")
c.padL.Text=j.manualPad and"pad: saved"or(j.padPart and("auto: "..j.padPart.Name)or"pad: not found")c.sub(c.sw[mS.spot.b],j.manualPad and"Saved by you. To change it, stand on the pad first."
or(j.padPart and"Found by itself. To change it, stand on the pad first."or"Not found yet: stand on the pad and save the spot."))
end c.paint.but=function()if not T.bar then return end local eG=0 for YR,TN in pairs(y.Targets)do if TN then eG=eG+1 end end
local ug=ac.n..":"..#ac.rarOrder if(T.at==0 and ac.n>0)or(T.at~=0 and T.sig~=ug)or(T.view=="ticked"and T.ticked~=eG)then
T.sig,T.ticked=ug,eG c.butRender()return end T.sig,T.ticked=ug,eG c.prop(T.bar.box,"PlaceholderText",ac.n>0 and("Search %d butters"):format(ac.n)or"Search butters")
c.butInfo.Text=("%d butters, %d rarities\n%d ticked"):format(ac.n,#ac.rarOrder,eG)c.put(T.bar[2],"Ticked "..eG)
c.put(T.bar[3],T.rar and c.rarName(T.rar)or"Any rarity")c.lit2(T.bar[1],T.view=="all"and not T.rar)c.lit2(T.bar[2],T.view=="ticked")
c.lit2(T.bar[3],T.rar~=nil)for TO,TP in pairs(T.rows)do c.tickShow(TP,y.Targets[TO]==true)end for FR,uh in pairs(T.heads)do
local FS,ui=ac.members[FR]or{},0 for YS,TQ in ipairs(FS)do if y.Targets[TQ]then ui=ui+1 end end local FV=true
for YT,TR in ipairs(uh.list)do if not y.Targets[TR]then FV=false break end end c.put(uh.n,(FR=="?"and"not in a rarity yet, "or"")..("%d of %d ticked"):format(ui,#FS))
c.put(uh.all,FV and"Untick all"or"Tick all")end end c.paint.crt=function()if W.built~=W.at then W.build()else W.paint()end end
c.paint.pet=function()D.live()end c.paint.team=function()J.paint()end c.paint.srv=function()local TT=c.tm()c.put(c.srvHelp,(y.Help or y.HelpGuild)and c.stop(c.say(N.msg or"looking for waxes to help"))or"Helping is off.")
c.put(c.srvCamp,y.Campfire and c.stop(c.say(P.msg or"no campfire now"))or(c.campOff(TT)and"Skipped right now, the Derby comes first."or"The campfire is off."))
c.put(c.srvGhost,o.ghostMode()>0 and(o.hold and"You are hidden right now."or"You are visible right now.")or"Everybody can see you.")
end c.paint.adm=function()E.admPaint()end c.paint.set=function()local bM=c.lit.set if not bM then return end c.put(c.pfInfo,("%d fps, %s in use"):format(math.floor(o.fps+0.5),o.memReal and("%.1f GB"):format(o.memReal/1024)or"memory not read yet"))
c.put2(c.pfMem,tostring(y.MemLimit))c.put(bM.mem.title,(j.rejoining or c.tm())and"Pause helping when memory passes"or"Rejoin when memory passes")
if bM.size then c.put(bM.size,"WINDOW: "..(j.winSize or"Normal"))end local FW=c.booted()or c.execThere==true c.put(c.autoB,FW and"Installed"or"Install")
c.prop(c.autoB,"TextColor3",FW and z.t2 or z.t1)c.sub(bM.auto,(c.booted()and"Your accounts already start by themselves.")or(c.execThere and"Installed: it starts every time you join."or"Starts Churn every time you join the game."))
c.sub(bM.setup,j.config==c.cfgName.Text and(j.autoload==j.config and"In use, saved by itself."or"In use.")or"Tap Load to use it.")
c.sub(c.sw[c.cfgAuto],(j.autoload and j.autoload~="")and j.autoload or"Off: it starts with the built-in settings.")
if H()-(bM.slow or 0)<1 then return end bM.slow=H()c.passInfo.Text=o.passText()for uj,mT in ipairs(c.passes())do
c.prop(bM.pass[uj][1].Parent,"Visible",mT~=false)if mT then c.put(bM.pass[uj][1],mT[1])c.put(bM.pass[uj][2],mT[2])end
end end local function TU()o.paintGhost()if not y.Ghost then task.spawn(function()while j.busy do ao(0.1)end if not N.home then pcall(o.unpin)end end)end
if y.AutoStart~=j.running then d9(y.AutoStart,true)end if c.sized~=j.winSize then c.sized=j.winSize c.restyle()end
if j.winPos then c.root.Position=UDim2 .new(0,j.winPos[1],0,j.winPos[2])end if j.togPos then c.tgRoot.Position=UDim2 .new(0,j.togPos[1],0,j.togPos[2])end
bq(c.root)bq(c.tgRoot)c.chipPlace()j.lastCollect=H()c.syncAll()if rawget(c,"secB")then c.put(c.secB,tostring(y.Every))end
W.paint()pcall(D.paintAll)pcall(J.paint)pcall(o.applyAll)end function c.cfgSay(FX,TV,TW)c.cfgMsg.Text=FX c.toast(TW or c.tidy(FX),TV and"good"or"warn")
end function c.cfgWire()local function mU()return(c.cfgName.Text:gsub("^%s+",""):gsub("%s+$",""))end ae(c.cfgSave,function()
j.winPos,j.togPos=ik(c.root),ik(c.tgRoot)local FY,FZ=eV(mU())c.cfgSay(FY and("saved as "..FZ)or("could not save: "..FZ),FY)
K(c.cfgMsg.Text)end)ae(c.cfgLoad,function()local F0=mU()local uk,F1=nL(F0)c.cfgSay(uk and("loaded "..F1)or("could not load: "..F1),uk)
if uk then TU()task.spawn(M.apply,"config "..F0)end K(c.cfgMsg.Text)end)ae(c.cfgPick,function()local ul=vM()if#ul==0 then c.toast("No setup is saved yet","warn")return end
c.menu(c.cfgName,ul,table.find(ul,mU()),function(YU,TX)if rawget(c,"cfgName")then c.cfgName.Text=TX c.paint.set()end end)
end)ae(c.cfgAuto,function()if j.autoload and j.autoload~=""then nM(nil)c.cfgSay("it will not load a config on launch",true,"No setup is loaded at launch any more")
else local f_=mU()local TY=table.find(vM(),f_)~=nil local TZ=TY or eV(f_)if TZ and f_~=""then nM(f_)c.cfgSay(f_.." will load every time the script starts",true,f_.." is loaded at every launch")
else c.cfgSay("name the config and save it first",false,"Give the setup a name first")end end c.anim=2 c.sync("cfgAuto")
c.anim=nil c.paint.set()end)end c.mk,c.round,c.C,c.FT,c.click,c.RC=V,ag,z,as,ae,h5 function c.row(F2,um)return V("Frame",{Size=UDim2 .new(1,0,0,um<20 and 20 or math.max(um,um<32 and 32 or 0)),BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=c.nextIn(F2)},F2)
end function c.lbl(T0,T1,T2,T3,T4,T5,T6)local F3=c.tx(T0,T1,T4 and"tinym"or"tiny",T3,T5,T6)F3 .TextSize=math.max(T2 or 15,c.KIND.tiny[2])
return F3 end function c.card(T7,F4,F5)local F6=c.surf(T7,12,6)if F4 then local F7=c.row(F6,20)c.tx(F7,F4,"sec",z.t1,nil,UDim2 .new(0.6,0,1,0))
if F5 then c.tx(F7,F5,"tiny",z.t2,UDim2 .new(0.4,0,0,0),UDim2 .new(0.6,0,1,0),true)end end return F6 end function c.line(T8,T9)
local F8=c.row(T8,20)local T_=c.dotAt(F8,0,6,8,T9 or z.t3)return c.tx(F8,"","tiny",z.t2,UDim2 .new(0,16,0,0),UDim2 .new(1,-16,1,0)),T_
end function c.grow(F9,YV,Ua)local b5=c.tx(F9,"","tiny",Ua or z.t2,nil,UDim2 .new(1,0,0,0))b5 .AutomaticSize,b5 .TextWrapped,b5 .TextTruncate,b5 .TextYAlignment=Enum.AutomaticSize.Y,true,Enum.TextTruncate.None,Enum.TextYAlignment.Top
b5 .Visible,b5 .LayoutOrder=false,c.nextIn(F9)c.on(b5:GetPropertyChangedSignal("Text"),function()b5 .Visible=b5 .Text~=""end)
return b5 end function c.button(Ub,Uc,F_,Ud,Ue,Uf)local Ga=V("TextButton",{Text=Uc,Position=Ue,Size=Uf,BackgroundColor3=F_,BorderSizePixel=0,Font=as.b,
TextSize=math.max(Ud or 15,c.KIND.tiny[2]),TextColor3=F_==z.ctl and z.t1 or z.ink,AutoButtonColor=true,TextTruncate=Enum.TextTruncate.AtEnd},Ub)
ag(Ga,9)return Ga end function c.view()c.menuOff()c.root.Visible=not j.hidden and not c.isMini c.mini.Visible=not j.hidden and c.isMini==true
c.vis()if c.paintNow then pcall(c.paintNow)end end local function Gb(uo)j.hidden=uo c.view()if uo and not j.hinted then
j.hinted=true c.hint((c.isOn()and"Still farming. "or"").."Tap the butter button to open the window.")elseif not uo and c.hintF then c.hintF:Destroy()c.hintF=nil end
end su(c.tgBtn,c.tgRoot,function(Ug)bq(c.tgRoot)c.chipPlace()j.togPos=ik(c.tgRoot)if(Ug or 0)>=8 then c.saveSoon()end
end)ae(c.tgBtn,function()if(j.dragMoved[c.tgBtn]or 0)<8 then Gb(not j.hidden)end j.dragMoved[c.tgBtn]=0 end)ae(c.xB,function()Gb(true)end)
ae(c.minB,function()c.isMini=true c.mini.Position=UDim2 .new(0,(c.spot(c.root)),0,(select(2,c.spot(c.root))))
bq(c.mini,true)c.view()end)ae(c.miniO,function()c.isMini=nil c.view()end)ae(c.miniB,c.toggleRun)su(c.mini,c.mini,function()bq(c.mini)end)
su(c.title,c.root,function(Uh)bq(c.root)j.winPos=ik(c.root)if(Uh or 0)>=8 then c.saveSoon()end end)local function up()
if not j.alive then return end j.alive,j.running=false,false pcall(o.restoreAll)pcall(i3)for YW,Ui in ipairs(m8)do pcall(function()Ui:Disconnect()end)end
for YX,Uj in pairs(c.conns)do for YY,Uk in ipairs(Uj)do pcall(function()Uk:Disconnect()end)end end pcall(function()if type(aB.SAB_NC)=="table"and aB.SAB_NC.h==j.ncH then aB.SAB_NC.h=nil end end)
if j.hidPurchaseApp then pcall(function()j.hidPurchaseApp.Enabled=true end)end pcall(function()lO:Destroy()end)
pcall(function()Dg:Destroy()end)if aB.SAB_KILL==up then aB.SAB_KILL=nil end end aB.SAB_KILL=up c.kill=up local function uq()
local b6,eH=j.reason,j.level if j.busy then b6,eH=j.busyText,"ok"elseif not j.running then local YZ,Gc,Ul=Bi()
if j.capHit then b6,eH=Gc,"bad"else b6,eH="[stopped] "..Gc,(Ul=="bad")and"bad"or"idle"end j.reason,j.level=b6,eH
end c.holdStop()c.reason.Text=b6 local eI,ga=c.isOn(),c.tm()if eI and not j.running and not j.busy then local Um,ur=pcall(function()return ga.modeWords(ga.mode)end)
b6,eH=(Um and type(ur)=="string"and ur~="")and ur:match("^[^%.]+")or"Working for the team","ok"end if c.logN~=j.logN then c.logN=j.logN c.log.Text=table.concat(gd,"\n")end
local us=(j.capHit and z.bad)or(eI and(eH=="bad"and z.warn or z.good))or z.t3 c.prop(c.tgDot,"BackgroundColor3",us)
c.teamSync()if j.hidden then return end if c.isMini then local Gd=tonumber(O:GetAttribute("IncomePerSecond"))
local ut=ga and type(ga.fill)=="table"and(tonumber(ga.fill.at)or-1e9)>-1e8 and ga.fill or nil c.put(c.miniL,eI and c.say(b6)or(j.capHit and c.say(b6)or"Stopped"))
c.put(c.miniS,(Gd and("$"..c.money(Gd,true).." a second")or("$"..c.money(bw())))..(ut and(", %s of %s"):format(tostring(ut.best),tostring(ut.cap or 150))or""))
c.put(c.iconR and c.ic[c.miniB]or c.miniB,c.iconR and(eI and"stop-small"or"play-small")or(eI and"II"or">"))return
end c.prop(c.sideDot,"BackgroundColor3",us)c.prop(c.topDot,"BackgroundColor3",us)local uu=eI and c.say(b6)or(j.capHit and"Blocked"or"Stopped")
c.put(c.sideL,c.tab=="farm"and(eI and"Farming"or uu)or uu)c.put(c.topL,uu)o.paintGhost()c.syncPage(c.tab)if c.paint[c.tab]then
c.scope=c.tab local Un,Uo=pcall(c.paint[c.tab],b6,eH)c.scope=nil if not Un then error(Uo,0)end end end c.paintNow=uq
aB.SAB={S=j,CFG=y,EV=am,U=c,sg=lO,CAT=ac,LEARN=ay,buildList=Sc,logAll=ge,evAll=gf,AR=M,CR=W,PF=o,PX=D,TM=J,CRATE=A,FU=F,HX=N,CF=P,QX=Q,IX=E,SH=ad,
saveConfig=eV,loadConfig=nL,setAutoload=nM}K(eK.." loaded")c.sized=j.winSize c.layout()sM("farm")if j.uiErrs>0 then K("UI: "..j.uiErrs.." properties skipped")end
bq(c.root,not j.winPos)bq(c.tgRoot)c.chipPlace()if lr then pcall(function()aA(lr:GetPropertyChangedSignal("ViewportSize"):Connect(function()
task.wait(0.2)if not j.alive then return end local mV,mW=c.L,c.measure()if mV.phone~=mW.phone or mV.w~=mW.w or mV.h~=mW.h or mV.scale~=mW.scale then c.restyle()end
bq(c.root)bq(c.tgRoot)c.chipPlace()bq(c.mini)end))end)end o.paintGhost()pcall(o.applyAll)pcall(uq)task.spawn(function()
local Ge=H9()c.rejMsg.Text="after a rejoin it restarts with the newest version from GitHub"..(Ge and("\n(backup: "..Ge..")")or"")
local Gf=eU(aE.exec)if Gf and not Gf:find("SAB autoloader v2",1,true)then jm(aE.exec,aE.stub)K("autoexec updated: it now loads the newest version from GitHub")
end c.execThere=eU(aE.exec)~=nil c.autoMsg.Text=c.execThere and"autoexec loader is installed (loads from GitHub)"or"not installed yet"
pcall(Ih)end)task.spawn(function()while j.alive do local Up,uv=pcall(uq)if not Up and c.lastErr~=tostring(uv)then c.lastErr=tostring(uv)K("UI ERR "..tostring(uv))end
task.wait((j.hidden or c.isMini)and 1.5 or 1)end end)task.spawn(function()local Uq,Ur=pcall(Ip)if not Uq then K("HOOK ERR "..tostring(Ur))end
end)task.spawn(function()pcall(G6)if A.loadSeq and not A.learned then local mX={}for Gg=1,20 do if A.loadSeq[Gg]then mX[#mX+1]=A.loadSeq[Gg]end end
if#mX>0 then A.learned={seq=mX,mode=A.loadMode}K("remembered how to open crates directly")end end if gu()then K(("catalog: %d butters in %d rarities"):format(ac.n,#ac.rarOrder))end
local Us,Gh=pcall(Nq)if Us and Gh and j.alive and not j.manualPad then j.manualPad=Gh end end)task.spawn(function()
while j.alive do local uw,ux=pcall(D.buyTick)if not uw then K("PET ERR "..tostring(ux))task.wait(5)end uw,ux=pcall(D.wishTick)
if not uw then K("WISH ERR "..tostring(ux))task.wait(5)end task.wait(0.75)end end)task.spawn(function()local mY,Gi=0,H()
aA(game:GetService("RunService").Heartbeat:Connect(function()mY=mY+1 if o.hideI<=#o.hideQ or o.dropI<=#o.dropQ or(o.queue and#o.queue>0)then pcall(o.hideStep)end end))
aA(game:GetService("RunService").Heartbeat:Connect(function()if o.hold then pcall(o.pinTick)end end))o.noteAt=H()
while j.alive do task.wait(1)local Gj=H()o.fps,mY,Gi=mY/math.max(Gj-Gi,0.001),0,Gj local Ut,Uu=pcall(o.tick)if not Ut then K("PERF ERR "..tostring(Uu))task.wait(5)end
end end)task.spawn(function()task.wait(10)while j.alive do local Uv,Uw=pcall(F.tick)if not Uv then K("FUSE ERR "..tostring(Uw))task.wait(10)end
task.wait(4)end end)task.spawn(function()while j.alive do local Ux,Uy=pcall(J.tick)if not Ux then K("TEAM ERR "..tostring(Uy))task.wait(3)end
task.wait(0.25)end end)task.spawn(function()local mZ=ar:WaitForChild("Remotes",30)local Gk=mZ and mZ:WaitForChild("ClanEvent",30)
if Gk and j.alive then aA(Gk.OnClientEvent:Connect(function(Uz,UA)if Uz=="call"then pcall(N.onCall,UA)end end))
end local Gl=mZ and mZ:FindFirstChild("RollConfirmAsk")if Gl and j.alive then aA(Gl.OnClientEvent:Connect(function(UB)Q.asked=UB or"butter"end))end
end)task.spawn(function()while j.alive do task.wait(20)if y.Calm then pcall(o.calmScan)pcall(o.walkPatch,true)end
end end)task.spawn(function()local uy=ar:WaitForChild("Remotes",30)if not(uy and j.alive)then return end local function m0(UC,UD)
local uz=uy:FindFirstChild(UC)if uz and uz:IsA("RemoteEvent")then aA(uz.OnClientEvent:Connect(function(...)pcall(UD,...)end))end
end m0("NewSquishyDiscovered",function(uA,Gm)if type(uA)~="string"then return end E.disc=E.disc or{}E.disc[ab(uA)]=true
K(("INDEX: %s%s is in your Index now"):format(ax(ab(uA)),Gm and(" ("..tostring(Gm)..")")or""))end)m0("IndexRefresh",E.loadDisc)
m0("IndexRowComplete",function(UE)K("INDEX: the whole "..tostring(UE).." row is complete")end)m0("AdminShow",E.admin)
local Gn=uy:FindFirstChild("AdminShowSync")if Gn then local UF,Go=pcall(function()return Gn:InvokeServer()end)
if UF and type(Go)=="table"then for Y0,UG in pairs(Go)do pcall(ad.add,UG)end end end while j.alive do local UH,UI=pcall(E.tick)
if not UH then E.msg="index error: "..tostring(UI)task.wait(10)end task.wait(2)end end)task.spawn(function()task.wait(8)
while j.alive do local UJ,UK=pcall(Q.tick)if not UJ then K("QUEST ERR "..tostring(UK))task.wait(30)end task.wait(3)
end end)task.spawn(function()while j.alive do task.wait(20)pcall(i3)end end)pcall(M.watchCache)j.ncRec=function(UL,m1,...)
if j.alive and(m1=="InvokeServer"or m1=="FireServer")then local Gp,Gq=pcall(function()return UL.Name end)if Gp and Gq=="CrateAction"and not A.replaying then pcall(A.saw,m1,...)
elseif Gp and Gq=="AutoRollAction"and not M.replaying then pcall(M.saw,m1,...)end end end function j.ncInstall()
local uB=(type(getgenv)=="function"and getgenv())or _G if type(hookmetamethod)~="function"or type(getnamecallmethod)~="function"then return false end
local dv=uB.SAB_NC if type(dv)=="table"and dv.old then return true end dv={BLOCK={}}uB.SAB_NC=dv local Gv=pcall(function()
local UN=(type(newcclosure)=="function")and newcclosure or function(UM)return UM end local Gr=(type(setnamecallmethod)=="function")and setnamecallmethod or nil
dv.old=hookmetamethod(game,"__namecall",UN(function(Gs,...)local Gt=dv.h if Gt then local Gu=getnamecallmethod()
local UO,UP=pcall(Gt,Gs,Gu,...)if UO and UP==dv.BLOCK then return nil end if Gr then Gr(Gu)end end return dv.old(Gs,...)
end))end)if not Gv then uB.SAB_NC=nil end return Gv end if y.NcHook then pcall(j.ncInstall)end pcall(function()
local uC=(type(getgenv)=="function"and getgenv())or _G if type(uC.SAB_NC)=="table"then uC.SAB_NC.h=function(UQ,UR,...)if j.alive then pcall(j.ncRec,UQ,UR,...)end return nil end
j.ncH=uC.SAB_NC.h end end)pcall(function()local dx=getgenv and getgenv()or _G j.robuxBlocked=0 dx.SAB_NOROBUX=dx.SAB_NOROBUX or{n=0,last=""}
if type(hookmetamethod)=="function"and type(getnamecallmethod)=="function"then local a8=dx.SAB_NOROBUX local eJ=game:GetService("MarketplaceService")
local US={PromptGift=true,PromptLimitedSquishy=true,PromptMultMoneyGamepass=true,PromptServerLuck=true,PromptShopCrate=true,PromptTimeSkip=true,PromptDoubleOfflineEarnings=true,FinishWaxOffer=true}
pcall(function()local iS=dx.SAB_NC if type(iS)~="table"then return end iS.h=function(uD,gb,...)if not j.alive then return nil end
pcall(j.ncRec,uD,gb,...)if uD==eJ and type(gb)=="string"and gb:sub(1,6)=="Prompt"then a8 .n,a8 .last=a8 .n+1,gb
return iS.BLOCK end if gb=="FireServer"or gb=="InvokeServer"then local uE,dy=pcall(function()return uD.Name end)
local m2,Y1,UT=...if uE and dy=="ClanRequest"and(m2=="refresh"or(m2=="create"and UT=="robux"))then dy="ClanRequest "..m2 end
if uE and dy=="DiceAction"and m2=="buy"then dy="ClanRequest refresh"end if uE and(US[dy]or dy=="ClanRequest refresh"or dy=="ClanRequest create")and j.alive then
a8 .n,a8 .last=a8 .n+1,dy return iS.BLOCK end end return nil end j.ncH=iS.h end)a8 .on,a8 .err=0,nil local Gw=setthreadidentity or setidentity
local function iT(uF,UU)task.spawn(function()if Gw then pcall(Gw,8)end local UW,UX=pcall(function()aA(eJ[uF]:Connect(function(UV,uG)
a8 .n,a8 .last=a8 .n+1,uF..(uG~=nil and(" #"..tostring(uG))or"")pcall(UU,UV,uG)end))end)if UW then a8 .on=a8 .on+1 else a8 .err=uF..": "..tostring(UX)end
end)end iT("PromptProductPurchaseRequested",function(uH,UY)eJ:SignalPromptProductPurchaseFinished(typeof(uH)=="Instance"and uH.UserId or uH,UY,false)
end)iT("PromptGamePassPurchaseRequested",function(UZ,U0)eJ:SignalPromptGamePassPurchaseFinished(UZ,U0,false)end)
iT("PromptPurchaseRequested",function(U1,U2)eJ:SignalPromptPurchaseFinished(U1,U2,false)end)iT("PromptBundlePurchaseRequested",function(U3,U4)eJ:SignalPromptBundlePurchaseFinished(U3,U4,false)end)
iT("PromptPremiumPurchaseRequested",function()eJ:SignalPromptPremiumPurchaseFinished(false)end)end local function Gx()
local U5,U6=pcall(function()local iU=game:GetService("CoreGui"):FindFirstChild("PurchasePromptApp")if iU and iU:IsA("ScreenGui")then
j.hidPurchaseApp=iU if iU.Enabled then iU.Enabled=false end end end)if not U5 then j.hideErr=tostring(U6)end end
task.spawn(function()local Gy=setthreadidentity or setidentity if Gy then pcall(Gy,8)end Gx()local Gz=dx.SAB_NOROBUX.n
task.delay(20,function()if j.alive and dx.SAB_NOROBUX.err then K("ROBUX GUARD: a purchase event is not watched - "..dx.SAB_NOROBUX.err:sub(1,100))end end)
while j.alive do task.wait(5)Gx()local gc=dx.SAB_NOROBUX if gc and gc.n>Gz then j.robuxBlocked,Gz=gc.n,gc.n K(("ROBUX PROMPT BLOCKED (%s) - %d so far"):format(gc.last,gc.n))
end end end)end)if m6 then aA(O.Idled:Connect(function()pcall(function()m6:CaptureController()m6:ClickButton2(Vector2 .new())end)end))
end task.spawn(function()for Y2=1,90 do if not j.alive then return end if O:GetAttribute("AutoRollOn")~=nil and aD()and(j.plot or dz())then break end
task.wait(1)end task.wait(2)if y.AutoRoll then M.apply("joined")end while j.alive do task.wait(30)local m3=ca()
if m3 and E.on()and not a3(m3 .name)then m3=nil end if j.alive and y.AutoRoll and j.running and not M.isOn()and not m3 and not al()
and not A.waiting and not A.on and not j.busy then M.apply("it was off")end end end)task.spawn(function()if not y.AutoStart then return end
j.reason,j.level="waiting for the game to load, then starting","wait"for Y3=1,120 do if not j.alive then return end
if j.running then return end j.plot=j.plot or dz()if aD()and j.plot and E.any()then d9(true,true)K("started by itself")
return end task.wait(1)end if j.alive and not j.running then K("gave up waiting to start - tap START")end end)
function j.farmLoop()j.gen=(j.gen or 0)+1 local U7=j.gen while j.alive and j.gen==U7 do j.loopAt=H()if j.running then
local U8,GA=pcall(OB)if not U8 and GA~=m7 then K("LOOP ERR "..tostring(GA))end end task.wait(0.1)end end task.spawn(function()
j.plot=dz()j.lastCollect=H()j.farmLoop()end)task.spawn(function()while j.alive do task.wait(10)if j.alive and j.loopAt and H()-j.loopAt>240 and aB.SAB_LOOPDOG~=false then
j.hangs=(j.hangs or 0)+1 K(("the farm loop hung in \"%s\" for 4 min - started again"):format(j.busyText~=""and j.busyText or"a step"))
j.busy,j.busyText=false,""task.spawn(j.farmLoop)end end end)m4("Ready. The butter button hides and shows the window.")
end local U_,uI=xpcall(GE,function(U9)return tostring(U9).."\n"..debug.traceback()end)if not U_ then pcall(function()warn("SAB "..eK.." ERROR: "..tostring(uI))end)
m4("It could not start: see the red box")pcall(function()setclipboard("SAB "..eK.." ERROR: "..tostring(uI))end)
pcall(function()local GB=(type(getgenv)=="function"and getgenv())or _G if type(GB.SAB_KILL)=="function"then GB.SAB_KILL()end
for Y4,Va in ipairs({"SABFarmGui","SABToggle"})do local GC=O.PlayerGui:FindFirstChild(Va)if GC then GC:Destroy()end
end end)pcall(function()local iV=Instance.new("ScreenGui")iV.Name="SABError"iV.ResetOnSpawn=false iV.DisplayOrder=1000
local bN=Instance.new("TextBox")bN.Size=UDim2 .new(0,340,0,170)bN.Position=UDim2 .new(0,10,0,50)bN.BackgroundColor3=Color3 .fromRGB(90,20,20)
bN.TextColor3=Color3 .new(1,1,1)bN.TextSize=11 bN.TextWrapped=true bN.ClearTextOnFocus=false bN.TextXAlignment=Enum.TextXAlignment.Left
bN.TextYAlignment=Enum.TextYAlignment.Top bN.Text="SAB "..eK.." failed to start. Send this text:\n"..tostring(uI)
bN.Parent=iV iV.Parent=O:WaitForChild("PlayerGui")end)end
