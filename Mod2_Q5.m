%computing P(Z>10) theoretically
%and P(Z=z),P(Z<=z) and P(Z>z) by simulated
clear;clc;
lambda=[2 3 1 3];
Tot_lambda=sum(lambda);
p=1/3;
d=25;
N=10^5;
t=10;
pmfZ1_thry=zeros(d+1,1);
%M1:computing p.m.f. for Z=z (with lambda 9=2+3+1+3) by theoretically
pmfZ1_thry(1)=exp(-Tot_lambda);
for k=1:d
    trun_exp=0;
    for j=ceil(k/2):k
        sum2=p^(-j)*(Tot_lambda*(1-p)^2)^j/(factorial(k-j)*factorial(2*j-k));
        trun_exp=trun_exp+sum2;
    end
    pmfZ1_thry(k+1)=p^k*(1-p)^(-k)*exp(-Tot_lambda)*trun_exp;
end
%computing  P(Z<=z) theoretically
pmfZ2_thry=cumsum(pmfZ1_thry);
%computing  P(Z<=z) theoretically
pmfZ3_thry=1-pmfZ2_thry;
probZ3t_thryM1=pmfZ3_thry(t+1,1)
%%
%M2:computing p.m.f. for Y_j=k by theoretically
pmfY_thry=zeros(d+1,length(lambda));
for i=1:length(lambda)
    pmfY_thry(1,i)=exp(-lambda(i));
    for k=1:d
        trun_exp=0;
        for j=ceil(k/2):k
            sum1=p^(-j)*(lambda(i)*(1-p)^2)^j/(factorial(k-j)*factorial(2*j-k));
            trun_exp=trun_exp+sum1;
        end
        pmfY_thry(k+1,i)=p^k*(1-p)^(-k)*exp(-lambda(i))*trun_exp;
    end
end
%computing probability P(Z>10)=1-sum_{z=0}^{10}[P(Z=z)]
pmfZ3_thryM2=1;
%substracting P(Y_1=10,Y_2=0,Y_3=0,Y_4=0), P(Y_1=0,Y_2=10,Y_3=0,Y_4=0),
%P(Y_1=0,Y_2=0,Y_3=10,Y_4=0) and P(Y_1=0,Y_2=0,Y_3=0,Y_4=10)
pmfZ3_thryM2=pmfZ3_thryM2-pmfY_thry(t+1,1)*pmfY_thry(1,2)*...
    pmfY_thry(1,3)*pmfY_thry(1,4)-pmfY_thry(1,1)*pmfY_thry(t+1,2)*...
    pmfY_thry(1,3)*pmfY_thry(1,4)-pmfY_thry(1,1)*pmfY_thry(1,2)*...
    pmfY_thry(t+1,3)*pmfY_thry(1,4)-pmfY_thry(1,1)*pmfY_thry(1,2)*...
    pmfY_thry(1,3)*pmfY_thry(t+1,4);
for y=0:9999
    %y is a four digit number with digits 'n1','n2','n3','n4'
    a=mod(y,1000);
    n1=(y-a)/1000;
    b=mod(a,100);
    n2=(a-b)/100;
    c=mod(b,10);
    n3=(b-c)/10;
    n4=c;
    if n1+n2+n3+n4<=t
        %substracting P(Y_1=n1,Y_2=n2,Y_3=n3,Y_4=n4) if n1+n2+n3+n4<=z
        pmfZ3_thryM2=pmfZ3_thryM2-pmfY_thry(n1+1,1)*...
            pmfY_thry(n2+1,2)*pmfY_thry(n3+1,3)*pmfY_thry(n4+1,4);
    end
end
probZ3t_thryM2=pmfZ3_thryM2
%%
%computing p.m.f. for Z=z by simulation
pmfZ1_sim=zeros(d+1,1);
pmfZ2_sim=zeros(d+1,1);
pmfZ3_sim=zeros(d+1,1);
for z=0:d
    Z1_trial=zeros(N,1);
    Z2_trial=zeros(N,1);
    Z3_trial=zeros(N,1);
    for m=1:N
        total_claims=0;
        for i=1:length(lambda)
            n=poissrnd(lambda(i));
            claims=zeros(1,n);
            if n>0
                for r=1:n
                    x=rand(1);
                    %claims(r)=(x<=p)*2+(x>p)*1;
                    if x<=p
                        claims(r)=2;
                    else
                        claims(r)=1;
                    end
                end
            else
                claims=0;
            end
            total_claims=total_claims+sum(claims);
        end
        %Z_trial(m)=total_claims==z;
        if total_claims==z
            Z1_trial(m)=1;
        else
            Z1_trial(m)=0;
        end
        %Z_trial(m)=total_claims<=z;
        if total_claims<=z
            Z2_trial(m)=1;
        else
            Z2_trial(m)=0;
        end
        %Z_trial(m)=total_claims>z;
        if total_claims>z
            Z3_trial(m)=1;
        else
            Z3_trial(m)=0;
        end
    end
    %computing  P(Z=z) by simulation
    pmfZ1_sim(z+1)=mean(Z1_trial);
    %computing  P(Z<=z) by simulation
    pmfZ2_sim(z+1)=mean(Z2_trial);
    %computing  P(Z>z) by simulation
    pmfZ3_sim(z+1)=mean(Z3_trial);
end
probZ3t_sim=pmfZ3_sim(t+1)
%%
x=0:d;
%plot theoretical graph
plot(x,pmfZ1_thry,"-*")
hold on
%plot simulation graph
plot(x,pmfZ1_sim,"-o")
title('Theoretical vs Simulated Probability Distributions for Z=z')
lgd1=legend('P(Z=z) Theoretical','P(Z=z) By Simulation');
lgd1.Location='best';
xlabel('Z=z')
ylabel('Probability P(Z=z)')
hold off
%%
%plot theoretical graph
plot(x,pmfZ2_thry,"-*")
hold on
plot(x,pmfZ3_thry,"-*")
%plot simulation graph
plot(x,pmfZ2_sim,"-o")
plot(x,pmfZ3_sim,"-o")
title('Theoretical vs Simulated Probsbility Distributions for Z<=z and Z>z')
lgd2=legend('P(Z<=z)  Theoretical','P(Z>z)  Theoretical','P(Z<=z)  By Simulation','P(Z>z)  By Simulation');
lgd2.Location='best';
xlabel('Value of Z')
ylabel('Probabilities')