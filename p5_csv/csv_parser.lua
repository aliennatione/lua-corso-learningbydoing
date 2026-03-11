-- Progetto 5: Mini parser CSV
-- Concetti: pattern matching avanzato, file I/O, elaborazione dati, tabelle

local csv = {}

-- Analizza una riga CSV (gestisce i campi tra virgolette)
function csv.parse_line(line, sep)
  sep = sep or ","
  local fields = {}
  local i = 1

  while i <= #line do
    if line:sub(i, i) == '"' then
      -- campo tra virgolette
      local j = i + 1
      local campo = ""
      while j <= #line do
        if line:sub(j, j) == '"' then
          if line:sub(j+1, j+1) == '"' then
            campo = campo .. '"'
            j = j + 2
          else
            j = j + 1
            break
          end
        else
          campo = campo .. line:sub(j, j)
          j = j + 1
        end
      end
      fields[#fields+1] = campo
      i = j + 1
    else
      local j = line:find(sep, i, true) or (#line + 1)
      fields[#fields+1] = line:sub(i, j-1)
      i = j + 1
    end
  end
  return fields
end

-- Legge un file CSV completo, restituisce lista di record (tabelle)
function csv.leggi(filename, sep)
  local f = assert(io.open(filename, "r"), "File non trovato: " .. filename)
  local righe = {}
  local intestazione = nil

  for line in f:lines() do
    if line ~= "" then
      local campi = csv.parse_line(line, sep)
      if not intestazione then
        intestazione = campi
      else
        local riga = {}
        for i, nome in ipairs(intestazione) do
          riga[nome] = campi[i]
        end
        righe[#righe+1] = riga
      end
    end
  end
  f:close()
  return righe, intestazione
end

-- Filtra righe con una funzione predicato
function csv.filtra(dati, fn)
  local risultato = {}
  for _, riga in ipairs(dati) do
    if fn(riga) then risultato[#risultato+1] = riga end
  end
  return risultato
end

-- Stampa tabella formattata con bordi ASCII
function csv.stampa(dati, colonne)
  if #dati == 0 then print("(nessun dato)"); return end
  colonne = colonne or (function()
    local k = {}
    for col in pairs(dati[1]) do k[#k+1] = col end
    table.sort(k)
    return k
  end)()

  -- Calcola larghezze colonne
  local larghezze = {}
  for _, col in ipairs(colonne) do
    larghezze[col] = #col
    for _, riga in ipairs(dati) do
      local v = tostring(riga[col] or "")
      if #v > larghezze[col] then larghezze[col] = #v end
    end
  end

  -- Linea separatore
  local sep_line = "+"
  for _, col in ipairs(colonne) do
    sep_line = sep_line .. string.rep("-", larghezze[col]+2) .. "+"
  end

  -- Intestazione
  print(sep_line)
  io.write("|")
  for _, col in ipairs(colonne) do
    io.write(string.format(" %-"..larghezze[col].."s |", col))
  end
  print()
  print(sep_line)

  -- Dati
  for _, riga in ipairs(dati) do
    io.write("|")
    for _, col in ipairs(colonne) do
      io.write(string.format(" %-"..larghezze[col].."s |", riga[col] or ""))
    end
    print()
  end
  print(sep_line)
  print(string.format("(%d righe)", #dati))
end

-- ---- DEMO ----

-- Crea un file CSV di esempio
local f = io.open("studenti.csv", "w")
f:write('Nome,Voto,Città\n')
f:write('Alice,92,Milano\n')
f:write('Bob,78,Roma\n')
f:write('"Carlo, jr",85,Napoli\n')
f:write('Diana,96,Milano\n')
f:write('Enrico,61,Roma\n')
f:close()

local dati, colonne = csv.leggi("studenti.csv")

print("=== TUTTI GLI STUDENTI ===")
csv.stampa(dati, colonne)

print("\n=== VOTO >= 80 ===")
local promossi = csv.filtra(dati, function(r)
  return tonumber(r.Voto) >= 80
end)
csv.stampa(promossi, colonne)

print("\n=== DA MILANO ===")
local milanesi = csv.filtra(dati, function(r)
  return r.Città == "Milano"
end)
csv.stampa(milanesi, colonne)

-- Calcola media voti
local somma = 0
for _, r in ipairs(dati) do somma = somma + tonumber(r.Voto) end
print(string.format("\nMedia voti: %.1f", somma / #dati))
