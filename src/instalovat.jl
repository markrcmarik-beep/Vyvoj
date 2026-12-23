# ver: 2026-12-23
## Funkce: instalovat()
## Autor: Martin
#
## Cesta uvnitř balíčku:
# Vyvoj/src/instalovat.jl
## Použité balíčky:
# Pkg
## Použité uživatelské funkce:
# menutext
###############################################################
using Pkg

"""
$(read(joinpath(@__DIR__, "..", "docs", "src", "instalovat.md"), String))
"""
function instalovat(balicek::AbstractString="")

    function _instalacni_balicek(vstup::AbstractString)
        nazev = lowercase(strip(vstup))
        balicky = (
            (
                "Strojní Součásti",
                ("StrojniSoucasti", "strojní součásti", "strojni soucasti", "strojnisoucasti"),
                "https://github.com/markrcmarik-beep/StrojniSoucasti",
            ),
            (
                "Vývoj",
                ("Vyvoj", "vývoj", "vyvoj"),
                "https://github.com/markrcmarik-beep/Vyvoj",
            ),
            (
                "Správa Souborů",
                ("SpravaSouboru", "správa souborů", "sprava souboru", "spravasouboru"),
                "https://github.com/markrcmarik-beep/SpravaSouboru",
            ),
            (
                "Martin",
                ("Martin", "martin"),
                "https://github.com/markrcmarik-beep/Martin",
            ),
            (
                "Výpalky",
                ("Vypalky", "výpalky", "vypalky"),
                "https://github.com/markrcmarik-beep/Vypalky",
            ),
        )

        for (jmeno, aliasy, url) in balicky
            if nazev in aliasy
                return jmeno, url
            end
        end

        povolene = join((balicek[1] for balicek in balicky), ", ")
        throw(ArgumentError("Neznámý balíček '$vstup'. Dostupné balíčky: $povolene."))
    end

    moznosti = [
        "Strojní Součásti",
        "Vývoj",
        "Správa Souborů",
        "Martin",
        "Výpalky",
        "Konec",
    ]

    if isempty(strip(balicek))
        volba, vybrany_balicek = menutext("Vyberte balíček k instalaci:", moznosti)
        if volba == 0 || volba == length(moznosti)
            return nothing
        end
        balicek = vybrany_balicek
    end

    jmeno, url = _instalacni_balicek(balicek)
    println("Instaluji balíček $jmeno z $url")
    Pkg.add(url=url)
    println("Balíček $jmeno byl nainstalován.")
end
