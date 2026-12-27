using Test
using TOML
using Vyvoj

@testset "Obsah startup.jl" begin
    config = TOML.parsefile(joinpath(@__DIR__, "..", "src", "vytvorstartup.toml"))
    content = config["content_slaby"]
    parsed = Meta.parseall(content)

    @test all(
        expression isa LineNumberNode ||
        (expression isa Expr && expression.head == :using)
        for expression in parsed.args
    )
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
    @test occursin("Konec", text)
    @test occursin("Soubor startup.jl", text)

    output = Pipe()
    redirect_stdout(output) do
        Vyvoj.vytvorstartup("info")
    end
    close(output.in)
    @test occursin("Soubor startup.jl", read(output, String))
end

nothing
