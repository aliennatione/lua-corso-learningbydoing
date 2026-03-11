-- Progetto 4: Rubrica telefonica con persistenza su file
-- Concetti: tabelle, file I/O, serializzazione, ricerca, pattern matching

-- Carica da file
local function carica(filename)
  local f = io.open(filename, "r")
  if not f then return {} end
  local dati = {}
  for line in f:lines() do
    local nome, tel, email = line:match("^(.+)|(.+)|(.*)$")
    if nome then
      dati[nome] = {telefono = tel, email = email ~= "" and email or nil}
    end
  end
  f:close()
  return dati
end

-- Salva su file
local function salva(dati, filename)
  local f = assert(io.open(filename, "w"))
  for nome, info in pairs(dati) do
    f:write(string.format("%s|%s|%s\n",
      nome, info.telefono, info.email or ""))
  end
  f:close()
  print("✅ Rubrica salvata.")
end

-- Aggiungi contatto
local function aggiungi(dati)
  io.write("Nome: ")
  local nome = io.read()
  if nome == "" then print("Nome obbligatorio!"); return end
  io.write("Telefono: ")
  local tel = io.read()
  io.write("Email (opzionale): ")
  local email = io.read()
  dati[nome] = {
    telefono = tel,
    email    = email ~= "" and email or nil
  }
  print("✅ Contatto aggiunto: " .. nome)
end

-- Cerca contatto
local function cerca(dati)
  io.write("Cerca (nome parziale): ")
  local query = io.read():lower()
  local trovati = 0
  for nome, info in pairs(dati) do
    if nome:lower():find(query, 1, true) then
      print(string.format("  📞 %s — Tel: %s%s",
        nome, info.telefono,
        info.email and ("  Email: " .. info.email) or ""))
      trovati = trovati + 1
    end
  end
  if trovati == 0 then print("Nessun contatto trovato.") end
end

-- Lista ordinata
local function lista(dati)
  local nomi = {}
  for nome in pairs(dati) do nomi[#nomi+1] = nome end
  table.sort(nomi)
  print(string.format("\n📋 Rubrica (%d contatti):", #nomi))
  print(string.rep("-", 40))
  for _, nome in ipairs(nomi) do
    local info = dati[nome]
    print(string.format("  %-20s %s", nome, info.telefono))
  end
end

-- Elimina contatto
local function elimina(dati)
  io.write("Nome da eliminare: ")
  local nome = io.read()
  if dati[nome] then
    dati[nome] = nil
    print("✅ Contatto eliminato.")
  else
    print("❌ Contatto non trovato.")
  end
end

-- Main
local FILENAME = "rubrica.dat"
local dati = carica(FILENAME)
print("📱 Rubrica Lua" .. (next(dati) and " — " .. #(function()
  local t={} for k in pairs(dati) do t[#t+1]=k end return t
end)() .. " contatti" or " — vuota"))

while true do
  print("\n[A]ggiungi [C]erca [L]ista [E]limina [S]alva [U]sci")
  io.write("> ")
  local cmd = io.read():lower()

  if     cmd == "a" then aggiungi(dati)
  elseif cmd == "c" then cerca(dati)
  elseif cmd == "l" then lista(dati)
  elseif cmd == "e" then elimina(dati)
  elseif cmd == "s" then salva(dati, FILENAME)
  elseif cmd == "u" then
    salva(dati, FILENAME)
    break
  end
end
