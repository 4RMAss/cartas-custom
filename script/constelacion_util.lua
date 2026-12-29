CR={}
CR.S=0xfa7
function CR.is(c) return c:IsSetCard(CR.S) end
function CR.mon(c) return CR.is(c) and c:IsMonster() end
function CR.fu(c) return c:IsFaceup() and CR.is(c) end
function CR.tuner(c) return CR.mon(c) and c:IsType(TYPE_TUNER) end
function CR.nontuner(c) return CR.mon(c) and not c:IsType(TYPE_TUNER) end
function CR.st(c) return CR.is(c) and c:IsSpellTrap() end
function CR.stars(tp) return Duel.GetMatchingGroupCount(function(c) return CR.fu(c) and c:IsMonster() end,tp,LOCATION_REMOVED,0,nil) end
function CR.has(n) return function(e) return CR.stars(e:GetHandlerPlayer())>=n end end
function CR.syn(tp) return Duel.IsExistingMatchingCard(function(c) return CR.fu(c) and c:IsType(TYPE_SYNCHRO) end,tp,LOCATION_MZONE,0,1,nil) end
function CR.E(c,t)
  local e=Effect.CreateEffect(c)
  if t.desc then e:SetDescription(aux.Stringid(c:GetOriginalCode(),t.desc)) end
  if t.type then e:SetType(t.type) end
  if t.code then e:SetCode(t.code) end
  if t.range then e:SetRange(t.range) end
  if t.prop then e:SetProperty(t.prop) end
  if t.cat then e:SetCategory(t.cat) end
  if t.trange then e:SetTargetRange(t.trange[1],t.trange[2]) end
  if t.hopt then e:SetCountLimit(1,{c:GetOriginalCode(),t.hopt}) end
  if t.opt then e:SetCountLimit(1) end
  if t.con then e:SetCondition(t.con) end
  if t.cost then e:SetCost(t.cost) end
  if t.tg then e:SetTarget(t.tg) end
  if t.op then e:SetOperation(t.op) end
  if t.val then e:SetValue(t.val) end
  c:RegisterEffect(e)
  return e
end
local function pick(tp,f,loc,ex,msg)
  Duel.Hint(HINT_SELECTMSG,tp,msg)
  return Duel.SelectMatchingCard(tp,f,tp,loc,0,1,1,ex)
end
function CR.add(loc,f)
  local function flt(c) return f(c) and (c:IsLocation(LOCATION_DECK|LOCATION_GRAVE) or c:IsFaceup()) and c:IsAbleToHand() end
  local tg=function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(flt,tp,loc,0,1,nil) end end
  local op=function(e,tp) local g=pick(tp,flt,loc,nil,HINTMSG_ATOHAND)
    if #g>0 then Duel.SendtoHand(g,nil,REASON_EFFECT) Duel.ConfirmCards(1-tp,g) end end
  return tg,op
end
function CR.summon(loc,f,pos,negate,notself)
  pos=pos or POS_FACEUP
  local function flt(c,e,tp) return f(c) and (not c:IsLocation(LOCATION_REMOVED) or c:IsFaceup())
    and (not notself or c~=e:GetHandler()) and c:IsCanBeSpecialSummoned(e,0,tp,false,false,pos) end
  local tg=function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.GetLocationCount(tp,LOCATION_MZONE)>0
    and Duel.IsExistingMatchingCard(flt,tp,loc,0,1,nil,e,tp) end end
  local op=function(e,tp) if Duel.GetLocationCount(tp,LOCATION_MZONE)<=0 then return end
    Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_SPSUMMON)
    local tc=Duel.SelectMatchingCard(tp,flt,tp,loc,0,1,1,nil,e,tp):GetFirst()
    if not tc then return end
    if Duel.SpecialSummonStep(tc,0,tp,tp,false,false,pos) and negate then
      for _,code in ipairs({EFFECT_DISABLE,EFFECT_DISABLE_EFFECT}) do
        local e1=Effect.CreateEffect(e:GetHandler()) e1:SetType(EFFECT_TYPE_SINGLE) e1:SetCode(code)
        e1:SetReset(RESET_EVENT|RESETS_STANDARD) tc:RegisterEffect(e1) end end
    Duel.SpecialSummonComplete() end
  return tg,op
end
function CR.banish(loc,f)
  local function flt(c) return f(c) and c:IsAbleToRemove() end
  local tg=function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsExistingMatchingCard(flt,tp,loc,0,1,nil) end end
  local op=function(e,tp) local g=pick(tp,flt,loc,nil,HINTMSG_REMOVE)
    if #g>0 then Duel.Remove(g,POS_FACEUP,REASON_EFFECT) end end
  return tg,op
end
function CR.cost(loc,f)
  local function flt(c) return f(c) and c:IsAbleToRemoveAsCost() end
  return function(e,tp,eg,ep,ev,re,r,rp,chk)
    if chk==0 then return Duel.IsExistingMatchingCard(flt,tp,loc,0,1,e:GetHandler()) end
    Duel.Remove(pick(tp,flt,loc,e:GetHandler(),HINTMSG_REMOVE),POS_FACEUP,REASON_COST) end
end
function CR.selfban(e,tp,eg,ep,ev,re,r,rp,chk)
  local c=e:GetHandler()
  if chk==0 then return c:IsAbleToRemoveAsCost() end
  Duel.Remove(c,POS_FACEUP,REASON_COST)
end
function CR.back(n)
  local function flt(c) return CR.fu(c) and c:IsMonster() and c:IsAbleToDeckAsCost() end
  return function(e,tp,eg,ep,ev,re,r,rp,chk)
    if chk==0 then return Duel.IsExistingMatchingCard(flt,tp,LOCATION_REMOVED,0,n,nil) end
    Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_TODECK)
    local g=Duel.SelectMatchingCard(tp,flt,tp,LOCATION_REMOVED,0,n,n,nil)
    Duel.SendtoDeck(g,nil,SEQ_DECKSHUFFLE,REASON_COST) end
end
function CR.draw(n)
  return function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then return Duel.IsPlayerCanDraw(tp,n) end end,
         function(e,tp) Duel.Draw(tp,n,REASON_EFFECT) end
end
function CR.destroyst(both)
  local function flt(c) return c:IsSpellTrap() end
  local tg=function(e,tp,eg,ep,ev,re,r,rp,chk) if chk==0 then
    return Duel.IsExistingMatchingCard(flt,tp,LOCATION_ONFIELD,LOCATION_ONFIELD,1,e:GetHandler()) end end
  local op=function(e,tp) Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_DESTROY)
    local g=Duel.SelectMatchingCard(tp,flt,tp,LOCATION_ONFIELD,LOCATION_ONFIELD,1,1,e:GetHandler())
    Duel.Destroy(g,REASON_EFFECT) end
  return tg,op
end
function CR.act(c,t)
  t.type=EFFECT_TYPE_ACTIVATE
  t.code=t.code or EVENT_FREE_CHAIN
  return CR.E(c,t)
end
function CR.onremove(c,tg,op,hopt)
  CR.E(c,{desc=0,type=EFFECT_TYPE_SINGLE|EFFECT_TYPE_TRIGGER_O,code=EVENT_REMOVE,prop=EFFECT_FLAG_DELAY,hopt=hopt,tg=tg,op=op})
end
function CR.onsummon(c,tg,op,hopt,special)
  local e=CR.E(c,{desc=0,type=EFFECT_TYPE_SINGLE|EFFECT_TYPE_TRIGGER_O,code=EVENT_SUMMON_SUCCESS,prop=EFFECT_FLAG_DELAY,hopt=hopt,tg=tg,op=op})
  if special then local e2=e:Clone() e2:SetCode(EVENT_SPSUMMON_SUCCESS) c:RegisterEffect(e2) end
end
function CR.onsynchro(c,tg,op,cost)
  CR.E(c,{desc=0,type=EFFECT_TYPE_SINGLE|EFFECT_TYPE_TRIGGER_O,code=EVENT_SPSUMMON_SUCCESS,prop=EFFECT_FLAG_DELAY,
    con=function(e) return e:GetHandler():IsSummonType(SUMMON_TYPE_SYNCHRO) end,cost=cost,tg=tg,op=op})
end
function CR.synban(c)
  CR.E(c,{type=EFFECT_TYPE_SINGLE|EFFECT_TYPE_TRIGGER_F,code=EVENT_BE_MATERIAL,
    con=function(e,tp,eg,ep,ev,re,r) return r==REASON_SYNCHRO and e:GetHandler():IsLocation(LOCATION_GRAVE) end,
    op=function(e) local c=e:GetHandler() if c:IsRelateToEffect(e) then Duel.Remove(c,POS_FACEUP,REASON_EFFECT) end end})
end
function CR.proc(c,cond,n)
  local e=CR.E(c,{type=EFFECT_TYPE_FIELD,code=EFFECT_SPSUMMON_PROC,range=LOCATION_HAND,prop=EFFECT_FLAG_UNCOPYABLE,
    con=function(e,c) if c==nil then return true end local tp=c:GetControler()
      return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and cond(tp) end})
  if n then e:SetCountLimit(1,{c:GetOriginalCode(),n},EFFECT_COUNT_CODE_OATH) end
end
function CR.synchro(c)
  c:EnableReviveLimit()
  Synchro.AddProcedure(c,function(c) return CR.tuner(c) end,1,1,Synchro.NonTuner(nil),1,99)
end

function CR.astralpool(tp,c,sc)
 return Duel.GetMatchingGroup(function(m) return m~=c and CR.nontuner(m) and m:IsFaceup() and m:IsCanBeSynchroMaterial(sc,c) and (not m:IsLocation(LOCATION_REMOVED) or m:IsAbleToDeck()) end,tp,LOCATION_MZONE|LOCATION_REMOVED,0,nil)
end
function CR.astralcheck(g,tp,c,sc)
  if not g:IsExists(Card.IsLocation,1,nil,LOCATION_REMOVED) then return false end
  local lv=c:GetLevel()
  for m in g:Iter() do lv=lv+m:GetLevel() end
  if lv~=sc:GetLevel() then return false end
  if sc:IsCode(96418031) and (#g~=1 or not g:IsExists(Card.IsCode,1,nil,96418026) or c:GetLevel()~=4 or CR.stars(tp)<5) then return false end
  local mg=g:Clone() mg:AddCard(c)
  return Duel.GetLocationCountFromEx(tp,tp,mg,sc)>0
end
function CR.rescon(tp,c,sc) return function(sg) return CR.astralcheck(sg,tp,c,sc) end end
function CR.astralfilter(sc,e,tp,c)
  if not CR.mon(sc) or not sc:IsType(TYPE_SYNCHRO) or not sc:IsCanBeSpecialSummoned(e,SUMMON_TYPE_SYNCHRO,tp,false,false) then return false end
  local g=CR.astralpool(tp,c,sc)
  return #g>0 and aux.SelectUnselectGroup(g,e,tp,1,#g,CR.rescon(tp,c,sc),0)
end
function CR.astraltg(e,tp,eg,ep,ev,re,r,rp,chk)
  if chk==0 then return Duel.IsExistingMatchingCard(CR.astralfilter,tp,LOCATION_EXTRA,0,1,nil,e,tp,e:GetHandler()) end
  Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,1,tp,LOCATION_EXTRA)
end
function CR.astralop(e,tp)
  local c=e:GetHandler() if not c:IsRelateToEffect(e) or not c:IsFaceup() then return end
  Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_SPSUMMON)
  local sc=Duel.SelectMatchingCard(tp,CR.astralfilter,tp,LOCATION_EXTRA,0,1,1,nil,e,tp,c):GetFirst() if not sc then return end
  local g=CR.astralpool(tp,c,sc)
  local sg=aux.SelectUnselectGroup(g,e,tp,1,#g,CR.rescon(tp,c,sc),1,tp,HINTMSG_SMATERIAL)
  if not sg or #sg==0 then return end
  sg:AddCard(c) sc:SetMaterial(sg)
  local bg=sg:Filter(Card.IsLocation,nil,LOCATION_REMOVED) sg:Sub(bg)
  Duel.SendtoDeck(bg,nil,SEQ_DECKSHUFFLE,REASON_EFFECT|REASON_MATERIAL|REASON_SYNCHRO)
  Duel.SendtoGrave(sg,REASON_EFFECT|REASON_MATERIAL|REASON_SYNCHRO)
  for m in sg:Iter() do Duel.RaiseSingleEvent(m,EVENT_BE_MATERIAL,e,REASON_SYNCHRO,tp,tp,0) end
  Duel.BreakEffect()
  if Duel.SpecialSummon(sc,SUMMON_TYPE_SYNCHRO,tp,tp,false,false,POS_FACEUP)>0 then sc:CompleteProcedure() end
end
