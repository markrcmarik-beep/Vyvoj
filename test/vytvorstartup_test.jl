# ver: 2026-12-29
using Test
using TOML
using Vyvoj

@testset "Obsah startup.jl" begin
    config = TOML.parsefile(joinpath(@__DIR__, "..", "src", "vytvorstartup.toml"))
    je_platny_vyraz(expr) =
        expr isa LineNumberNode ||
        (expr isa Expr && expr.head == :using) ||
        (
            expr isa Expr &&
            expr.head == :(=) &&
            expr.args[1] isa Expr &&
            expr.args[1].head == :ref &&
            expr.args[1].args[1] == :ENV
        )

    for klic in ("content_slaby", "content_slaby_1GB")
        parsed = Meta.parseall(config[klic])
        @test all(je_platny_vyraz, parsed.args)
    end
end

@testset "Menu funkce vytvorstartup" begin
    input = Pipe()
    Base.link_pipe!(input)
    write(input.in, "1\n")
    close(input.in)

    output = Pipe()
    result = redirect_stdin(input) do
        redirect_stdout(output) do
            Vyvoj.vytvorstartup()
        end
    end
    close(output.in)
    text = read(output, String)

    @test result === nothing
    @test occursin("velmi slabý počítač", text)
    @test occursin("Konec", text)
    @test occursin("Soubor startup.jl", text)

    input = Pipe()
    Base.link_pipe!(input)
    write(input.in, "6\n")
    close(input.in)

    output = Pipe()
    result = redirect_stdin(input) do
        redirect_stdout(output) do
            Vyvoj.vytvorstartup()
        end
    end
    close(output.in)
    @test result === nothing

    output = Pipe()
    redirect_stdout(output) do
        Vyvoj.vytvorstartup("info")
    end
    close(output.in)
    @test occursin("Soubor startup.jl", read(output, String))

    output = Pipe()
    redirect_stdout(output) do
        Vyvoj.vytvorstartup("neplatny")
    end
    close(output.in)
    @test occursin("vytvorslaby1G", read(output, String))
end

nothing
