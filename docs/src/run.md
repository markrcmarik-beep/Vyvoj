## funkce `run`
## soubor `run.jl`
###############################################################
## Popis funkce:
Spustí hlavní interaktivní textové menu balíčku `Vyvoj` pomocí funkce `Vyvoj.menutext()` a umožní vybrat a spustit jednotlivé funkce balíčku.
Funkce se opakuje v cyklu, dokud uživatel nezvolí možnost `Konec` nebo výběr nepřeruší.
## Vzor:
```julia
Vyvoj.run()
```
## Vstupní proměnné:
- Funkce nepřijímá žádné vstupní argumenty.
## Výstupní proměnné:
- Vrací `nothing` po ukončení menu.
## Nabízené funkce:
- `napoveda()` – nápověda a vzorové hlavičky
- `cdslozka()` – přepnutí do vývojové složky nebo vybraného projektu
- `vytvorstartup()` – správa souboru `startup.jl`
- `instalovat()` – instalace uživatelského balíčku z GitHubu
- `vytvorskriptbalicku()` – vytvoření skriptu pro založení nového balíčku
- `zavislostnauzivbalicek()` – přidání závislosti na jiný uživatelský balíček
