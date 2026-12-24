%c.d.f. of Y_j=k (P(Y_j<=k)) theoretical vs simulation
clear;clc;
lambda=[2 3 1 3];
p=1/3;
d=12;
N=10^3;
cdfY_thry=zeros(d+1,length(lambda));
cdfY_sim=zeros(d+1,length(lambda));
for i=1:length(lambda)
    %computing c.d.f. for Y_j=k theoretically
    cdfY_thry(1,i)=exp(-lambda(i));
    for k=1:d
        trun_exp=0;
        for j=ceil(k/2):k
            sum1=p^(-j)*(lambda(i)*(1-p)^2)^j/(factorial(k-j)*factorial(2*j-k));
            trun_exp=trun_exp+sum1;
        end
        cdfY_thry(k+1,i)=cdfY_thry(k,i)+p^k*(1-p)^(-k)*exp(-lambda(i))*trun_exp;
    end
    %computing c.d.f. for Y_j=k by simulation
    for k=0:d
        Y_trial=zeros(N,1);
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
            %Y_trials(m)=total_claims<=k;
            if total_claims<=k
                Y_trial(m)=1;
            else
                Y_trial(m)=0;
            end
        end
        cdfY_sim(k+1,i)=mean(Y_trial);
    end
end
x=0:d;
%plot theoretical graph
plot(x,cdfY_thry,"-*")
hold on
%plot simulation graph
plot(x,cdfY_sim,"-o")
legend('lambda_{th1}=2','lambda_{th2}=3','lambda_{th3}=1',...
    'lambda_{th4}=3','lambda_{sim1}=2','lambda_{sim2}=3',...
    'lambda_{sim3}=1','lambda_{sim4}=3')
title(['Theoretical Vs Simulated Cumulative Distributions ' ...
    'for Y_j=k'])
xlabel('k')
ylabel('Probability of Y_j<=k')
Value_of_Y_j=transpose(0:d);
cdf_error=abs(cdfY_thry-cdfY_sim);
%%
%obtaining probabilities P(Y_j>k)=1-P(Y_j<=k)
Pgt_thry=1-cdfY_thry;
Pgt_sim=1-cdfY_sim;
Pgt_error=abs(Pgt_thry-Pgt_sim);
Lambda_1=[Pgt_thry(:,1),Pgt_sim(:,1),Pgt_error(:,1)];
Lambda_2=[Pgt_thry(:,2),Pgt_sim(:,2),Pgt_error(:,2)];
Lambda_3=[Pgt_thry(:,3),Pgt_sim(:,3),Pgt_error(:,3)];
Pgt_thry_sim_error=table(Value_of_Y_j,Lambda_1,Lambda_2,Lambda_3);
t=5;
Values_at_t=Pgt_thry_sim_error(t+1,[1,3,4])
x=0:d;
hold off
%plot theoretical graph
plot(x,Pgt_thry,"-*")
hold on
%plot simulation graph
plot(x,Pgt_sim,"-o")
legend('lambda_{th1}=2','lambda_{th2}=3','lambda_{th3}=1',...
    'lambda_{th4}=3','lambda_{sim1}=2','lambda_{sim2}=3',...
    'lambda_{sim3}=1','lambda_{sim4}=3')
title(['Theoretical Vs Simulated Probability Distributions ' ...
    'for Y_j>k'])
xlabel('k')
ylabel('Probability of Y_j>k')