-- Progetto 0: Hello, World!
-- Concetti: print, io.write, io.read, concatenazione

-- Questo è un commento
--[[
  Questo è un commento
  su più righe
]]

print("Hello, World!")
print("Benvenuto in Lua!")

-- Lua stampa anche con io.write (senza newline automatico)
io.write("Inserisci il tuo nome: ")
local nome = io.read()
print("Ciao, " .. nome .. "!")
