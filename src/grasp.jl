# Listes d'incidence : évitent les produits matriciels à chaque mouvement.
function incidences(A)
    lignes=[findall(!iszero,view(A,:,j)) for j in axes(A,2)]
    colonnes=[findall(!iszero,view(A,i,:)) for i in axes(A,1)]
    lignes,colonnes
end
function construction_randomisee(C,L,R,alpha,rng)
    n=length(C); x=falses(n); libre=BitVector(C .> 0)
    u=[C[j]/max(1,length(L[j])) for j in 1:n]
    while any(libre)
        candidats=findall(libre); lo,hi=extrema(u[candidats])
        seuil=hi-alpha*(hi-lo)
        j=rand(rng,[k for k in candidats if u[k]>=seuil])
        x[j]=true; libre[j]=false
        for i in L[j], k in R[i]; libre[k]=false; end
    end
    x
end
# VND : ajout, échange 1-1, puis échange 1-2 ; premier gain strict.
function ameliorer!(C,L,x; vnd=false, deadline=Inf)
    n=length(x); m=maximum((i for l in L for i in l);init=0)
    occ=zeros(Int,m)
    for j in findall(x), i in L[j]; occ[i]+=1; end
    admissible(j)=all(i->occ[i]==0,L[j])
    function changer!(j,s)
        x[j]=s>0
        for i in L[j]; occ[i]+=s; end
    end
    while time()<deadline
        avance=false
        if vnd
            for j in 1:n
                if !x[j] && C[j]>0 && admissible(j)
                    changer!(j,1); avance=true; break
                end
            end
            avance && continue
        end
        for i in findall(x)
            time()>=deadline && return x
            changer!(i,-1)
            for j in 1:n
                if j != i && !x[j] && C[j]>C[i] && admissible(j)
                    changer!(j,1); avance=true; break
                end
            end
            avance && break
            changer!(i,1)
        end
        avance && continue
        vnd || break
        for i in findall(x)
            time()>=deadline && return x
            changer!(i,-1)
            candidats=[j for j in 1:n if j != i && !x[j] && C[j]>0 && admissible(j)]
            for (p,j) in enumerate(candidats)
                time()>=deadline && break
                changer!(j,1)
                for q in p+1:length(candidats)
                    k=candidats[q]
                    if C[j]+C[k]>C[i] && admissible(k)
                        changer!(k,1); avance=true; break
                    end
                end
                avance && break
                changer!(j,-1)
            end
            avance && break
            changer!(i,1)
        end
        avance || break
    end
    x
end
function grasp(C,A;alpha=0.3,budget=60.0,rng=Random.default_rng(),vnd=false)
    0<=alpha<=1 || error("alpha hors intervalle")
    budget>0 || error("Budget positif requis")
    verifier_instance(C,A)
    L,R=incidences(A); t=time(); deadline=t+budget
    best=falses(length(C)); z=score_solution(C,best); iterations=0
    while time()<deadline
        x=construction_randomisee(C,L,R,alpha,rng)
        ameliorer!(C,L,x;vnd=vnd,deadline=deadline)
        val=score_solution(C,x)
        if val>z; best=copy(x); z=val; end
        iterations+=1
    end
    @assert est_realisable(A,best)
    (solution=best,score=z,temps=time()-t,iterations=iterations)
end
