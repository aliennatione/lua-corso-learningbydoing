-- Progetto 1: Calcolatrice interattiva
-- Concetti: variabili, operatori, io, conversione tipi, funzioni, return multipli

local function leggi_numero(messaggio)
  io.write(messaggio)
  local input = io.read()
  local n = tonumber(input)
  if n == nil then
    print("Errore: inserisci un numero valido!")
    return leggi_numero(messaggio)  -- riprova (ricorsione)
  end
  return n
end

local function mostra_menu()
  print("\n=== CALCOLATRICE LUA ===")
  print("1. Addizione")
  print("2. Sottrazione")
  print("3. Moltiplicazione")
  print("4. Divisione")
  print("5. Potenza")
  print("0. Esci")
  io.write("Scelta: ")
end

local function calcola(a, b, op)
  if op == "1" then return a + b, "+"
  elseif op == "2" then return a - b, "-"
  elseif op == "3" then return a * b, "*"
  elseif op == "4" then
    if b == 0 then return nil, "/" end
    return a / b, "/"
  elseif op == "5" then return a ^ b, "^"
  end
end

-- Loop principale
while true do
  mostra_menu()
  local scelta = io.read()

  if scelta == "0" then
    print("Arrivederci!")
    break
  end

  local a = leggi_numero("Primo numero: ")
  local b = leggi_numero("Secondo numero: ")
  local risultato, simbolo = calcola(a, b, scelta)

  if risultato == nil then
    print("Errore: divisione per zero!")
  else
    print(string.format("%g %s %g = %g", a, simbolo, b, risultato))
  end
end
