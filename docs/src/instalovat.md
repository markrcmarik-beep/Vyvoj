## funkce `instalovat`
## soubor `instalovat.jl`
###############################################################
## Popis funkce:
Nainstaluje vybraný balíček z GitHubu do aktuálně aktivního Julia prostředí.
Bez argumentu zobrazí textové menu.
## Vzor:
```julia
instalovat()
instalovat("Vyvoj")
```
## Vstupní proměnné:
- `balicek::AbstractString` - název balíčku nebo jeho Julia identifikátor:
    - `"Strojní Součásti"` nebo `"StrojniSoucasti"`
    - `"Vývoj"` nebo `"Vyvoj"`
    - `"Správa Souborů"` nebo `"SpravaSouboru"`
    - `"Martin"`
    - `"Vypalky"`
- Prázdný vstup zobrazí nabídku balíčků. Volba `"Konec"` instalaci zruší.
## Výstupní proměnné:
- Výpis průběhu instalace; při neznámém názvu nebo chybě instalace se vyvolá chyba.
