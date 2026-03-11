-- Progetto 3: Libreria matematica personale
-- Concetti: funzioni, closures, moduli, memoization, algoritmi

local M = {}  -- il modulo

-- Fattoriale ricorsivo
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

-- MCD (algoritmo di Euclide)
function M.mcd(a, b)
  while b ~= 0 do a, b = b, a % b end
  return a
end

-- MCM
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

  local varianza = 0
  for _, v in ipairs(lista) do
    varianza = varianza + (v - media)^2
  end
  varianza = varianza / #lista

  return {
    somma    = somma,
    media    = media,
    min      = min,
    max      = max,
    dev_std  = math.sqrt(varianza)
  }
end

-- ---- TEST ----
print("=== TEST MATHLIB ===\n")

print("Fattoriali (0-10):")
for i = 0, 10 do io.write(M.fattoriale(i) .. " ") end
print()

print("\nFibonacci (0-15):")
for i = 0, 15 do io.write(M.fibonacci(i) .. " ") end
print()

print("\nPrimi fino a 50:")
print(table.concat(M.crivello(50), ", "))

print("\nMCD(48,18) =", M.mcd(48, 18))
print("MCM(4,6)   =", M.mcm(4, 6))

print("\nStatistiche di {4, 7, 13, 2, 1, 9}:")
local stat = M.statistiche({4, 7, 13, 2, 1, 9})
print(string.format("  Media: %.2f | Min: %d | Max: %d | Dev.std: %.2f",
  stat.media, stat.min, stat.max, stat.dev_std))

return M
