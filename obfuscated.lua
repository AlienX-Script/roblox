--[[
 /$$$$$$$                       /$$                           /$$                     /$$       /$$                        /$$$$$$  /$$ /$$                     /$$   /$$        /$$$$$$              /$$     /$$               /$$$  /$$$$$$  /$$ /$$                     /$$   /$$       /$$    /$$ /$$      /$$ /$$$        
| $$__  $$                     | $$                          | $$                    | $$      | $$                       /$$__  $$| $$|__/                    | $$  / $$       /$$__  $$            | $$    | $$              /$$_/ /$$__  $$| $$|__/                    | $$  / $$      | $$   | $$| $$$    /$$$|_  $$       
| $$  \ $$ /$$$$$$   /$$$$$$  /$$$$$$    /$$$$$$   /$$$$$$$ /$$$$$$    /$$$$$$   /$$$$$$$      | $$$$$$$  /$$   /$$      | $$  \ $$| $$ /$$  /$$$$$$  /$$$$$$$ |  $$/ $$/      | $$  \ $$ /$$   /$$ /$$$$$$  | $$$$$$$        /$$/  | $$  \ $$| $$ /$$  /$$$$$$  /$$$$$$$ |  $$/ $$/      | $$   | $$| $$$$  /$$$$  \  $$      
| $$$$$$$//$$__  $$ /$$__  $$|_  $$_/   /$$__  $$ /$$_____/|_  $$_/   /$$__  $$ /$$__  $$      | $$__  $$| $$  | $$      | $$$$$$$$| $$| $$ /$$__  $$| $$__  $$ \  $$$$/       | $$$$$$$$| $$  | $$|_  $$_/  | $$__  $$      | $$   | $$$$$$$$| $$| $$ /$$__  $$| $$__  $$ \  $$$$/       |  $$ / $$/| $$ $$/$$ $$   | $$      
| $$____/| $$  \__/| $$  \ $$  | $$    | $$$$$$$$| $$        | $$    | $$$$$$$$| $$  | $$      | $$  \ $$| $$  | $$      | $$__  $$| $$| $$| $$$$$$$$| $$  \ $$  >$$  $$       | $$__  $$| $$  | $$  | $$    | $$  \ $$      | $$   | $$__  $$| $$| $$| $$$$$$$$| $$  \ $$  >$$  $$        \  $$ $$/ | $$  $$$| $$   | $$      
| $$     | $$      | $$  | $$  | $$ /$$| $$_____/| $$        | $$ /$$| $$_____/| $$  | $$      | $$  | $$| $$  | $$      | $$  | $$| $$| $$| $$_____/| $$  | $$ /$$/\  $$      | $$  | $$| $$  | $$  | $$ /$$| $$  | $$      |  $$  | $$  | $$| $$| $$| $$_____/| $$  | $$ /$$/\  $$        \  $$$/  | $$\  $ | $$   /$$/      
| $$     | $$      |  $$$$$$/  |  $$$$/|  $$$$$$$|  $$$$$$$  |  $$$$/|  $$$$$$$|  $$$$$$$      | $$$$$$$/|  $$$$$$$      | $$  | $$| $$| $$|  $$$$$$$| $$  | $$| $$  \ $$      | $$  | $$|  $$$$$$/  |  $$$$/| $$  | $$       \  $$$| $$  | $$| $$| $$|  $$$$$$$| $$  | $$| $$  \ $$         \  $/   | $$ \/  | $$ /$$$/       
|__/     |__/       \______/    \___/   \_______/ \_______/   \___/   \_______/ \_______/      |_______/  \____  $$      |__/  |__/|__/|__/ \_______/|__/  |__/|__/  |__/      |__/  |__/ \______/    \___/  |__/  |__/        \___/|__/  |__/|__/|__/ \_______/|__/  |__/|__/  |__/          \_/    |__/     |__/|___/        
                                                                                                          /$$  | $$                                                                                                                                                                                                            
                                                                                                         |  $$$$$$/                                                                                                                                                                                                            
                                                                                                          \______/                                                                                                                                                                                                             
--]]
return (function(...)
local _upe4da0b=unpack or table.unpack
local pack=function(...) return {n=select("#",...),...} end
local band,bor,bxor,shl,shr
do
  local function bits(x,y,f)
    x=x%4294967296;y=y%4294967296;local r=0;local p=1
    for i=1,32 do
      local xb=x%2;local yb=y%2
      if f(xb,yb) then r=r+p end
      x=(x-xb)/2;y=(y-yb)/2;p=p*2
    end
    if r>=2147483648 then r=r-4294967296 end
    return r
  end
  band=function(x,y) return bits(x,y,function(a,b) return a==1 and b==1 end) end
  bor=function(x,y) return bits(x,y,function(a,b) return a==1 or b==1 end) end
  bxor=function(x,y) return bits(x,y,function(a,b) return a~=b end) end
  shl=function(x,n) if n<0 then return shr(x,-n) end;if n>=32 then return 0 end;local r=math.floor((x%4294967296)*2^n%4294967296);if r>=2147483648 then r=r-4294967296 end;return r end
  shr=function(x,n) if n<0 then return shl(x,-n) end;if n>=32 then return x<0 and -1 or 0 end;return math.floor((x%4294967296)/2^n) end
end
local _x9e5f8c={}
local function _alc127dd(reason)
  pcall(function()
    local g=(getgenv and getgenv()) or _G
    local f=g and g.AlienXSecurityAlert
    if type(f)=="function" then
      f(reason,{source="vm_integrity",severity="high"})
    end
  end)
end

local _pb58e65={}
_pb58e65[#_pb58e65+1]="xntFbiRd99EosJHjWNPmCKcHftzxQADoOSwx419qzMu/QXqbPpGBSRPTPz66UDVfDBC/dOxWXdEYzlou9OVVJcXmiR3+1LDKp9eVXyAO+INgmBDqoVv2Rovmtf9KIeqQQOyR6/iiQckFBVkuVu6/v8rFBuEVULRJqipv0SyTGiB9sOP+oJyy/PPgLzKata8Q7Nal9R6C4Qf69aIgly1MR9w0n7OAwLPm24u4uorrT0E0rHrEdeF3Or=="
_pb58e65=table.concat(_pb58e65)
local _b2bcdb8={}
do
  local layers={{"cz/oLmBhieNsy0PgMWS5pb38kJd2QTt+KvUDuGI6wXaVH7jArlxY1COqnfZER9F4",1884245628.0},{"jw8oU0A25zICixSGFkDOeMZ+9yvhB3gfHaVsJ1TrdPb6tQlpYEqLKmW74/XNunRc",429886948.0},{"X6E8eZSCgG+k/Mfsp0To1OAwyuIz2jB3LrDqN7R9nKcWHd5PUilVbhxvQtaY4mJF",1663986712.0}}
  local data=_pb58e65
  for li=1,#layers do
    local alphabet=layers[li][1]
    local rev={}
    for i=1,#alphabet do rev[string.sub(alphabet,i,i)]=i-1 end
    local state=layers[li][2]
    local out={}
    for i=1,#data,4 do
      local c1=string.sub(data,i,i)
      local c2=string.sub(data,i+1,i+1)
      local c3=string.sub(data,i+2,i+2)
      local c4=string.sub(data,i+3,i+3)
      local v=(rev[c1] or 0)*262144+(rev[c2] or 0)*4096
        +(c3~="=" and (rev[c3] or 0)*64 or 0)+(c4~="=" and (rev[c4] or 0) or 0)
      local nbytes=c4~="=" and 3 or (c3~="=" and 2 or 1)
      local raw={math.floor(v/65536)%256,math.floor(v/256)%256,v%256}
      for k=1,nbytes do
        local plain=(raw[k]-state)%256
        out[#out+1]=plain
        state=(state*75+plain+74)%2147483647
      end
    end
    if li<#layers then
      local parts={}
      for i=1,#out,1024 do
        local chunk={}
        for k=i,math.min(i+1023,#out) do chunk[#chunk+1]=string.char(out[k]) end
        parts[#parts+1]=table.concat(chunk)
      end
      data=table.concat(parts)
    else
      _b2bcdb8=out
    end
  end
  local h=5381
  for i=1,#_b2bcdb8 do h=((h*33)+_b2bcdb8[i])%2147483647 end
  h=((h*33)+#_b2bcdb8)%2147483647
  if h~=1046245571 then
    _alc127dd("VM 载荷完整性校验失败")
    error("invalid payload")
  end
end
if (9550*12755+31271)~=121841521 or type(string.byte)~="function" or type(table.concat)~="function" then
  _alc127dd("VM 运行时完整性校验失败")
  error("invalid payload")
end
local _ic6995c=1
local function _rufcd40d()
  local r=0;local shift=1
  while true do
    local byte=_b2bcdb8[_ic6995c];_ic6995c=_ic6995c+1
    r=r+(byte%128)*shift
    if byte<128 then break end
    shift=shift*128
  end
  return r
end
local function _rs50384f()
  local v=_rufcd40d()
  if v%2==0 then return v/2 end
  return -(v+1)/2
end
local function _rpc2d405()
  local proto={}
  proto.ka=_rs50384f();proto.kb=_rs50384f();proto.cseed=_rufcd40d()
  proto.opmap={}
  for i=1,55 do proto.opmap[_rufcd40d()]=i end
  proto.params=_rufcd40d()
  proto.vararg=_rufcd40d()
  proto.slots=_rufcd40d()
  local nc=_rufcd40d();proto.consts={}
  for i=1,nc do
    local tag=_b2bcdb8[_ic6995c];_ic6995c=_ic6995c+1
    if tag==0 then proto.consts[i]={0,nil,true,nil}
    elseif tag==1 then proto.consts[i]={1,false,true,false}
    elseif tag==2 then proto.consts[i]={2,true,true,true}
    else
      local len=_rufcd40d();local chars={}
      for k=1,len do chars[k]=string.char(_b2bcdb8[_ic6995c]);_ic6995c=_ic6995c+1 end
      proto.consts[i]={tag,table.concat(chars),false,nil}
    end
  end
  local nu=_rufcd40d();proto.upvals={}
  for i=1,nu do proto.upvals[i]={_rufcd40d(),_rufcd40d()} end
  local ni=_rufcd40d();proto.code={}
  for i=1,ni do
    local ins={_rufcd40d(),_rs50384f(),_rs50384f()}
    if proto.opmap[ins[1]]==36 then ins[4]=_rs50384f() end
    proto.code[i]=ins
  end
  local np=_rufcd40d();proto.protos={}
  for i=1,np do proto.protos[i]=_rpc2d405() end
  return proto
end
local function _gc6f3af0(proto,i)
  local e=proto.consts[i]
  if e[3] then return e[4] end
  local cipher=e[2]
  local state=(proto.cseed+i*40503)%2147483647
  local chars={}
  for k=1,#cipher do
    local plain=(string.byte(cipher,k)-state)%256
    chars[k]=string.char(plain)
    state=(state*75+plain+74)%2147483647
  end
  local v=table.concat(chars)
  if e[1]==3 then v=tonumber(v) end
  e[4]=v;e[3]=true;e[2]=nil
  return v
end
local _mb59c36=_rpc2d405()
local _run1d164d
local function _cl993d8e(proto,upvals)
  return function(...)
    return _run1d164d(proto,upvals,{...},select("#",...))
  end
end
_run1d164d=function(proto,upvals,args,argc)
  local env=(getfenv and getfenv(1)) or _ENV or _G
  local locals={}
  for i=1,proto.params do locals[i]={args[i]} end
  local vargs={};local vargc=0
  if proto.vararg==1 then
    for i=proto.params+1,argc do vargc=vargc+1;vargs[vargc]=args[i] end
  end
  local consts=proto.consts
  local code=proto.code
  local opmap=proto.opmap;local ka=proto.ka;local kb=proto.kb

  local st={};local sp=0;local pc=1
  while true do
    local ins=code[pc];pc=pc+1
    local op=opmap[ins[1]];local a=ins[2]-ka;local b=ins[3]-kb
    if op==32 then env[(consts[a+1][3] and consts[a+1][4] or _gc6f3af0(proto,a+1))]=st[sp];st[sp]=nil;sp=sp-1
      elseif op==39 then local v=st[sp];sp=sp-1;if not v then pc=pc+a end
      elseif op==15 then sp=sp+1;st[sp]=true
      elseif op==8 then sp=sp-1;st[sp]=math.floor(st[sp]/st[sp+1])
      elseif op==52 then sp=sp+1;st[sp]={}
      elseif op==43 then local gn=(consts[a+1][3] and consts[a+1][4] or _gc6f3af0(proto,a+1));local gv=_x9e5f8c[gn];if gv==nil then gv=env[gn] end;sp=sp+1;st[sp]=gv
      elseif op==9 then st[sp]=#st[sp]
      elseif op==44 then pc=a+pc
      elseif op==47 then upvals[a+1][1]=st[sp];st[sp]=nil;sp=sp-1
      elseif op==42 then local y=st[sp];sp=sp-1;st[sp]=st[sp]>=y;st[sp+1]=nil
      elseif op==51 then local out={};local n=a;if b==1 then local cnt=st[sp];sp=sp-1;local base=sp-cnt-a+1;for i=1,a+cnt do out[i]=st[base+i-1] end;n=a+cnt;else local base=sp-a+1;for i=1,a do out[i]=st[base+i-1] end end;return _upe4da0b(out,1,n)
      elseif op==29 then sp=sp-1;st[sp]=st[sp]<=st[sp+1]
      elseif op==10 then sp=sp-1;st[sp+1]=nil
      elseif op==36 then local f=locals[a+1][1];local s=locals[a+2][1];local c=locals[a+3][1];local res={f(s,c)};if res[1]==nil then pc=pc+ins[4]-ka else locals[a+3][1]=res[1];for i=1,b do sp=sp+1;st[sp]=res[i] end end
      elseif op==30 then sp=sp-1;st[sp]=bor(st[sp],st[sp+1])
      elseif op==1 then sp=sp+1;st[sp]=false
      elseif op==33 then local c=locals[a+1];if c then c[1]=st[sp] else locals[a+1]={st[sp]} end;st[sp]=nil;sp=sp-1
      elseif op==4 then local t=st[sp];st[sp]=t[(consts[a+1][3] and consts[a+1][4] or _gc6f3af0(proto,a+1))];sp=sp+1;st[sp]=t
      elseif op==53 then st[sp-1]=st[sp-1]-st[sp];st[sp]=nil;sp=sp-1
      elseif op==28 then sp=sp-1;st[sp]=shr(st[sp],st[sp+1])
      elseif op==40 then st[sp-1]=st[sp-1]<st[sp];st[sp]=nil;sp=sp-1
      elseif op==20 then sp=sp-1;st[sp]=st[sp]/st[sp+1]
      elseif op==5 then local cnt=st[sp];sp=sp-1;local base=sp-cnt;local t=st[base];for i=1,cnt do t[a+i-1]=st[base+i] end;for i=base+1,sp do st[i]=nil end;sp=base
      elseif op==12 then local y=st[sp];sp=sp-1;st[sp]=st[sp]^y;st[sp+1]=nil
      elseif op==7 then st[sp]=st[sp][(consts[a+1][3] and consts[a+1][4] or _gc6f3af0(proto,a+1))]
      elseif op==27 then local child=proto.protos[a+1];local ups={};for i=1,#child.upvals do local d=child.upvals[i];if d[1]==0 then ups[i]=locals[d[2]+1] or {} ;locals[d[2]+1]=ups[i];else ups[i]=upvals[d[2]+1] end end;sp=sp+1;st[sp]=_cl993d8e(child,ups)
      elseif op==26 then local y=st[sp];sp=sp-1;st[sp]=st[sp]+y;st[sp+1]=nil
      elseif op==34 then local y=st[sp];sp=sp-1;st[sp]=st[sp]..y;st[sp+1]=nil
      elseif op==11 then sp=sp+1;st[sp]=nil
      elseif op==23 then st[sp+1]=st[sp-1];st[sp+2]=st[sp];sp=sp+2
      elseif op==25 then st[sp]=bxor(st[sp],4294967295)
      elseif op==18 then pc=pc
      elseif op==13 then locals[a+1]={}
      elseif op==55 then sp=sp+1;st[sp]=upvals[a+1][1]
      elseif op==22 then sp=sp-1;st[sp]=band(st[sp],st[sp+1])
      elseif op==38 then local nargs;if a<0 then local cnt=st[sp];sp=sp-1;nargs=(-a-1)+cnt else nargs=a end;local fpos=sp-nargs;local fn=st[fpos];local args={};for i=1,nargs do args[i]=st[fpos+i] end;for i=fpos,sp do st[i]=nil end;sp=fpos-1;local res=pack(fn(_upe4da0b(args,1,nargs)));local rcnt=res.n;if b<0 then for i=1,rcnt do sp=sp+1;st[sp]=res[i] end;sp=sp+1;st[sp]=rcnt;else for i=1,b do sp=sp+1;st[sp]=res[i] end end
      elseif op==24 then if a<0 then for i=1,vargc do sp=sp+1;st[sp]=vargs[i] end;sp=sp+1;st[sp]=vargc else sp=sp+1;st[sp]=vargs[1] end
      elseif op==35 then local y=st[sp];sp=sp-1;st[sp]=st[sp]*y;st[sp+1]=nil
      elseif op==16 then sp=sp-1;st[sp]=bxor(st[sp],st[sp+1])
      elseif op==54 then local v=st[sp];sp=sp-1;if v then pc=pc+a end
      elseif op==21 then sp=sp-1;st[sp]=st[sp]~=st[sp+1]
      elseif op==41 then local v=st[sp];local k=st[sp-1];local t=st[sp-2];sp=sp-3;t[k]=v
      elseif op==31 then sp=sp+1;st[sp]=st[sp-1]
      elseif op==48 then sp=sp+1;st[sp]=(consts[a+1][3] and consts[a+1][4] or _gc6f3af0(proto,a+1))
      elseif op==46 then local cnt=st[sp];sp=sp-1;if cnt>a then for i=1,cnt-a do st[sp]=nil;sp=sp-1 end;elseif cnt<a then for i=1,a-cnt do sp=sp+1;st[sp]=nil end end
      elseif op==3 then local y=st[sp];sp=sp-1;st[sp]=st[sp]%y;st[sp+1]=nil
      elseif op==37 then sp=sp-1;st[sp]=shl(st[sp],st[sp+1])
      elseif op==19 then st[sp]=-st[sp]
      elseif op==6 then sp=sp+1;local c=locals[a+1];if c then st[sp]=c[1] else st[sp]=nil end
      elseif op==2 then st[sp]=not st[sp]
      elseif op==14 then local step=st[sp];local limit=st[sp-1];local start=st[sp-2];sp=sp-3;start=tonumber(start);limit=tonumber(limit);step=tonumber(step);if not start then error("'for' initial value must be a number") end;if not limit then error("'for' limit must be a number") end;if not step then error("'for' step must be a number") end;locals[a+1]={start};locals[a+2]={limit};locals[a+3]={step}
      elseif op==50 then local y=st[sp];sp=sp-1;st[sp]=st[sp]==y;st[sp+1]=nil
      elseif op==17 then local k=st[sp];sp=sp-1;st[sp]=st[sp][k]
      elseif op==49 then local y=st[sp];sp=sp-1;st[sp]=st[sp]>y;st[sp+1]=nil
      elseif op==45 then local i=locals[a+1][1]+locals[a+3][1];locals[a+1][1]=i;local limit=locals[a+2][1];local step=locals[a+3][1];if (step>0 and i<=limit) or (step<0 and i>=limit) or step==0 then pc=pc+b end
      else _alc127dd("VM 指令流完整性校验失败");error("invalid opcode") end
  end
end
return _cl993d8e(_mb59c36,{})(_upe4da0b({...},1,select("#",...)))
end)(...)
