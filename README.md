# 🌙 Lua — Learning by Doing
### Minicorso pratico dal primo script al progetto completo

---

> **Come usare questo manuale**
> Ogni capitolo introduce concetti nuovi attraverso **mini-progetti funzionanti**.
> Scrivi il codice a mano, non copiarlo — impari di più sbagliando che leggendo.
> Per principianti assoluti e programmatori che vengono da altri linguaggi.

---

## Codice sorgente del minicorso

Tutti i progetti sono pronti per essere eseguiti con:
```bash
lua nome_file.lua
```

### Struttura

| Cartella | File | Concetti |
|---|---|---|
| `p0_hello/` | `hello.lua` | print, io.read, concatenazione |
| `p1_calcolatrice/` | `calcolatrice.lua` | funzioni, return multipli, loop |
| `p2_indovina/` | `indovina.lua` | math.random, statistiche, repeat..until |
| `p3_mathlib/` | `mathlib.lua` | moduli, memoization, algoritmi |
| `p4_rubrica/` | `rubrica.lua` | tabelle, file I/O, pattern matching |
| `p5_csv/` | `csv_parser.lua` | pattern avanzati, elaborazione dati |
| `p6_rpg/` | `rpg.lua` | OOP con metatavole, setmetatable |
| `p7_entities/` | `entities.lua` | ECS, sistemi, query |
| `p_finale/` | `taskrunner.lua` | tutto insieme, pcall, dipendenze |

### Prerequisiti

- Lua 5.4 (`lua -v` per verificare)
- Nessuna dipendenza esterna

### Ordine consigliato

Segui l'ordine numerico dei capitoli nel manuale `lua-learningbydoing.md`.
Ogni progetto introduce 2-3 concetti nuovi costruendo su quelli precedenti.

---

## Indice

1. [Perché Lua?](#1-perché-lua)
2. [Setup — Metti in moto il motore](#2-setup)
3. [Progetto 0 — Hello, World!](#3-progetto-0--hello-world)
4. [Variabili e Tipi](#4-variabili-e-tipi)
5. [Progetto 1 — Calcolatrice interattiva](#5-progetto-1--calcolatrice-interattiva)
6. [Controllo del flusso](#6-controllo-del-flusso)
7. [Progetto 2 — Indovina il numero](#7-progetto-2--indovina-il-numero)
8. [Funzioni](#8-funzioni)
9. [Progetto 3 — Libreria matematica personale](#9-progetto-3--libreria-matematica-personale)
10. [Tabelle — Il cuore di Lua](#10-tabelle--il-cuore-di-lua)
11. [Progetto 4 — Rubrica telefonica](#11-progetto-4--rubrica-telefonica)
12. [Stringhe e pattern matching](#12-stringhe-e-pattern-matching)
13. [Progetto 5 — Mini parser CSV](#13-progetto-5--mini-parser-csv)
14. [Moduli e file multipli](#14-moduli-e-file-multipli)
15. [Progetto 6 — RPG da riga di comando](#15-progetto-6--rpg-da-riga-di-comando)
16. [Metatavole e OOP](#16-metatavole-e-oop)
17. [Progetto 7 — Sistema di entità con classi](#17-progetto-7--sistema-di-entità-con-classi)
18. [Coroutine — Concorrenza cooperativa](#18-coroutine)
19. [Progetto Finale — Task runner](#19-progetto-finale--task-runner)
20. [Cheat Sheet](#20-cheat-sheet)

---

## 1. Perché Lua?

Lua è un linguaggio **piccolo, veloce e portatile**. Nasce in Brasile nel 1993 e oggi gira ovunque:

- 🎮 **Videogiochi** — Roblox, World of Warcraft, Angry Birds
- 🌐 **Web server** — Nginx con OpenResty
- 🔌 **Embedded** — router, firmware, dispositivi IoT
- 🛠️ **Scripting** — Neovim, Redis, Adobe Lightroom

**Per chi viene da altri linguaggi:**

| Concetto | Python | JavaScript | Lua |
|---|---|---|---|
| Indici array | 0 | 0 | **1** |
| Null | `None` | `null` | `nil` |
| Array + oggetti | list / dict | Array / Object | **table** (tutto) |
| Commento | `#` | `//` | `--` |
| Booleani falsi | `False`, `None`, `0` | `false`, `null`, `0` | **solo** `false` e `nil` |
| Concatenazione | `+` | `+` | `..` |

> ⚠️ **Trappola comune:** In Lua `0` è **truthy**. Solo `false` e `nil` sono falsi!

---

## 2. Setup

### Installazione

**Linux/macOS:**
```bash
# Ubuntu/Debian
sudo apt install lua5.4

# macOS
brew install lua

# Verifica
lua -v  # Lua 5.4.x
```

**Windows:**
Scarica l'installer da [luabinaries.sourceforge.net](http://luabinaries.sourceforge.net) oppure usa [WinGet](https://winget.run/):
```powershell
winget install DEVCOM.Lua
```

### Editor consigliato

**VS Code** con l'estensione `sumneko.lua` — offre autocompletamento, linting e debug integrati.

### Eseguire uno script

```bash
lua nome_file.lua
```

Per la **REPL interattiva** (ottima per sperimentare):
```bash
lua
> print("ciao")
ciao
> ^D  -- per uscire
```

---

## 3. Progetto 0 — Hello, World!

Crea un file `hello.lua`:

```lua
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
```

Esegui con:
```bash
lua hello.lua
```

**Cosa noti?**
- `print()` aggiunge automaticamente `\n`
- `io.write()` non aggiunge newline
- `..` concatena le stringhe
- `local` dichiara una variabile locale (usalo **sempre**)

---

## 4. Variabili e Tipi

Lua ha **8 tipi di dato**. Impariamoli uno per uno.

```lua
-- nil: assenza di valore
local niente = nil
print(type(niente))  -- "nil"

-- boolean
local vero = true
local falso = false
print(type(vero))    -- "boolean"

-- number (Lua 5.3+: integer e float distinti)
local intero = 42
local decimale = 3.14
local hex = 0xFF        -- 255
local scientifico = 1e3 -- 1000.0
print(type(intero))     -- "number"
print(math.type(intero))     -- "integer"
print(math.type(decimale))   -- "float"

-- string
local s1 = "doppi apici"
local s2 = 'singoli apici'
local s3 = [[
  stringa
  multiriga
]]
print(type(s1))   -- "string"
print(#s1)        -- lunghezza: 12

-- table (array, dizionario, oggetto — tutto è table)
local t = {1, 2, 3}
print(type(t))    -- "table"

-- function
local f = function() end
print(type(f))    -- "function"

-- userdata e thread (avanzati, vedremo dopo)
```

### Scope delle variabili

```lua
x = 10          -- GLOBALE (evita, inquina l'ambiente)
local y = 20    -- locale al blocco corrente

do
  local z = 30  -- locale solo a questo blocco do...end
  print(z)      -- 30
end

-- print(z)     -- errore: z è nil qui fuori!
print(y)        -- 20
```

> 💡 **Regola d'oro:** usa sempre `local`. Le variabili globali sono lente e pericolose.

### Operatori

```lua
-- Aritmetici
print(10 + 3)   -- 13
print(10 - 3)   -- 7
print(10 * 3)   -- 30
print(10 / 3)   -- 3.3333... (divisione float)
print(10 // 3)  -- 3 (divisione intera)
print(10 % 3)   -- 1 (modulo)
print(2 ^ 10)   -- 1024.0 (potenza, sempre float)

-- Confronto
print(1 == 1)   -- true
print(1 ~= 2)   -- true  (~= è il "diverso da", non !=)
print(1 < 2)    -- true
print(2 >= 2)   -- true

-- Logici
print(true and false)  -- false
print(true or false)   -- true
print(not true)        -- false

-- Trucco: and/or restituiscono valori, non solo boolean
local a = nil
local b = a or "default"   -- b = "default"
local c = true and "sì" or "no"  -- ternario!
print(b, c)  -- default    sì
```

---

## 5. Progetto 1 — Calcolatrice interattiva

Crea `calcolatrice.lua`:

```lua
-- Calcolatrice interattiva
-- Concetti: variabili, operatori, io, conversione tipi

local function leggi_numero(messaggio)
  io.write(messaggio)
  local input = io.read()
  local n = tonumber(input)
  if n == nil then
    print("Errore: inserisci un numero valido!")
    return leggi_numero(messaggio)  -- riprova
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
```

**Cosa hai imparato:**
- Funzioni con return multipli (`risultato, simbolo`)
- `tonumber()` per convertire stringhe
- `string.format()` per output formattato
- Ricorsione per la validazione input

---

## 6. Controllo del flusso

```lua
-- IF / ELSEIF / ELSE
local voto = 75

if voto >= 90 then
  print("Ottimo")
elseif voto >= 70 then
  print("Buono")
elseif voto >= 60 then
  print("Sufficiente")
else
  print("Insufficiente")
end

-- WHILE
local i = 1
while i <= 5 do
  io.write(i .. " ")
  i = i + 1
end
print()  -- newline

-- REPEAT...UNTIL (esegue almeno una volta)
local n
repeat
  io.write("Inserisci un numero positivo: ")
  n = tonumber(io.read())
until n ~= nil and n > 0
print("Hai inserito: " .. n)

-- FOR numerico
for i = 1, 10 do
  io.write(i .. " ")
end
print()

-- FOR con step
for i = 10, 1, -2 do
  io.write(i .. " ")
end
print()  -- 10 8 6 4 2

-- FOR generico (itera tabelle, vedremo dopo)
local frutti = {"mela", "banana", "arancia"}
for indice, valore in ipairs(frutti) do
  print(indice, valore)
end

-- BREAK e GOTO (Lua 5.2+)
for i = 1, 100 do
  if i > 5 then break end
  io.write(i .. " ")
end
print()
```

> **Per chi viene da Python:** Lua non ha `continue`! Usa `goto` o ristruttura il codice.

```lua
-- Simulare continue con goto
for i = 1, 10 do
  if i % 2 == 0 then goto continua end
  print(i)  -- stampa solo dispari
  ::continua::
end
```

---

## 7. Progetto 2 — Indovina il numero

Crea `indovina.lua`:

```lua
-- Gioco: indovina il numero
-- Concetti: random, loop, condizioni, statistiche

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
```

---

## 8. Funzioni

Le funzioni in Lua sono **valori di prima classe**: puoi assegnarle a variabili, passarle come argomenti, restituirle da altre funzioni.

```lua
-- Dichiarazioni equivalenti
local function somma(a, b)
  return a + b
end

local somma2 = function(a, b)
  return a + b
end

-- Argomenti variabili
local function stampa_tutto(...)
  local args = {...}  -- ... diventa una tabella
  for i, v in ipairs(args) do
    print(i, v)
  end
end
stampa_tutto("a", "b", "c", 42)

-- Return multipli
local function divmod(a, b)
  return a // b, a % b
end
local quoziente, resto = divmod(17, 5)
print(quoziente, resto)  -- 3   2

-- Closures (funzioni che "ricordano" il loro ambiente)
local function crea_contatore(inizio)
  local n = inizio or 0
  return function()
    n = n + 1
    return n
  end
end

local conta = crea_contatore(10)
print(conta())  -- 11
print(conta())  -- 12
print(conta())  -- 13

-- Funzioni di ordine superiore
local function mappa(lista, fn)
  local risultato = {}
  for i, v in ipairs(lista) do
    risultato[i] = fn(v)
  end
  return risultato
end

local numeri = {1, 2, 3, 4, 5}
local quadrati = mappa(numeri, function(x) return x * x end)
for _, v in ipairs(quadrati) do io.write(v .. " ") end
print()  -- 1 4 9 16 25
```

### Tail call

Lua ottimizza le **tail call** (chiamate ricorsive in posizione finale) — non causano stack overflow:

```lua
-- Fattoriale con tail call
local function fact(n, acc)
  acc = acc or 1
  if n <= 1 then return acc end
  return fact(n - 1, n * acc)  -- tail call!
end
print(fact(10))  -- 3628800
```

---

## 9. Progetto 3 — Libreria matematica personale

Crea `mathlib.lua`:

```lua
-- Libreria matematica personale
-- Concetti: funzioni, closures, moduli, algoritmi

local M = {}  -- il modulo

-- Fattoriale
function M.fattoriale(n)
  assert(n >= 0 and math.type(n) == "integer", "n deve essere un intero >= 0")
  if n <= 1 then return 1 end
  return n * M.fattoriale(n - 1)
end

-- Fibonacci con memoization
local memo_fib = {[0]=0, [1]=1}
function M.fibonacci(n)
  if memo_fib[n] then return memo_fib[n] end
  memo_fib[n] = M.fibonacci(n-1) + M.fibonacci(n-2)
  return memo_fib[n]
end

-- Numero primo?
function M.is_primo(n)
  if n < 2 then return false end
  if n == 2 then return true end
  if n % 2 == 0 then return false end
  for i = 3, math.floor(math.sqrt(n)), 2 do
    if n % i == 0 then return false end
  end
  return true
end

-- Lista di primi fino a N (Crivello di Eratostene)
function M.crivello(n)
  local criv = {}
  for i = 2, n do criv[i] = true end
  for i = 2, math.floor(math.sqrt(n)) do
    if criv[i] then
      for j = i*i, n, i do criv[j] = false end
    end
  end
  local primi = {}
  for i = 2, n do
    if criv[i] then primi[#primi+1] = i end
  end
  return primi
end

-- MCD e mcm
function M.mcd(a, b)
  while b ~= 0 do a, b = b, a % b end
  return a
end

function M.mcm(a, b)
  return (a * b) // M.mcd(a, b)
end

-- Statistiche su una lista
function M.statistiche(lista)
  assert(#lista > 0, "lista vuota")
  local somma, min, max = 0, lista[1], lista[1]
  for _, v in ipairs(lista) do
    somma = somma + v
    if v < min then min = v end
    if v > max then max = v end
  end
  local media = somma / #lista

  -- Varianza
  local varianza = 0
  for _, v in ipairs(lista) do
    varianza = varianza + (v - media)^2
  end
  varianza = varianza / #lista

  return {
    somma = somma,
    media = media,
    min = min,
    max = max,
    dev_std = math.sqrt(varianza)
  }
end

-- ---- TEST DELLA LIBRERIA ----
print("=== TEST MATHLIB ===\n")

print("Fattoriali:")
for i = 0, 10 do
  io.write(M.fattoriale(i) .. " ")
end
print()

print("\nFibonacci (0-15):")
for i = 0, 15 do
  io.write(M.fibonacci(i) .. " ")
end
print()

print("\nPrimi fino a 50:")
local primi = M.crivello(50)
print(table.concat(primi, ", "))

print("\nStatistiche di {4, 7, 13, 2, 1, 9}:")
local stat = M.statistiche({4, 7, 13, 2, 1, 9})
print(string.format("  Media: %.2f | Min: %d | Max: %d | Dev.std: %.2f",
  stat.media, stat.min, stat.max, stat.dev_std))

return M  -- per uso come modulo
```

---

## 10. Tabelle — Il cuore di Lua

Le tabelle sono l'**unica struttura dati** di Lua. Fanno da array, dizionario, set, oggetto e modulo.

```lua
-- Array (indici da 1)
local arr = {"rosso", "verde", "blu"}
print(arr[1])      -- rosso
print(#arr)        -- 3 (lunghezza)

-- Aggiungere/rimuovere elementi
table.insert(arr, "giallo")       -- in fondo
table.insert(arr, 2, "viola")     -- in posizione 2
table.remove(arr, 1)              -- rimuove posizione 1
print(table.concat(arr, ", "))    -- viola, verde, blu, giallo

-- Dizionario
local persona = {
  nome = "Alice",
  età = 30,
  ["chiave con spazi"] = true
}
print(persona.nome)                  -- Alice
print(persona["età"])               -- 30
persona.email = "alice@example.com" -- nuova chiave

-- Iterare un dizionario (pairs, ordine non garantito)
for chiave, valore in pairs(persona) do
  print(chiave, "=", valore)
end

-- Tabella mista
local mista = {
  "primo",           -- [1]
  "secondo",         -- [2]
  chiave = "valore", -- chiave stringa
  [10] = "dieci"     -- indice non contiguo
}
print(#mista)  -- 2 (conta solo la sequenza contigua da 1!)

-- Tabelle annidate
local matrix = {
  {1, 2, 3},
  {4, 5, 6},
  {7, 8, 9}
}
print(matrix[2][3])  -- 6

-- Tabella come set
local set = {}
local parole = {"lua", "è", "bella", "lua", "è"}
for _, w in ipairs(parole) do
  set[w] = true
end
-- ora set ha solo parole uniche come chiavi
for parola in pairs(set) do
  io.write(parola .. " ")
end
print()

-- Ordinamento
local numeri = {5, 3, 8, 1, 9, 2}
table.sort(numeri)
print(table.concat(numeri, " "))  -- 1 2 3 5 8 9

-- Ordinamento personalizzato
local studenti = {
  {nome="Carlo", voto=85},
  {nome="Alice", voto=92},
  {nome="Bob",   voto=78}
}
table.sort(studenti, function(a, b) return a.voto > b.voto end)
for _, s in ipairs(studenti) do
  print(s.nome, s.voto)
end
```

---

## 11. Progetto 4 — Rubrica telefonica

Crea `rubrica.lua`:

```lua
-- Rubrica telefonica con persistenza su file
-- Concetti: tabelle, file I/O, serializzazione, ricerca

local rubrica = {}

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
    email = email ~= "" and email or nil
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
print("📱 Rubrica Lua — " .. (next(dati) and "" or "vuota") )

while true do
  print("\n[A]ggiungi [C]erca [L]ista [E]limina [S]alva [U]sci")
  io.write("> ")
  local cmd = io.read():lower()

  if cmd == "a" then aggiungi(dati)
  elseif cmd == "c" then cerca(dati)
  elseif cmd == "l" then lista(dati)
  elseif cmd == "e" then elimina(dati)
  elseif cmd == "s" then salva(dati, FILENAME)
  elseif cmd == "u" then
    salva(dati, FILENAME)
    break
  end
end
```

---

## 12. Stringhe e pattern matching

Lua non usa le **regex** classiche ma ha un suo sistema di **pattern** più semplice.

```lua
local s = "Hello, World! 2024"

-- Funzioni base
print(#s)                        -- lunghezza: 18
print(s:upper())                 -- HELLO, WORLD! 2024
print(s:lower())                 -- hello, world! 2024
print(s:len())                   -- 18
print(s:rep(2, " | "))           -- Hello... | Hello...
print(s:reverse())               -- 4202 !dlroW ,olleH
print(s:sub(1, 5))               -- Hello
print(s:sub(-4))                 -- 2024

-- FIND: trova una sottostringa
local inizio, fine = s:find("World")
print(inizio, fine)              -- 8   12

-- MATCH: estrai catture
local anno = s:match("(%d+)$")  -- cattura cifre alla fine
print(anno)                      -- 2024

-- Pattern: caratteri speciali
-- %d  cifra       %D non cifra
-- %a  lettera     %A non lettera
-- %l  minuscola   %u maiuscola
-- %s  spazio      %S non spazio
-- %w  alfanumerico
-- %p  punteggiatura
-- .   qualsiasi carattere
-- *   zero o più
-- +   uno o più
-- ?   zero o uno
-- ^   inizio stringa
-- $   fine stringa

-- Esempi pratici
local data = "2024-03-15"
local y, m, d = data:match("(%d+)-(%d+)-(%d+)")
print(y, m, d)                   -- 2024   03   15

local email = "user@example.com"
local user, domain = email:match("([^@]+)@(.+)")
print(user, domain)              -- user   example.com

-- GMATCH: iteratore su tutte le corrispondenze
local testo = "Lua è piccolo, veloce e potente"
for parola in testo:gmatch("%a+") do
  io.write("[" .. parola .. "]")
end
print()

-- GSUB: sostituisci
local risultato = ("hello world"):gsub("%a+", function(w)
  return w:sub(1,1):upper() .. w:sub(2)
end)
print(risultato)                 -- Hello World

-- Contare occorrenze
local _, count = ("banana"):gsub("a", "a")
print(count)                     -- 3
```

---

## 13. Progetto 5 — Mini parser CSV

Crea `csv_parser.lua`:

```lua
-- Mini parser CSV
-- Concetti: pattern matching, file I/O, elaborazione dati

local csv = {}

-- Analizza una riga CSV (gestisce le virgolette)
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

-- Legge un file CSV completo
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

-- Filtra righe
function csv.filtra(dati, fn)
  local risultato = {}
  for _, riga in ipairs(dati) do
    if fn(riga) then risultato[#risultato+1] = riga end
  end
  return risultato
end

-- Stampa tabella formattata
function csv.stampa(dati, colonne)
  if #dati == 0 then print("(nessun dato)"); return end
  colonne = colonne or (function()
    local k = {}
    for col in pairs(dati[1]) do k[#k+1] = col end
    table.sort(k)
    return k
  end)()

  -- Calcola larghezze
  local larghezze = {}
  for _, col in ipairs(colonne) do
    larghezze[col] = #col
    for _, riga in ipairs(dati) do
      local v = tostring(riga[col] or "")
      if #v > larghezze[col] then larghezze[col] = #v end
    end
  end

  -- Intestazione
  local sep_line = "+"
  for _, col in ipairs(colonne) do
    sep_line = sep_line .. string.rep("-", larghezze[col]+2) .. "+"
  end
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
-- Crea un CSV di esempio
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
```

---

## 14. Moduli e file multipli

Lua usa i **moduli** per organizzare il codice in file separati.

```lua
-- utils.lua
local M = {}

M.VERSIONE = "1.0"

function M.trim(s)
  return s:match("^%s*(.-)%s*$")
end

function M.split(s, sep)
  sep = sep or "%s"
  local t = {}
  for parte in s:gmatch("[^"..sep.."]+") do
    t[#t+1] = parte
  end
  return t
end

function M.keys(t)
  local k = {}
  for key in pairs(t) do k[#k+1] = key end
  return k
end

function M.values(t)
  local v = {}
  for _, val in pairs(t) do v[#v+1] = val end
  return v
end

-- Funzione privata (non esportata)
local function helper_interno()
  return "questo non è accessibile dall'esterno"
end

return M
```

```lua
-- main.lua
local utils = require("utils")  -- carica utils.lua

print(utils.VERSIONE)           -- 1.0
print(utils.trim("  ciao  "))   -- ciao

local parti = utils.split("a,b,c,d", ",")
for i, v in ipairs(parti) do print(i, v) end
```

### package.path

```lua
-- Lua cerca i moduli in base a package.path
print(package.path)
-- ./?.lua;/usr/share/lua/5.4/?.lua;...

-- Aggiungere directory di ricerca
package.path = package.path .. ";./libs/?.lua"
local mio_modulo = require("libs.nome_modulo")
```

---

## 15. Progetto 6 — RPG da riga di comando

Crea `rpg.lua`:

```lua
-- Mini RPG testuale
-- Concetti: tabelle come oggetti, moduli, stato di gioco

-- === PERSONAGGIO ===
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
    nome = nome,
    classe = classe,
    hp = base.hp,
    hp_max = base.hp,
    attacco = base.attacco,
    difesa = base.difesa,
    magia = base.magia,
    livello = 1,
    esperienza = 0,
    inventario = {},
    oro = 10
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
    self.livello = self.livello + 1
    self.hp_max = self.hp_max + 10
    self.hp = self.hp_max
    self.attacco = self.attacco + 2
    print(string.format("⭐ LEVEL UP! %s è ora livello %d!", self.nome, self.livello))
  end
end

-- === NEMICI ===
local nemici_template = {
  {nome="Goblin",    hp=30, attacco=8,  difesa=2, exp=25, oro=5},
  {nome="Scheletro", hp=45, attacco=10, difesa=5, exp=40, oro=8},
  {nome="Orco",      hp=70, attacco=15, difesa=8, exp=70, oro=15},
  {nome="Drago",     hp=150,attacco=25, difesa=12,exp=200,oro=50}
}

local function spawn_nemico(livello)
  local idx = math.min(math.random(1, livello+1), #nemici_template)
  local t = nemici_template[idx]
  return {
    nome = t.nome,
    hp = t.hp + (livello-1)*10,
    hp_max = t.hp + (livello-1)*10,
    attacco = t.attacco + (livello-1)*2,
    difesa = t.difesa,
    exp = t.exp,
    oro = t.oro + math.random(0, livello*3)
  }
end

-- === COMBATTIMENTO ===
local function combatti(giocatore, nemico)
  print(string.format("\n⚔️  Appare un %s! (HP: %d)", nemico.nome, nemico.hp))

  while giocatore.hp > 0 and nemico.hp > 0 do
    print("\n" .. giocatore:stato())
    print(string.format("Nemico: %s HP: %d/%d", nemico.nome, nemico.hp, nemico.hp_max))
    print("1. Attacca  2. Cura (se hai pozioni)  3. Fuggi")
    io.write("> ")
    local cmd = io.read()

    if cmd == "1" then
      local danno = giocatore:attacca(nemico)
      print(string.format("Colpisci il %s per %d danni!", nemico.nome, danno))
      if nemico.hp <= 0 then break end

      danno = math.max(1, nemico.attacco - giocatore.difesa + math.random(-2,2))
      giocatore.hp = giocatore.hp - danno
      print(string.format("Il %s ti colpisce per %d danni!", nemico.nome, danno))

    elseif cmd == "2" then
      local pozioni = 0
      for _, item in ipairs(giocatore.inventario) do
        if item == "pozione" then pozioni = pozioni + 1 end
      end
      if pozioni > 0 then
        for i, item in ipairs(giocatore.inventario) do
          if item == "pozione" then
            table.remove(giocatore.inventario, i)
            break
          end
        end
        giocatore:cura(30)
        print("Usi una pozione! +30 HP")
      else
        print("Nessuna pozione!")
      end

    elseif cmd == "3" then
      if math.random() < 0.5 then
        print("Sei fuggito!")
        return false
      else
        print("Non riesci a fuggire!")
        local danno = math.max(1, nemico.attacco - giocatore.difesa)
        giocatore.hp = giocatore.hp - danno
      end
    end
  end

  if giocatore.hp <= 0 then
    print("💀 Sei stato sconfitto...")
    return nil
  end

  print(string.format("🏆 Hai sconfitto il %s!", nemico.nome))
  giocatore:guadagna_exp(nemico.exp)
  giocatore.oro = giocatore.oro + nemico.oro
  print(string.format("+%d EXP  +%d oro", nemico.exp, nemico.oro))
  return true
end

-- === NEGOZIO ===
local function negozio(giocatore)
  print("\n🏪 NEGOZIO")
  print(string.format("Oro: %d", giocatore.oro))
  print("1. Pozione (+30 HP) — 8 oro")
  print("2. Spada migliore (+5 ATK) — 25 oro")
  print("0. Esci")
  io.write("> ")
  local cmd = io.read()
  if cmd == "1" and giocatore.oro >= 8 then
    giocatore.oro = giocatore.oro - 8
    table.insert(giocatore.inventario, "pozione")
    print("Acquistata una pozione!")
  elseif cmd == "2" and giocatore.oro >= 25 then
    giocatore.oro = giocatore.oro - 25
    giocatore.attacco = giocatore.attacco + 5
    print("Nuova spada! +5 ATK")
  elseif cmd ~= "0" then
    print("Oro insufficiente o scelta non valida.")
  end
end

-- === GIOCO PRINCIPALE ===
math.randomseed(os.time())
print("=== ⚔️  LUA RPG ===")
io.write("Nome del personaggio: ")
local nome = io.read()
print("Scegli classe: 1.Guerriero  2.Mago  3.Ladro")
local classi = {"guerriero", "mago", "ladro"}
local classe = classi[tonumber(io.read())] or "guerriero"

local eroe = Personaggio.nuovo(nome, classe)
print(string.format("\nBenvenuto, %s il %s!", eroe.nome, eroe.classe))

local piano = 1
while eroe.hp > 0 do
  print(string.format("\n=== Piano %d ===", piano))
  print("1. Esplora  2. Negozio  3. Riposa (5 oro)  4. Fine")
  io.write("> ")
  local cmd = io.read()

  if cmd == "1" then
    local nemico = spawn_nemico(piano)
    local esito = combatti(eroe, nemico)
    if esito == nil then break end
    if esito then piano = piano + 1 end

  elseif cmd == "2" then
    negozio(eroe)

  elseif cmd == "3" then
    if eroe.oro >= 5 then
      eroe.oro = eroe.oro - 5
      eroe:cura(eroe.hp_max)
      print("Hai riposato. HP al massimo!")
    else
      print("Oro insufficiente.")
    end

  elseif cmd == "4" then break
  end
end

print(string.format("\n=== FINE PARTITA ===\n%s ha raggiunto il piano %d!", eroe.nome, piano))
```

---

## 16. Metatavole e OOP

Le **metatavole** sono il meccanismo con cui Lua implementa l'OOP e l'overloading degli operatori.

```lua
-- Metamethods principali:
-- __index     accesso a chiave mancante
-- __newindex  assegnazione a chiave mancante
-- __add       operatore +
-- __sub       operatore -
-- __mul       operatore *
-- __div       operatore /
-- __mod       operatore %
-- __pow       operatore ^
-- __unm       operatore unario -
-- __concat    operatore ..
-- __len       operatore #
-- __eq        operatore ==
-- __lt        operatore <
-- __le        operatore <=
-- __tostring  tostring()
-- __call      chiama la tabella come funzione

-- Esempio: Vettore 2D
local Vettore = {}
Vettore.__index = Vettore

function Vettore.nuovo(x, y)
  return setmetatable({x = x or 0, y = y or 0}, Vettore)
end

function Vettore:__tostring()
  return string.format("(%g, %g)", self.x, self.y)
end

function Vettore:__add(altro)
  return Vettore.nuovo(self.x + altro.x, self.y + altro.y)
end

function Vettore:__sub(altro)
  return Vettore.nuovo(self.x - altro.x, self.y - altro.y)
end

function Vettore:__mul(scalare)
  if type(scalare) == "number" then
    return Vettore.nuovo(self.x * scalare, self.y * scalare)
  end
  -- prodotto scalare
  return self.x * scalare.x + self.y * scalare.y
end

function Vettore:__len()
  return math.sqrt(self.x^2 + self.y^2)
end

function Vettore:__eq(altro)
  return self.x == altro.x and self.y == altro.y
end

function Vettore:normalizza()
  local len = #self
  return Vettore.nuovo(self.x / len, self.y / len)
end

-- Test
local v1 = Vettore.nuovo(3, 4)
local v2 = Vettore.nuovo(1, 2)
print(tostring(v1))        -- (3, 4)
print(tostring(v1 + v2))   -- (4, 6)
print(tostring(v1 - v2))   -- (2, 2)
print(tostring(v1 * 2))    -- (6, 8)
print(#v1)                  -- 5.0
print(v1 * v2)             -- 11 (prodotto scalare)
print(tostring(v1:normalizza()))  -- (0.6, 0.8)
```

### Ereditarietà

```lua
-- Classe base
local Animale = {}
Animale.__index = Animale

function Animale.nuovo(nome, suono)
  return setmetatable({nome=nome, suono=suono, hp=100}, Animale)
end

function Animale:parla()
  print(self.nome .. " dice: " .. self.suono)
end

function Animale:__tostring()
  return string.format("Animale(%s)", self.nome)
end

-- Classe derivata
local Cane = setmetatable({}, {__index = Animale})
Cane.__index = Cane

function Cane.nuovo(nome)
  local self = Animale.nuovo(nome, "Bau!")
  return setmetatable(self, Cane)
end

function Cane:porta_bastone()
  print(self.nome .. " corre a prendere il bastone! 🎾")
end

-- Override
function Cane:parla()
  Animale.parla(self)  -- chiama il metodo del genitore
  print("(agita la coda)")
end

local rex = Cane.nuovo("Rex")
rex:parla()
rex:porta_bastone()
print(rex.hp)  -- ereditato: 100
```

---

## 17. Progetto 7 — Sistema di entità con classi

Crea `entities.lua`:

```lua
-- Sistema ECS semplificato (Entity-Component-System)
-- Concetti: OOP avanzata, metatavole, pattern architetturali

-- Classe base Entity
local Entity = {}
Entity.__index = Entity
local next_id = 1

function Entity.nuovo(tipo)
  local self = setmetatable({
    id = next_id,
    tipo = tipo,
    componenti = {},
    attivo = true
  }, Entity)
  next_id = next_id + 1
  return self
end

function Entity:aggiungi(nome_comp, dati)
  self.componenti[nome_comp] = dati
  return self  -- chaining
end

function Entity:get(nome_comp)
  return self.componenti[nome_comp]
end

function Entity:ha(nome_comp)
  return self.componenti[nome_comp] ~= nil
end

function Entity:__tostring()
  local comps = {}
  for k in pairs(self.componenti) do comps[#comps+1] = k end
  return string.format("Entity#%d(%s)[%s]",
    self.id, self.tipo, table.concat(comps, ","))
end

-- World: gestisce tutte le entità
local World = {}
World.__index = World

function World.nuovo()
  return setmetatable({entità = {}, sistemi = {}}, World)
end

function World:spawn(tipo)
  local e = Entity.nuovo(tipo)
  self.entità[e.id] = e
  return e
end

function World:distruggi(id)
  self.entità[id] = nil
end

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

-- ---- DEMO: piccola simulazione ----
local world = World.nuovo()

-- Crea entità
world:spawn("giocatore")
  :aggiungi("posizione", {x=0, y=0})
  :aggiungi("velocita",  {vx=1, vy=0})
  :aggiungi("salute",    {hp=100, max=100})
  :aggiungi("nome",      {valore="Eroe"})

world:spawn("nemico")
  :aggiungi("posizione", {x=10, y=5})
  :aggiungi("velocita",  {vx=-1, vy=0})
  :aggiungi("salute",    {hp=50, max=50})
  :aggiungi("nome",      {valore="Goblin"})

world:spawn("tesoro")
  :aggiungi("posizione", {x=5, y=5})
  :aggiungi("raccoglibile", {tipo="oro", valore=100})

-- Sistema movimento
world:aggiungi_sistema("movimento", function(w, dt)
  for _, e in ipairs(w:query("posizione", "velocita")) do
    local pos = e:get("posizione")
    local vel = e:get("velocita")
    pos.x = pos.x + vel.vx * dt
    pos.y = pos.y + vel.vy * dt
  end
end)

-- Sistema collisione semplice
world:aggiungi_sistema("collisione", function(w, dt)
  local mobili = w:query("posizione", "salute")
  for i = 1, #mobili do
    for j = i+1, #mobili do
      local a, b = mobili[i], mobili[j]
      local pa, pb = a:get("posizione"), b:get("posizione")
      local dist = math.sqrt((pa.x-pb.x)^2 + (pa.y-pb.y)^2)
      if dist < 1.5 then
        -- collisione: si fanno del danno
        local sa = a:get("salute")
        local sb = b:get("salute")
        sa.hp = sa.hp - 5
        sb.hp = sb.hp - 5
        local na = a:get("nome") and a:get("nome").valore or "?"
        local nb = b:get("nome") and b:get("nome").valore or "?"
        print(string.format("💥 Collisione: %s vs %s (dist=%.2f)", na, nb, dist))
      end
    end
  end
end)

-- Simulazione
print("=== SIMULAZIONE ECS ===\n")
print("Entità create:")
for _, e in pairs(world.entità) do print(" ", tostring(e)) end

print("\nSimulazione 5 step:")
for step = 1, 5 do
  world:aggiorna(1.0)
  print(string.format("\nStep %d:", step))
  for _, e in ipairs(world:query("posizione", "nome")) do
    local pos = e:get("posizione")
    local hp = e:get("salute")
    print(string.format("  %s: pos=(%.1f,%.1f) HP=%d",
      e:get("nome").valore, pos.x, pos.y,
      hp and hp.hp or 0))
  end
end
```

---

## 18. Coroutine

Le coroutine sono funzioni che possono essere **sospese e riprese**. Permettono la concorrenza cooperativa.

```lua
-- Coroutine base
local co = coroutine.create(function(a, b)
  print("coroutine start:", a, b)
  local c = coroutine.yield(a + b)   -- sospende, restituisce a+b
  print("coroutine resumed:", c)
  return "fine"
end)

print(coroutine.status(co))           -- suspended
local ok, val = coroutine.resume(co, 10, 20)
print(ok, val)                         -- true   30
print(coroutine.status(co))           -- suspended
ok, val = coroutine.resume(co, "ciao")
print(ok, val)                         -- true   fine
print(coroutine.status(co))           -- dead

-- Generatore infinito
local function counter(from, step)
  return coroutine.wrap(function()
    local n = from
    while true do
      coroutine.yield(n)
      n = n + step
    end
  end)
end

local pari = counter(0, 2)
for i = 1, 5 do
  io.write(pari() .. " ")
end
print()  -- 0 2 4 6 8

-- Pipeline con coroutine
local function produttore(lista)
  return coroutine.wrap(function()
    for _, v in ipairs(lista) do
      coroutine.yield(v)
    end
  end)
end

local function filtro(sorgente, fn)
  return coroutine.wrap(function()
    for v in sorgente do
      if fn(v) then coroutine.yield(v) end
    end
  end)
end

local function mappa_co(sorgente, fn)
  return coroutine.wrap(function()
    for v in sorgente do
      coroutine.yield(fn(v))
    end
  end)
end

-- Uso: numeri → filtra pari → moltiplica per 10
local numeri = produttore({1,2,3,4,5,6,7,8,9,10})
local solo_pari = filtro(numeri, function(n) return n % 2 == 0 end)
local moltiplicati = mappa_co(solo_pari, function(n) return n * 10 end)

for v in moltiplicati do
  io.write(v .. " ")
end
print()  -- 20 40 60 80 100
```

---

## 19. Progetto Finale — Task Runner

Crea `taskrunner.lua` — un piccolo sistema di task con dipendenze e log:

```lua
-- Task Runner in Lua
-- Concetti: tutto insieme — OOP, coroutine, tabelle, pattern, file I/O

local TaskRunner = {}
TaskRunner.__index = TaskRunner

function TaskRunner.nuovo()
  return setmetatable({
    tasks = {},
    eseguiti = {},
    log = {}
  }, TaskRunner)
end

function TaskRunner:_log(livello, msg)
  local entry = string.format("[%s][%s] %s",
    os.date("%H:%M:%S"), livello, msg)
  self.log[#self.log+1] = entry
  local prefissi = {INFO="ℹ️ ", OK="✅ ", ERR="❌ ", WARN="⚠️ "}
  print((prefissi[livello] or "") .. msg)
end

function TaskRunner:task(nome, deps, fn)
  -- Overload: task(nome, fn) senza dipendenze
  if type(deps) == "function" then
    fn = deps
    deps = {}
  end
  self.tasks[nome] = {
    nome = nome,
    deps = deps,
    fn = fn,
    durata = nil
  }
  return self
end

function TaskRunner:esegui(nome, visitati)
  visitati = visitati or {}

  if self.eseguiti[nome] then return true end

  -- Controllo cicli
  if visitati[nome] then
    self:_log("ERR", "Dipendenza ciclica rilevata: " .. nome)
    return false
  end
  visitati[nome] = true

  local task = self.tasks[nome]
  if not task then
    self:_log("ERR", "Task non trovato: " .. nome)
    return false
  end

  -- Esegui dipendenze prima
  for _, dep in ipairs(task.deps) do
    if not self:esegui(dep, visitati) then
      self:_log("ERR", string.format("Task '%s' fallito (dipendenza '%s')", nome, dep))
      return false
    end
  end

  -- Esegui il task
  self:_log("INFO", string.format("Esecuzione: %s", nome))
  local t_start = os.clock()
  local ok, err = pcall(task.fn)
  task.durata = os.clock() - t_start

  if ok then
    self:_log("OK", string.format("%s completato (%.3fs)", nome, task.durata))
    self.eseguiti[nome] = true
    return true
  else
    self:_log("ERR", string.format("%s fallito: %s", nome, tostring(err)))
    return false
  end
end

function TaskRunner:esegui_tutto()
  for nome in pairs(self.tasks) do
    self:esegui(nome)
  end
end

function TaskRunner:salva_log(filename)
  local f = assert(io.open(filename, "w"))
  for _, entry in ipairs(self.log) do
    f:write(entry .. "\n")
  end
  f:close()
  print("Log salvato in " .. filename)
end

function TaskRunner:report()
  print("\n" .. string.rep("=", 40))
  print("REPORT ESECUZIONE")
  print(string.rep("=", 40))
  local completati, falliti = 0, 0
  for nome, task in pairs(self.tasks) do
    local stato = self.eseguiti[nome] and "✅" or "❌"
    local durata = task.durata and string.format("%.3fs", task.durata) or "N/A"
    print(string.format("  %s %-20s %s", stato, nome, durata))
    if self.eseguiti[nome] then completati = completati + 1
    else falliti = falliti + 1 end
  end
  print(string.rep("-", 40))
  print(string.format("Completati: %d | Falliti: %d", completati, falliti))
end

-- ---- DEMO ----
local runner = TaskRunner.nuovo()

runner
  :task("pulisci", function()
    -- simula pulizia directory
    os.execute("echo Pulizia directory...")
  end)

  :task("compila", {"pulisci"}, function()
    -- simula compilazione
    local count = 0
    for i = 1, 1000000 do count = count + i end  -- lavoro fittizio
    print("  Compilati 42 file, " .. count .. " operazioni")
  end)

  :task("test_unit", {"compila"}, function()
    -- simula test
    local tests = {"test_math", "test_string", "test_table"}
    for _, t in ipairs(tests) do
      if math.random() < 0.1 then
        error("Test fallito: " .. t)
      end
      print("  " .. t .. " passed")
    end
  end)

  :task("docs", {"compila"}, function()
    -- simula generazione documentazione
    local f = io.open("docs_output.txt", "w")
    f:write("# Documentazione generata automaticamente\n")
    f:write(os.date("Generata il %Y-%m-%d %H:%M:%S\n"))
    f:close()
    print("  Documentazione generata")
  end)

  :task("pacchetto", {"test_unit", "docs"}, function()
    print("  Creazione pacchetto versione 1.0.0")
    local f = io.open("build.txt", "w")
    f:write("BUILD OK\n")
    f:close()
  end)

math.randomseed(os.time())
print("=== 🚀 TASK RUNNER LUA ===\n")
runner:esegui("pacchetto")
runner:report()
runner:salva_log("build.log")
```

---

## 20. Cheat Sheet

```lua
-- ===== TIPI =====
type(x)           -- "nil","boolean","number","string","table","function"
math.type(n)      -- "integer" o "float" (solo numeri)
tostring(x)       -- converti a stringa
tonumber(s, base) -- converti a numero (base opzionale: 2,8,16)

-- ===== STRINGHE =====
s:len()  /  #s          -- lunghezza
s:upper() / s:lower()   -- maiuscolo / minuscolo
s:sub(i, j)             -- sottostringa [i, j]
s:rep(n, sep)           -- ripeti n volte
s:reverse()             -- inverti
s:find(pattern)         -- trova, restituisce start, end
s:match(pattern)        -- prima corrispondenza
s:gmatch(pattern)       -- iteratore su tutte le corrispondenze
s:gsub(pattern, repl)   -- sostituisci
string.format(fmt, ...) -- formattazione printf-style
table.concat(t, sep)    -- unisci tabella in stringa

-- ===== TABELLE =====
t[i]                    -- accesso per indice/chiave
#t                      -- lunghezza sequenza (da 1)
table.insert(t, v)      -- appendi
table.insert(t, i, v)   -- inserisci in posizione
table.remove(t, i)      -- rimuovi dalla posizione
table.sort(t, fn)       -- ordina (fn opzionale)
table.concat(t, sep)    -- unisci
table.move(a1,f,e,t,a2) -- copia slice
pairs(t)                -- itera tutto
ipairs(t)               -- itera sequenza da 1
next(t)                 -- primo elemento (utile per empty check)

-- ===== MATH =====
math.abs(x)             -- valore assoluto
math.ceil(x)            -- arrotonda su
math.floor(x)           -- arrotonda giù
math.sqrt(x)            -- radice quadrata
math.max(a,b,...)       -- massimo
math.min(a,b,...)       -- minimo
math.random()           -- [0,1)
math.random(n)          -- [1,n]
math.random(m,n)        -- [m,n]
math.randomseed(n)      -- imposta seed
math.pi                 -- 3.14159...
math.huge               -- infinito
math.maxinteger         -- max intero

-- ===== IO =====
print(...)              -- stampa con \n
io.write(...)           -- stampa senza \n
io.read()               -- leggi riga
io.read("n")            -- leggi numero
io.read("l")            -- leggi riga (default)
io.read("a")            -- leggi tutto il file
io.open(f, mode)        -- apri file ("r","w","a","rb","wb")
file:read(...)          -- leggi da file
file:write(...)         -- scrivi su file
file:lines()            -- iteratore righe
file:close()            -- chiudi

-- ===== OOP =====
-- Classe base:
local Classe = {}
Classe.__index = Classe
function Classe.nuovo(...) return setmetatable({}, Classe) end
function Classe:metodo() end
-- Ereditarietà:
local Sub = setmetatable({}, {__index = Classe})
Sub.__index = Sub

-- ===== COROUTINE =====
coroutine.create(fn)    -- crea coroutine
coroutine.resume(co,..) -- avvia/riprende
coroutine.yield(...)    -- sospendi
coroutine.wrap(fn)      -- crea come funzione-generatore
coroutine.status(co)    -- "suspended","running","dead","normal"

-- ===== ERRORI =====
assert(cond, msg)       -- lancia errore se falso
error(msg, level)       -- lancia errore
pcall(fn, ...)          -- chiama con protezione, ritorna ok, val
xpcall(fn, handler,...) -- come pcall con handler errori

-- ===== MODULI =====
require("nome")         -- carica modulo (cerca in package.path)
package.path            -- percorsi di ricerca
package.loaded          -- cache moduli già caricati
```

---

## Prossimi passi

Ora che conosci Lua, ecco dove andare:

**Approfondimenti:**
- 📖 [Programming in Lua](https://www.lua.org/pil/) — il libro ufficiale (free online 1ª ed.)
- 📚 [Lua 5.4 Reference Manual](https://www.lua.org/manual/5.4/)
- 🎮 [LÖVE2D](https://love2d.org/) — framework per giochi 2D in Lua

**Progetti da costruire:**
- Un interprete di comandi personalizzato
- Un sistema di configurazione (`.lua` come formato config)
- Integrazione con C via Lua C API
- Un bot per Telegram con `lua-http`
- Plugin per Neovim

**Ecosistema:**
- 🌙 [LuaRocks](https://luarocks.org/) — package manager per Lua
- 🔁 [OpenResty](https://openresty.org/) — Nginx programmabile in Lua
- 📊 [Torch/Lua](https://torch.ch/) — machine learning

---

*Manuale creato con ❤️ — Lua Learning by Doing*
*Versione 1.0 — compatibile con Lua 5.4*
