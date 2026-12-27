# ver: 2026-12-26
using Test
using Vyvoj

@testset "Menu funkce run" begin
    # Okamžité ukončení volbou Konec (7)
    vstup = Pipe()
    Base.link_pipe!(vstup)
    write(vstup.in, "7\n")
    close(vstup.in)

    vystup = Pipe()
    result = redirect_stdin(vstup) do
        redirect_stdout(vystup) do
            Vyvoj.run()
        end
    end
    close(vystup.in)
    text = read(vystup, String)

    @test result === nothing
    @test occursin("Balíček Vyvoj", text)
    @test occursin("napoveda", text)
    @test occursin("cdslozka", text)
    @test occursin("vytvorstartup", text)
    @test occursin("instalovat", text)
    @test occursin("vytvorskriptbalicku", text)
    @test occursin("zavislostnauzivbalicek", text)
    @test occursin("Konec", text)

    # Spuštění funkce napoveda() (1 -> 1) a následné ukončení (7)
    vstup = Pipe()
    Base.link_pipe!(vstup)
    write(vstup.in, "1\n1\n7\n")
    close(vstup.in)

    vystup = Pipe()
    result = redirect_stdin(vstup) do
        redirect_stdout(vystup) do
            Vyvoj.run()
        end
    end
    close(vystup.in)
    text = read(vystup, String)

    @test result === nothing
    @test occursin("Vyberte typ napovědy", text)
    @test occursin("Autor: Martin", text)

    # Spuštění vytvorskriptbalicku() do dočasné složky (5 -> parametry -> 7)
    mktempdir() do tmpdir
        vstup = Pipe()
        Base.link_pipe!(vstup)
        write(vstup.in, "5\nTestBalicek\n$(tmpdir)\ntest_skript.jl\nA\n7\n")
        close(vstup.in)

        vystup = Pipe()
        result = redirect_stdin(vstup) do
            redirect_stdout(vystup) do
                Vyvoj.run()
            end
        end
        close(vystup.in)
        text = read(vystup, String)

        cesta = joinpath(tmpdir, "test_skript.jl")
        @test result === nothing
        @test isfile(cesta)
        @test occursin("TestBalicek", read(cesta, String))
    end
end

nothing
