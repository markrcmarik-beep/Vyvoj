# ver: 2026-12-26
## Funkce: run()
## Autor: Martin
#
## Cesta uvnitř balíčku:
# Vyvoj/src/run.jl
## Použité balíčky:
#
## Použité uživatelské funkce:
# menutext, napoveda, cdslozka, vytvorstartup, instalovat,
# vytvorskriptbalicku, zavislostnauzivbalicek
###############################################################
"""
$(read(joinpath(@__DIR__, "..", "docs", "src", "run.md"), String))
"""
function run()
    function _precti_vstup(vyzva::AbstractString)
        print(vyzva)
        flush(stdout)
        try
            return String(strip(readline()))
        catch e
            if e isa InterruptException
                println("\nPřerušeno uživatelem.")
                return nothing
            else
                rethrow(e)
            end
        end
    end

    moznosti = [
        "Nápověda a šablony (napoveda)",
        "Přepnout vývojovou složku (cdslozka)",
        "Správa startup.jl (vytvorstartup)",
        "Instalovat balíček (instalovat)",
        "Vytvořit skript nového balíčku (vytvorskriptbalicku)",
        "Přidat závislost na uživatelský balíček (zavislostnauzivbalicek)",
        "Konec",
    ]

    while true
        volba, _ = menutext("Balíček Vyvoj – vyberte funkci:", moznosti)
        if volba == 0 || volba == length(moznosti)
            return nothing
        end

        try
            if volba == 1
                napoveda()
            elseif volba == 2
                projekt = _precti_vstup("Název projektu (Enter pro hlavní složku): ")
                projekt === nothing && return nothing
                cdslozka(projekt)
            elseif volba == 3
                vytvorstartup()
            elseif volba == 4
                instalovat()
            elseif volba == 5
                nazevB = _precti_vstup("Název nového balíčku (Enter pro zrušení): ")
                nazevB === nothing && return nothing
                if !isempty(nazevB)
                    vychozi_cil = homedir()
                    cil = _precti_vstup("Cílová složka (Enter pro '$vychozi_cil'): ")
                    cil === nothing && return nothing
                    cil = isempty(cil) ? vychozi_cil : cil

                    soubor = _precti_vstup("Název souboru (Enter pro 'VytvoreniBalicku.jl'): ")
                    soubor === nothing && return nothing
                    soubor = isempty(soubor) ? "VytvoreniBalicku.jl" : soubor

                    odpoved = _precti_vstup("Přepsat existující soubor? [A/n]: ")
                    odpoved === nothing && return nothing
                    prepsat = !(lowercase(odpoved) in ("n", "ne", "no"))

                    vytvorskriptbalicku(nazevB, cil, soubor, prepsat)
                end
            elseif volba == 6
                cil = _precti_vstup("Cílový balíček (Enter pro zrušení): ")
                cil === nothing && return nothing
                if !isempty(cil)
                    napojeny = _precti_vstup("Napojený balíček (Enter pro zrušení): ")
                    napojeny === nothing && return nothing
                    if !isempty(napojeny)
                        zavislostnauzivbalicek(cil, napojeny)
                    end
                end
            end
        catch e
            if e isa InterruptException
                println("\nPřerušeno uživatelem.")
                return nothing
            else
                println("Chyba: ", sprint(showerror, e))
            end
        end
    end
end
