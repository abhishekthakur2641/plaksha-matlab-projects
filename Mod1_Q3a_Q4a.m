clear; close all; clc
iteration = 100;
max_grid_length = 250;
for grid_length=1:1:max_grid_length
    start_pos = ceil(grid_length/2);
    tot_hop = 0;
    for i=1:1:iteration
        curr_pos = start_pos;
        num_hops = 0;
        while curr_pos ~= grid_length
            [num_hops,curr_pos]=Tipsy_Hops(grid_length,num_hops,curr_pos);
        end
        tot_hop = tot_hop+num_hops;
    end
    avg(grid_length) = (tot_hop/iteration);
end
x = 1:1:max_grid_length;
hold on
plot(x,avg,'.-');
xlabel("Grid Length");
ylabel("Average Number of Hops");
% Finding theoretical average number of hops.
for grid_length=1:1:max_grid_length
    start_pos=ceil(grid_length/2);
    z(grid_length)=start_pos*(grid_length-start_pos);
end
plot(x,z,'.-');
title("Average Number of Hops vs Grid Length");
legend("Simulated","Theoretical")
Grid_Lengths=[1:1:max_grid_length]';
Theoritical_Avg_Hops=z';
Simulated_Avg_Hops=avg';
Discrepancy=abs(Theoritical_Avg_Hops-Simulated_Avg_Hops);
Table=table(Grid_Lengths,Theoritical_Avg_Hops,Simulated_Avg_Hops,Discrepancy)