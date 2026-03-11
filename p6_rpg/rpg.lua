-- Progetto 6: Mini RPG da riga di comando
-- Concetti: OOP con metatavole, setmetatable, __index, classi, stato di gioco

math.randomseed(os.time())

-- ============================================================
-- CLASSE PERSONAGGIO
-- ============================================================
local Personaggio = {}
Personaggio.__index = Personaggio

function Personaggio.nuovo(nome, classe)
  local stats = {
    guerriero = {hp=100, attacco=15, difesa=10, magia=2},
    mago      = {hp=60,  attacco=8,  difesa=4,  magia=20},
    ladro     = {hp=75,  attacco=12, difesa=7,  magia=5}
  }
  local base = stats[classe] or stats.guerriero
  return setmetatable({
    nome       = nome,
    classe     = classe,
    hp         = base.hp,
    hp_max     = base.hp,
    attacco    = base.attacco,
    difesa     = base.difesa,
    magia      = base.magia,
    livello    = 1,
    esperienza = 0,
    inventario = {},
    oro        = 10
  }, Personaggio)
end

function Personaggio:stato()
  return string.format("[%s - %s Lv.%d | HP: %d/%d | Oro: %d]",
    self.nome, self.classe, self.livello,
    self.hp, self.hp_max, self.oro)
end

function Personaggio:attacca(nemico)
  local danno = math.max(1, self.attacco - nemico.difesa + math.random(-3, 3))
  nemico.hp = nemico.hp - danno
  return danno
end

function Personaggio:cura(quantita)
  self.hp = math.min(self.hp_max, self.hp + quantita)
end

function Personaggio:guadagna_exp(exp)
  self.esperienza = self.esperienza + exp
  local soglia = self.livello * 100
  if self.esperienza >= soglia then
    self.livello    = self.livello + 1
    self.hp_max     = self.hp_max + 10
    self.hp         = self.hp_max
    self.attacco    = self.attacco + 2
    print(string.format("⭐ LEVEL UP! %s è ora livello %d!", self.nome, self.livello))
  end
end

-- ============================================================
-- NEMICI
-- ============================================================
local nemici_template = {
  {nome="Goblin",    hp=30,  attacco=8,  difesa=2,  exp=25,  oro=5},
  {nome="Scheletro", hp=45,  attacco=10, difesa=5,  exp=40,  oro=8},
  {nome="Orco",      hp=70,  attacco=15, difesa=8,  exp=70,  oro=15},
  {nome="Drago",     hp=150, attacco=25, difesa=12, exp=200, oro=50}
}

local function spawn_nemico(livello)
  local idx = math.min(math.random(1, livello+1), #nemici_template)
  local t = nemici_template[idx]
  return {
    nome    = t.nome,
    hp      = t.hp + (livello-1)*10,
    hp_max  = t.hp + (livello-1)*10,
    attacco = t.attacco + (livello-1)*2,
    difesa  = t.difesa,
    exp     = t.exp,
    oro     = t.oro + math.random(0, livello*3)
  }
end

-- ============================================================
-- COMBATTIMENTO
-- ============================================================
local function combatti(giocatore, nemico)
  print(string.format("\n⚔️  Appare un %s! (HP: %d)", nemico.nome, nemico.hp))

  while giocatore.hp > 0 and nemico.hp > 0 do
    print("\n" .. giocatore:stato())
    print(string.format("Nemico: %s HP: %d/%d", nemico.nome, nemico.hp, nemico.hp_max))
    print("1. Attacca  2. Usa pozione  3. Fuggi")
    io.write("> ")
    local cmd = io.read()

    if cmd == "1" then
      local danno = giocatore:attacca(nemico)
      print(string.format("Colpisci il %s per %d danni!", nemico.nome, danno))
      if nemico.hp <= 0 then break end

      danno = math.max(1, nemico.attacco - giocatore.difesa + math.random(-2, 2))
      giocatore.hp = giocatore.hp - danno
      print(string.format("Il %s ti colpisce per %d danni!", nemico.nome, danno))

    elseif cmd == "2" then
      -- cerca pozione in inventario
      local trovata = false
      for i, item in ipairs(giocatore.inventario) do
        if item == "pozione" then
          table.remove(giocatore.inventario, i)
          giocatore:cura(30)
          print("Usi una pozione! +30 HP")
          trovata = true
          break
        end
      end
      if not trovata then print("Nessuna pozione nell'inventario!") end

    elseif cmd == "3" then
      if math.random() < 0.5 then
        print("Sei fuggito!")
        return false
      else
        print("Non riesci a fuggire!")
        local danno = math.max(1, nemico.attacco - giocatore.difesa)
        giocatore.hp = giocatore.hp - danno
        print(string.format("Subisci %d danni nel tentativo di fuga!", danno))
      end
    end
  end

  if giocatore.hp <= 0 then
    print("\n💀 Sei stato sconfitto...")
    return nil
  end

  print(string.format("\n🏆 Hai sconfitto il %s!", nemico.nome))
  giocatore:guadagna_exp(nemico.exp)
  giocatore.oro = giocatore.oro + nemico.oro
  print(string.format("+%d EXP  +%d oro", nemico.exp, nemico.oro))
  return true
end

-- ============================================================
-- NEGOZIO
-- ============================================================
local function negozio(giocatore)
  print("\n🏪 NEGOZIO")
  print(string.format("Oro disponibile: %d", giocatore.oro))
  print("1. Pozione (+30 HP)      — 8 oro")
  print("2. Spada migliore (+5 ATK) — 25 oro")
  print("3. Scudo (+3 DEF)        — 20 oro")
  print("0. Esci")
  io.write("> ")
  local cmd = io.read()

  if cmd == "1" and giocatore.oro >= 8 then
    giocatore.oro = giocatore.oro - 8
    table.insert(giocatore.inventario, "pozione")
    print("✅ Acquistata una pozione!")
  elseif cmd == "2" and giocatore.oro >= 25 then
    giocatore.oro = giocatore.oro - 25
    giocatore.attacco = giocatore.attacco + 5
    print("✅ Nuova spada equipaggiata! +5 ATK")
  elseif cmd == "3" and giocatore.oro >= 20 then
    giocatore.oro = giocatore.oro - 20
    giocatore.difesa = giocatore.difesa + 3
    print("✅ Nuovo scudo equipaggiato! +3 DEF")
  elseif cmd ~= "0" then
    print("❌ Oro insufficiente o scelta non valida.")
  end
end

-- ============================================================
-- GIOCO PRINCIPALE
-- ============================================================
print("╔══════════════════════╗")
print("║   ⚔️   LUA  RPG   ⚔️   ║")
print("╚══════════════════════╝\n")

io.write("Nome del personaggio: ")
local nome = io.read()
if nome == "" then nome = "Eroe" end

print("\nScegli la tua classe:")
print("  1. Guerriero (HP alto, attacco fisico)")
print("  2. Mago      (HP basso, magia potente)")
print("  3. Ladro     (bilanciato, veloce)")
io.write("Scelta: ")
local classi = {"guerriero", "mago", "ladro"}
local classe = classi[tonumber(io.read())] or "guerriero"

local eroe = Personaggio.nuovo(nome, classe)
print(string.format("\nBenvenuto, %s il %s! La tua avventura inizia...", eroe.nome, eroe.classe))

local piano = 1
while eroe.hp > 0 do
  print(string.format("\n══════ Piano %d ══════", piano))
  print("1. Esplora il dungeon")
  print("2. Visita il negozio")
  print("3. Riposa (costa 5 oro, ripristina HP)")
  print("4. Esci")
  io.write("> ")
  local cmd = io.read()

  if cmd == "1" then
    local nemico = spawn_nemico(piano)
    local esito = combatti(eroe, nemico)
    if esito == nil then break end  -- sconfitto
    if esito then piano = piano + 1 end

  elseif cmd == "2" then
    negozio(eroe)

  elseif cmd == "3" then
    if eroe.oro >= 5 then
      eroe.oro = eroe.oro - 5
      eroe:cura(eroe.hp_max)
      print(string.format("💤 Hai riposato. HP ripristinati a %d!", eroe.hp_max))
    else
      print("❌ Oro insufficiente per riposare (serve 5 oro).")
    end

  elseif cmd == "4" then
    break
  end
end

print(string.format("\n═══════════════════════════"))
print(string.format("FINE PARTITA"))
print(string.format("%s ha raggiunto il piano %d!", eroe.nome, piano))
print(string.format("Livello finale: %d | Oro: %d", eroe.livello, eroe.oro))
