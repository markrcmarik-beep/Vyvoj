## funkce `vytvorstartup`
## soubor `vytvorstartup.jl`
## Funkce Julia v1.13
###############################################################
## Popis funkce:
Vytvoří soubor `startup.jl` v uživatelské konfiguraci Julia, který automaticky načítá balíčky `Revise` a `Vyvoj` při spuštění Julia. Pokud složka pro konfiguraci neexistuje, funkce ji vytvoří. Také zkontroluje, zda je balíček `Revise` nainstalován, a pokud ne, nainstaluje ho.
## Vzor:
```julia
vytvorstartup()
vytvorstartup(argument)
```
## Vstupní proměnné:
- Bez argumentu funkce zobrazí textové menu `menutext` s dostupnými akcemi včetně volby "Konec".
- Volitelný argument zachovává přímé spuštění:
    - "info" - zobrazí informace o existenci souboru `startup.jl` a jeho obsah.
    - "vytvor" - vytvoří soubor `startup.jl` v uživatelské konfiguraci Julia.
    - "vytvorslaby" - vytvoří platný soubor `startup.jl` a vypíše doporučené nastavení shellu pro slabší počítače. Příkazy shellu se do `startup.jl` nevkládají; v Linuxu je lze přidat do `~/.bashrc`.
    - "vytvorslaby1G" - vytvoří soubor `startup.jl` pro velmi slabý počítač (bez instalace `Revise`/`LanguageServer`, použije `content_slaby_1GB`) a vypíše doporučené nastavení shellu.
    - "smaz" - smaže soubor `startup.jl`, pokud existuje.
Pro omezení počtu vláken a nápovědy velikosti haldy je potřeba spouštět Julii s příslušnými volbami nebo je nastavit v shellu. `JULIA_NUM_PRECOMPILE_TASKS` se nastavuje před spuštěním Julie.
## Výstupní proměnné:
- string - textový výpis postupu.
## Příklad:
```julia
_ = vytvorstartup()
```
