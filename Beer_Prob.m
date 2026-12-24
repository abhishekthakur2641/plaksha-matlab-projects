clc;
clear;
t=20;
l_hat=zeros(t,1);
for k=1:t
lambda=5;
N=10^5;
beer_price=350;
beer=zeros(N,1);
for i=1:N
    n=poissrnd(lambda*k);
if n>0
    coins=zeros(n,1);
    for j=1:n
        u=rand(1);
        if u<=0.4
            coins(j)=5;
        elseif 0.4<u && u<=0.8
            coins(j)=10;
        else
            coins(j)=20;
        end
    end
end
sum_coins=sum(coins);
if sum_coins>=beer_price
    beer(i)=1;
else
    beer(i)=0;
end
end
l_hat(k)=mean(beer);
end
plot(l_hat)
