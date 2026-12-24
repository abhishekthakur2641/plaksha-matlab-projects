%p.m.f. of Y_j=k (P(Y_j=k)) theoretical vs simulation 
clear;clc;
lambda=[2 3 1 3];
p=1/3;
d=12;
N=10^4;
pmfY_thry=zeros(d+1,length(lambda));
pmfY_sim=zeros(d+1,length(lambda));
for i=1:length(lambda)
    %computing p.m.f. for Y_j=k by theoretically
    pmfY_thry(1,i)=exp(-lambda(i));
    for k=1:d
        trun_exp=0;
        for j=ceil(k/2):k
            sum1=p^(-j)*(lambda(i)*(1-p)^2)^j/(factorial(k-j)*factorial(2*j-k));
            trun_exp=trun_exp+sum1;
        end
        pmfY_thry(k+1,i)=p^k*(1-p)^(-k)*exp(-lambda(i))*trun_exp;
    end
    %computing p.m.f. for Y_j=k by simulation
    for k=0:d
        Y_trial=zeros(1,N);
        for m=1:N
            n=poissrnd(lambda(i));
            claims=zeros(1,n);
            if n>0
                for r=1:n
                    x=rand(1);
                    %claims(r)=(x<= p)*2+(x>p)*1;
                    if x<= p
                        claims(r)=2;
                    else
                        claims(r)=1;
                    end
                end
            else
                claims=0;
            end
            total_claims=sum(claims);
            %Y_days(m)=total_claims==k;
            if total_claims==k
                Y_trial(m)=1;
            else
                Y_trial(m)=0;
            end
        end
        pmfY_sim(k+1,i)=mean(Y_trial);
    end
end
x=0:d;
%plot theoretical graph
plot(x,pmfY_thry,"-*")
hold on
%plot simulation graph
plot(x,pmfY_sim,"-o")
legend('lambda_{th1}=2','lambda_{th2}=3','lambda_{th3}=1',...
    'lambda_{th4}=3','lambda_{sim1}=2','lambda_{sim2}=3',...
    'lambda_{sim3}=1','lambda_{sim4}=3')
title(['Theoretical Vs Simulated Probability Distributions ' ...
    'for Y_j=k'])
xlabel('Y_j=k')
ylabel('Probability of Y_j=k')