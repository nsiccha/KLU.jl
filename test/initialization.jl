using KLU
using LinearAlgebra
using SparseArrays
using Serialization
using Test

@testset "SuiteSparse initialization across Julia versions" begin
    for Tv in (Float64, ComplexF64), Ti in Base.uniontypes(KLU.KLUITypes)
        A = SparseMatrixCSC{Tv, Ti}(sparse([4.0 1.0; 1.0 3.0]))
        b = Tv[1, 2]
        F = klu(A)
        @test A * (F \ b) ≈ b
        # A stdlib factorization after KLU must not change its allocator contract.
        C = cholesky(Hermitian(A))
        @test C \ b ≈ F \ b
        @test F.L * F.U + F.F ≈ Diagonal(1 ./ F.Rs) * A[F.p, F.q]
        @test copy(F) \ b ≈ F \ b
        io = IOBuffer()
        serialize(io, F)
        seekstart(io)
        D = deserialize(io)
        @test D \ b ≈ F \ b
        B = copy(A)
        nonzeros(B) .*= 2
        klu!(F, B)
        @test B * (F \ b) ≈ b
        @test D \ b ≈ A \ b
    end
    GC.gc()
end
