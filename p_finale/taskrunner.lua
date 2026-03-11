-- Progetto Finale: Task Runner
-- Concetti: OOP completa, pcall, dipendenze, logging, file I/O, os.clock

local TaskRunner = {}
TaskRunner.__index = TaskRunner

function TaskRunner.nuovo()
  return setmetatable({
    tasks   = {},
    eseguiti= {},
    log     = {}
  }, TaskRunner)
end

-- Logging interno
function TaskRunner:_log(livello, msg)
  local entry = string.format("[%s][%s] %s",
    os.date("%H:%M:%S"), livello, msg)
  self.log[#self.log+1] = entry
  local prefissi = {INFO="ℹ️ ", OK="✅ ", ERR="❌ ", WARN="⚠️ "}
  print((prefissi[livello] or "   ") .. msg)
end

-- Registra un task
-- Uso: runner:task("nome", {"dep1","dep2"}, function() ... end)
-- Uso: runner:task("nome", function() ... end)  -- senza dipendenze
function TaskRunner:task(nome, deps, fn)
  if type(deps) == "function" then
    fn   = deps
    deps = {}
  end
  assert(type(nome) == "string", "il nome del task deve essere una stringa")
  assert(type(fn)   == "function", "il task deve essere una funzione")
  self.tasks[nome] = {
    nome   = nome,
    deps   = deps or {},
    fn     = fn,
    durata = nil
  }
  return self  -- method chaining
end

-- Esegue un task (ricorsivamente con le sue dipendenze)
function TaskRunner:esegui(nome, visitati)
  visitati = visitati or {}

  -- Già eseguito con successo?
  if self.eseguiti[nome] then return true end

  -- Rilevamento cicli
  if visitati[nome] then
    self:_log("ERR", "Dipendenza ciclica rilevata su: " .. nome)
    return false
  end
  visitati[nome] = true

  -- Task esiste?
  local task = self.tasks[nome]
  if not task then
    self:_log("ERR", "Task non trovato: '" .. nome .. "'")
    return false
  end

  -- Risolvi dipendenze prima
  for _, dep in ipairs(task.deps) do
    if not self:esegui(dep, visitati) then
      self:_log("ERR", string.format("Task '%s' saltato (dipendenza '%s' fallita)", nome, dep))
      return false
    end
  end

  -- Esegui il task con protezione errori
  self:_log("INFO", string.format("→ Avvio task: %s", nome))
  local t_start = os.clock()
  local ok, err = pcall(task.fn)
  task.durata = os.clock() - t_start

  if ok then
    self:_log("OK", string.format("Task '%s' completato in %.3fs", nome, task.durata))
    self.eseguiti[nome] = true
    return true
  else
    self:_log("ERR", string.format("Task '%s' fallito: %s", nome, tostring(err)))
    return false
  end
end

-- Esegue tutti i task registrati
function TaskRunner:esegui_tutto()
  self:_log("INFO", "Esecuzione di tutti i task...")
  for nome in pairs(self.tasks) do
    self:esegui(nome)
  end
end

-- Resetta lo stato (permette di rieseguire)
function TaskRunner:reset()
  self.eseguiti = {}
  self.log      = {}
  for _, t in pairs(self.tasks) do t.durata = nil end
end

-- Salva il log su file
function TaskRunner:salva_log(filename)
  local f = assert(io.open(filename, "w"))
  f:write(string.format("=== BUILD LOG — %s ===\n\n", os.date("%Y-%m-%d %H:%M:%S")))
  for _, entry in ipairs(self.log) do
    f:write(entry .. "\n")
  end
  f:close()
  print("\n📄 Log salvato in: " .. filename)
end

-- Stampa report finale
function TaskRunner:report()
  local completati, falliti, totale_t = 0, 0, 0
  local nomi = {}
  for nome in pairs(self.tasks) do nomi[#nomi+1] = nome end
  table.sort(nomi)

  print("\n" .. string.rep("═", 45))
  print("  REPORT ESECUZIONE")
  print(string.rep("═", 45))
  print(string.format("  %-22s %-8s %s", "Task", "Stato", "Durata"))
  print(string.rep("─", 45))

  for _, nome in ipairs(nomi) do
    local task  = self.tasks[nome]
    local stato = self.eseguiti[nome] and "✅ OK" or "❌ FAIL"
    local dur   = task.durata and string.format("%.3fs", task.durata) or "-"
    print(string.format("  %-22s %-10s %s", nome, stato, dur))
    if self.eseguiti[nome] then
      completati = completati + 1
      totale_t   = totale_t + (task.durata or 0)
    else
      falliti = falliti + 1
    end
  end

  print(string.rep("─", 45))
  print(string.format("  Completati: %d | Falliti: %d | Tempo: %.3fs",
    completati, falliti, totale_t))
  print(string.rep("═", 45))
end

-- ============================================================
-- DEMO: progetto Lua simulato
-- ============================================================
local runner = TaskRunner.nuovo()

runner
  :task("clean", function()
    -- Simula pulizia build directory
    print("  [clean] Rimozione file temporanei...")
    -- os.execute("rm -rf build/")  -- decommentare in uso reale
    os.execute("echo '  [clean] directory pulita'")
  end)

  :task("deps", function()
    print("  [deps] Controllo dipendenze LuaRocks...")
    -- Simula verifica moduli
    local moduli = {"luafilesystem", "luasocket", "penlight"}
    for _, m in ipairs(moduli) do
      print("  [deps] ✓ " .. m)
    end
  end)

  :task("lint", {"clean", "deps"}, function()
    print("  [lint] Analisi statica del codice...")
    -- Simula linting
    local files = {"main.lua", "utils.lua", "config.lua"}
    for _, f in ipairs(files) do
      -- 10% di probabilità di warning (per demo)
      if math.random() < 0.1 then
        print("  [lint] ⚠️  " .. f .. ": variabile globale non dichiarata")
      else
        print("  [lint] ✓ " .. f)
      end
    end
  end)

  :task("test_unit", {"lint"}, function()
    print("  [test] Esecuzione test unitari...")
    local tests = {
      "test_math_ops",
      "test_string_utils",
      "test_table_ops",
      "test_file_io",
      "test_config_parser"
    }
    local passati = 0
    for _, t in ipairs(tests) do
      -- 5% chance di fallimento per demo realistica
      if math.random() < 0.05 then
        error("ASSERTION FAILED in " .. t .. ": expected true, got false")
      end
      print("  [test] ✓ " .. t)
      passati = passati + 1
    end
    print(string.format("  [test] %d/%d test superati", passati, #tests))
  end)

  :task("test_integration", {"test_unit"}, function()
    print("  [integration] Test di integrazione...")
    -- Simula lavoro pesante
    local n = 0
    for i = 1, 500000 do n = n + i end
    print("  [integration] ✓ API endpoint tests")
    print("  [integration] ✓ Database integration")
    print(string.format("  [integration] checksum=%d", n % 99991))
  end)

  :task("docs", {"lint"}, function()
    print("  [docs] Generazione documentazione...")
    local f = assert(io.open("docs_output.txt", "w"))
    f:write("# API Documentation\n")
    f:write(string.format("Generated: %s\n\n", os.date("%Y-%m-%d %H:%M:%S")))
    f:write("## Modules\n")
    f:write("- **utils** — Utility functions\n")
    f:write("- **config** — Configuration loader\n")
    f:write("- **core**   — Core application logic\n")
    f:close()
    print("  [docs] ✓ docs_output.txt generato")
  end)

  :task("build", {"test_integration", "docs"}, function()
    print("  [build] Compilazione progetto...")
    -- Simula creazione bundle
    local f = assert(io.open("build_output.txt", "w"))
    f:write("BUILD SUCCESSFUL\n")
    f:write(string.format("Version: 1.0.0\n"))
    f:write(string.format("Date:    %s\n", os.date()))
    f:write(string.format("Commit:  abc1234\n"))
    f:close()
    print("  [build] ✓ build_output.txt creato")
  end)

  :task("package", {"build"}, function()
    print("  [package] Creazione pacchetto distribuzione...")
    -- In reale: zip/tar del progetto
    print("  [package] ✓ release-v1.0.0.zip (simulato)")
  end)

-- ============================================================
-- ESECUZIONE
-- ============================================================
math.randomseed(os.time())

print("╔══════════════════════════════╗")
print("║    🚀  LUA TASK RUNNER       ║")
print("╚══════════════════════════════╝\n")

-- Esegui solo il task finale (risolve automaticamente le dipendenze)
runner:esegui("package")

runner:report()
runner:salva_log("build.log")
