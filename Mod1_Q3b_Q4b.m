clear; close all; clc
grid_length = 60;
iteration = 1000;
for start_pos=1:1:grid_length-1
    tot_hop = 0;
    for i=1:1:iteration
        curr_pos = start_pos;
        num_hops = 0;
        while curr_pos ~= grid_length
            [num_hops,curr_pos]=Tipsy_Hops(grid_length,num_hops,curr_pos);
        end
        tot_hop = tot_hop+num_hops;
    end
    avg(start_pos) = (tot_hop/iteration);
end
x = 1:1:grid_length-1;
hold on
plot(x,avg,'.-')
xlabel("Starting Position")
ylabel("Average Number of Hops")
% Finding theoretical average number of hops.
for start_pos=1:1:grid_length-1
    z(start_pos)=start_pos*(grid_length-start_pos);
end
plot(x,z,'.-')
title("Average Number of Hops vs Starting Position")
legend("Simulated","Theoretical")
Start_pos=[1:1:grid_length-1]';
Theoritical_Avg_Hops=z';
Simulated_Avg_Hops=avg';
Discrepancy=abs(Theoritical_Avg_Hops-Simulated_Avg_Hops);
Table=table(Start_pos,Theoritical_Avg_Hops,Simulated_Avg_Hops,Discrepancy)