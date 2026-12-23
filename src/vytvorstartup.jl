# ver: 2026-12-23
## Funkce _nazevFunkce_()
## Autor: Martin
#
## Cesta uvnitř balíčku:
# Vyvoj/src/vytvorstartup.jl
## Použité balíčky:
# Pkg, TOML
## Použité uživatelské funkce:
#
## Použité uživatelské soubory:
# vytvorstartup.toml
###############################################################
## Použité proměnné vnitřní:
#
using Pkg
using TOML
"""
$(read(joinpath(@__DIR__, "..", "docs", "src", "vytvorstartup.md"), String))
"""
function vytvorstartup(args...)
    # Cesta k uživatelské konfiguraci Julia
    config_dir = joinpath(homedir(), ".julia", "config")
    startup_file = joinpath(config_dir, "startup.jl")

    if isempty(args)
        volba, _ = Vyvoj.menutext(
            "Vyberte akci pro startup.jl:",
            [
                "Zobrazit informace a obsah",
                "Vytvořit standardní startup.jl",
                "Vytvořit startup.jl pro slabší počítač",
                "Smazat startup.jl",
                "Konec",
            ],
        )
        if volba == 0 || volba == 5
            return nothing
        end
        args = (("info", "vytvor", "vytvorslaby", "smaz")[volba],)
    end

if length(args) == 1 && args[1] == "info"
    if isfile(startup_file)
        println("Soubor startup.jl existuje v: $startup_file")
        println("Obsah souboru startup.jl:")
        println(read(startup_file, String))
    else
        println("Soubor startup.jl neexistuje.")
    end
elseif args[1] == "vytvor"
    # Pokud složka neexistuje, vytvoří se
    if !isdir(config_dir)
        mkpath(config_dir)
        println("složka vytvořena: $config_dir")
    end

    # Cesta k souboru startup.jl
    startup_file = joinpath(config_dir, "startup.jl")
    # Získání seznamu nainstalovaných balíčků v aktuálním prostředí
    deps = Pkg.dependencies()
    # Kontrola, zda je Revise mezi nimi
    if any(dep.name == "Revise" for dep in values(deps))
        println("Revise.jl je již nainstalován.")
    else
        println("Revise.jl není nainstalován. Instalace...")
        Pkg.add("Revise")
        println("Instalace dokončena.")
    end

    # Obsah startupu načtený z konfiguračního TOML souboru
    startup_config = TOML.parsefile(joinpath(@__DIR__, "vytvorstartup.toml"))
    content = startup_config["content_zakl"]

    # Zápis do souboru (přepíše existující)
    open(startup_file, "w") do io
        write(io, content)
    end

    println("Soubor startup.jl byl vytvořen v: $startup_file")
elseif args[1] == "vytvorslaby"
    # Pokud složka neexistuje, vytvoří se
    if !isdir(config_dir)
        mkpath(config_dir)
        println("složka vytvořena: $config_dir")
    end

    # Cesta k souboru startup.jl
    startup_file = joinpath(config_dir, "startup.jl")
    # Získání seznamu nainstalovaných balíčků v aktuálním prostředí
    deps = Pkg.dependencies()
    # Kontrola, zda je Revise mezi nimi
    if any(dep.name == "Revise" for dep in values(deps))
        println("Revise.jl je již nainstalován.")
    else
        println("Revise.jl není nainstalován. Instalace...")
        Pkg.add("Revise")
        println("Instalace dokončena.")
    end

    # Obsah startupu načtený z konfiguračního TOML souboru
    startup_config = TOML.parsefile(joinpath(@__DIR__, "vytvorstartup.toml"))
    content = startup_config["content_slaby"]

    # Zápis do souboru (přepíše existující)
    open(startup_file, "w") do io
        write(io, content)
    end

    println("Soubor startup.jl byl vytvořen v: $startup_file")
    println("Nastavení shellu pro slabší počítač přidejte do ~/.bashrc:")
    println("export JULIA_NUM_PRECOMPILE_TASKS=1")
    println("alias julia='command julia --threads=1 --heap-size-hint=1G'")
    println("Poté načtěte změny příkazem: source ~/.bashrc")
elseif length(args) == 1 && args[1] == "smaz"
    # Smazání souboru startup.jl, pokud existuje
    startup_file = joinpath(config_dir, "startup.jl")
    if isfile(startup_file)
        rm(startup_file)
        println("Soubor startup.jl byl smazán.")
    else
        println("Soubor startup.jl neexistuje.")
    end
else
    println("Neplatné argumenty. Použijte 'info', 'vytvor', 'vytvorslaby', 'smaz'.")
end

end
