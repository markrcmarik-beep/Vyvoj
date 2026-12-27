# ver: 2026-12-23
# ============================================================
# Skript: napoveda_test.jl
# Popis: Spustí funkci napoveda() definovanou v napoveda.jl
# ============================================================
using Test
using Vyvoj
# Načteme soubor napoveda.jl, který musí být ve stejné složce
# include(joinpath(@__DIR__, "napoveda.jl"))

# Zavoláme funkci napoveda() a vypíšeme výstup
@testset "Test funkce napoveda()" begin
    vstup = Pipe()
    Base.link_pipe!(vstup)
    write(vstup.in, "1\n")
    close(vstup.in)

    vystup = Pipe()
    redirect_stdin(vstup) do
        redirect_stdout(vystup) do
            Vyvoj.napoveda()
        end
    end
    close(vystup.in)
    a01 = read(vystup, String)
    @test a01 isa String
    @test occursin("Vyberte typ napovědy", a01)
    @test occursin("Autor: Martin", a01)

    vystup = Pipe()
    redirect_stdout(vystup) do
        Vyvoj.napoveda("funkcejl")
    end
    close(vystup.in)
    a02 = read(vystup, String)
    @test occursin("Autor: Martin", a02)
    @test occursin("_nazevFunkce_", a02)
    @test occursin("function _nazevFunkce_", a02)
    @test !occursin("{obsah_funkce}", a02)

    vystup = Pipe()
    redirect_stdout(vystup) do
        Vyvoj.napoveda("funkcemd")
    end
    close(vystup.in)
    a03 = read(vystup, String)
    @test occursin("## funkce `_nazevFunkce_`", a03)
end

nothing
