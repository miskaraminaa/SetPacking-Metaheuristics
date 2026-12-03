if !isdefined(@__MODULE__, :greedy_algorithm)
    include(joinpath(@__DIR__, "livrableEI1.jl"))
end
using Random, Statistics
include(joinpath(@__DIR__, "src", "grasp.jl"))

function resoudreSPP2(fname; alpha=0.3, budget=60.0, seed=1, vnd=true)
    C,A=loadSPP(fname)
    return grasp(C,A; alpha=alpha,budget=budget,rng=MersenneTwister(seed),vnd=vnd)
end
function experimentationSPP2(fichiers=lister_instances(); budget=60.0, repetitions=10, alphas=[0.0,0.3,0.6,1.0])
    length(fichiers)>=10 || error("Au moins 10 instances distinctes requises")
    repetitions>0 || error("Répétitions positives requises")
    mkpath(joinpath(@__DIR__,"res"))
    open(joinpath(@__DIR__,"res","resultats_EI2.csv"),"w") do io
        println(io,"instance;variante;alpha;repetition;score;temps_s;iterations")
        for f in fichiers
            C,A=loadSPP(f)
            for a in alphas, v in (false,true), r in 1:repetitions
                g=grasp(C,A;alpha=a,budget=budget,rng=MersenneTwister(r),vnd=v)
                println(io,join((basename(f),v ? "VND" : "GRASP",a,r,g.score,g.temps,g.iterations),";")); flush(io)
            end
        end
    end
    synthetiserEI2()
end
function synthetiserEI2()
    dossier=joinpath(@__DIR__,"res")
    groupes=Dict{Tuple{String,String,String},Vector{Float64}}()
    for ligne in Iterators.drop(eachline(joinpath(dossier,"resultats_EI2.csv")),1)
        f,v,a,r,z,t,k=split(ligne,';')
        push!(get!(groupes,(String(f),String(v),String(a)),Float64[]),parse(Float64,z))
    end
    open(joinpath(dossier,"synthese_EI2.csv"),"w") do io
        println(io,"instance;variante;alpha;n;z_min;z_max;z_moy")
        for (cle,z) in sort(collect(groupes);by=first)
            println(io,join((cle...,length(z),minimum(z),maximum(z),mean(z)),";"))
        end
    end
end
