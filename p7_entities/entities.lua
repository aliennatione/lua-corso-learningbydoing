-- Progetto 7: Sistema di entità con classi (ECS semplificato)
-- Concetti: OOP avanzata, metatavole, pattern architetturali, sistemi

-- ============================================================
-- ENTITY
-- ============================================================
local Entity = {}
Entity.__index = Entity
local next_id = 1

function Entity.nuovo(tipo)
  local self = setmetatable({
    id          = next_id,
    tipo        = tipo,
    componenti  = {},
    attivo      = true
  }, Entity)
  next_id = next_id + 1
  return self
end

function Entity:aggiungi(nome_comp, dati)
  self.componenti[nome_comp] = dati
  return self  -- method chaining
end

function Entity:get(nome_comp)
  return self.componenti[nome_comp]
end

function Entity:ha(nome_comp)
  return self.componenti[nome_comp] ~= nil
end

function Entity:rimuovi(nome_comp)
  self.componenti[nome_comp] = nil
  return self
end

function Entity:__tostring()
  local comps = {}
  for k in pairs(self.componenti) do comps[#comps+1] = k end
  table.sort(comps)
  return string.format("Entity#%d(%s)[%s]",
    self.id, self.tipo, table.concat(comps, ","))
end

-- ============================================================
-- WORLD
-- ============================================================
local World = {}
World.__index = World

function World.nuovo()
  return setmetatable({
    entità  = {},
    sistemi = {}
  }, World)
end

function World:spawn(tipo)
  local e = Entity.nuovo(tipo)
  self.entità[e.id] = e
  return e
end

function World:distruggi(id)
  self.entità[id] = nil
end

-- Query: restituisce tutte le entità che hanno tutti i componenti richiesti
function World:query(...)
  local componenti_richiesti = {...}
  local risultato = {}
  for _, e in pairs(self.entità) do
    if e.attivo then
      local match = true
      for _, comp in ipairs(componenti_richiesti) do
        if not e:ha(comp) then match = false; break end
      end
      if match then risultato[#risultato+1] = e end
    end
  end
  -- ordina per id per output deterministico
  table.sort(risultato, function(a,b) return a.id < b.id end)
  return risultato
end

function World:aggiungi_sistema(nome, fn)
  self.sistemi[#self.sistemi+1] = {nome=nome, fn=fn}
end

function World:aggiorna(dt)
  for _, sistema in ipairs(self.sistemi) do
    sistema.fn(self, dt)
  end
end

-- ============================================================
-- SISTEMI
-- ============================================================

-- Sistema: aggiorna posizione in base alla velocità
local function sistema_movimento(world, dt)
  for _, e in ipairs(world:query("posizione", "velocita")) do
    local pos = e:get("posizione")
    local vel = e:get("velocita")
    pos.x = pos.x + vel.vx * dt
    pos.y = pos.y + vel.vy * dt
  end
end

-- Sistema: controlla collisioni tra entità con salute
local function sistema_collisione(world, dt)
  local mobili = world:query("posizione", "salute")
  for i = 1, #mobili do
    for j = i+1, #mobili do
      local a, b = mobili[i], mobili[j]
      local pa = a:get("posizione")
      local pb = b:get("posizione")
      local dist = math.sqrt((pa.x-pb.x)^2 + (pa.y-pb.y)^2)
      if dist < 1.5 then
        local sa = a:get("salute")
        local sb = b:get("salute")
        local danno = 5
        sa.hp = math.max(0, sa.hp - danno)
        sb.hp = math.max(0, sb.hp - danno)
        local na = a:get("nome") and a:get("nome").valore or ("Entity#"..a.id)
        local nb = b:get("nome") and b:get("nome").valore or ("Entity#"..b.id)
        print(string.format("  💥 Collisione! %s vs %s (dist=%.2f, -%d HP ciascuno)",
          na, nb, dist, danno))
      end
    end
  end
end

-- Sistema: raccolta tesori
local function sistema_raccolta(world, dt)
  local giocatori = world:query("posizione", "nome", "salute")
  local tesori    = world:query("posizione", "raccoglibile")

  for _, g in ipairs(giocatori) do
    for _, t in ipairs(tesori) do
      if not t.attivo then goto continue end
      local pg = g:get("posizione")
      local pt = t:get("posizione")
      local dist = math.sqrt((pg.x-pt.x)^2 + (pg.y-pt.y)^2)
      if dist < 1.0 then
        local r = t:get("raccoglibile")
        local ng = g:get("nome").valore
        print(string.format("  💰 %s raccoglie %s (valore: %d)!", ng, r.tipo, r.valore))
        t.attivo = false
      end
      ::continue::
    end
  end
end

-- Sistema: stampa stato
local function sistema_hud(world, dt)
  for _, e in ipairs(world:query("posizione", "nome")) do
    local pos = e:get("posizione")
    local hp  = e:get("salute")
    local vel = e:get("velocita")
    io.write(string.format("  %-12s pos=(%.1f,%.1f)",
      e:get("nome").valore, pos.x, pos.y))
    if hp  then io.write(string.format(" HP=%d/%d", hp.hp, hp.max)) end
    if vel then io.write(string.format(" vel=(%.1f,%.1f)", vel.vx, vel.vy)) end
    print()
  end
end

-- ============================================================
-- SETUP MONDO
-- ============================================================
local world = World.nuovo()

-- Giocatore
world:spawn("giocatore")
  :aggiungi("nome",     {valore="Eroe"})
  :aggiungi("posizione",{x=0,   y=0})
  :aggiungi("velocita", {vx=1.2, vy=0.5})
  :aggiungi("salute",   {hp=100, max=100})

-- Nemico
world:spawn("nemico")
  :aggiungi("nome",     {valore="Goblin"})
  :aggiungi("posizione",{x=6,   y=3})
  :aggiungi("velocita", {vx=-0.8, vy=0.3})
  :aggiungi("salute",   {hp=50, max=50})

-- Secondo nemico
world:spawn("nemico")
  :aggiungi("nome",     {valore="Orco"})
  :aggiungi("posizione",{x=10,  y=0})
  :aggiungi("velocita", {vx=-0.5, vy=0.1})
  :aggiungi("salute",   {hp=80, max=80})

-- Tesori
world:spawn("tesoro")
  :aggiungi("nome",        {valore="Tesoro1"})
  :aggiungi("posizione",   {x=3,  y=1})
  :aggiungi("raccoglibile",{tipo="oro",    valore=100})

world:spawn("tesoro")
  :aggiungi("nome",        {valore="Tesoro2"})
  :aggiungi("posizione",   {x=7,  y=4})
  :aggiungi("raccoglibile",{tipo="gemma",  valore=250})

-- Registra sistemi (ordine importante!)
world:aggiungi_sistema("movimento",  sistema_movimento)
world:aggiungi_sistema("collisione", sistema_collisione)
world:aggiungi_sistema("raccolta",   sistema_raccolta)

-- ============================================================
-- SIMULAZIONE
-- ============================================================
print("=== SISTEMA ECS — SIMULAZIONE ===\n")
print("Entità nel mondo:")
for _, e in pairs(world.entità) do
  print("  " .. tostring(e))
end

print("\n--- Inizio simulazione (10 step, dt=0.5) ---")
for step = 1, 10 do
  print(string.format("\n[Step %d]", step))
  world:aggiorna(0.5)
  sistema_hud(world, 0)
end

print("\n=== FINE SIMULAZIONE ===")
local vivi = world:query("salute")
print(string.format("Entità ancora attive con salute: %d", #vivi))
for _, e in ipairs(vivi) do
  local s = e:get("salute")
  local n = e:get("nome") and e:get("nome").valore or ("Entity#"..e.id)
  print(string.format("  %s: %d/%d HP", n, s.hp, s.max))
end
