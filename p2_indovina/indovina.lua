-- Progetto 2: Indovina il numero
-- Concetti: math.random, loop, condizioni, statistiche di partita

math.randomseed(os.time())  -- inizializza il generatore

local function gioca()
  local min, max = 1, 100
  local segreto = math.random(min, max)
  local tentativi = 0
  local massimo_tentativi = 7

  print(string.format("\nHo scelto un numero tra %d e %d.", min, max))
  print(string.format("Hai %d tentativi. Buona fortuna!\n", massimo_tentativi))

  while tentativi < massimo_tentativi do
    io.write(string.format("Tentativo %d/%d: ", tentativi + 1, massimo_tentativi))
    local input = tonumber(io.read())

    if input == nil then
      print("Inserisci un numero!")
    else
      tentativi = tentativi + 1
      if input == segreto then
        print(string.format("🎉 Bravo! Hai indovinato in %d tentativi!", tentativi))
        return tentativi
      elseif input < segreto then
        print("⬆️  Troppo basso!")
      else
        print("⬇️  Troppo alto!")
      end

      -- Suggerimento avanzato: distanza
      local distanza = math.abs(input - segreto)
      if distanza <= 5 then
        print("   (Sei molto vicino! 🔥)")
      elseif distanza <= 20 then
        print("   (Non troppo lontano... 🌡️)")
      end
    end
  end

  print(string.format("😞 Hai esaurito i tentativi. Era %d.", segreto))
  return nil
end

-- Statistiche partita
local partite, vittorie, totale_tentativi = 0, 0, 0

repeat
  partite = partite + 1
  local t = gioca()
  if t then
    vittorie = vittorie + 1
    totale_tentativi = totale_tentativi + t
  end

  io.write("\nVuoi giocare ancora? (s/n): ")
until io.read():lower() ~= "s"

-- Riepilogo
print("\n=== STATISTICHE ===")
print(string.format("Partite: %d | Vittorie: %d (%.0f%%)",
  partite, vittorie, vittorie / partite * 100))
if vittorie > 0 then
  print(string.format("Media tentativi: %.1f", totale_tentativi / vittorie))
end
