# ver: 2026-12-23
using Test
using Vyvoj

@testset "Validace instalovat" begin
    @test_throws ArgumentError Vyvoj.instalovat("Neexistujici")
end

@testset "Menu instalovat" begin
    vstup = Pipe()
    Base.link_pipe!(vstup)
    write(vstup.in, "6\n")
    close(vstup.in)

    vystup = Pipe()
    result = redirect_stdin(vstup) do
        redirect_stdout(vystup) do
            Vyvoj.instalovat()
        end
    end
    close(vystup.in)
    text = read(vystup, String)

    @test result === nothing
    @test occursin("Vyberte balíček k instalaci", text)
    @test occursin("Konec", text)
end

nothing
