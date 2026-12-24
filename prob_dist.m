function pi_k=prob_dist(k)
    pi_0=0.033161547399310;
    Lambda=37;
    Mu=12;
    n=4;
    if k<=n
        pi_k=pi_0*(Lambda/Mu)^k/factorial(k);
    else
        pi_k=pi_0*(Lambda/Mu)^k/(factorial(n)*n^(k-n));
    end
end