clear; close all; clc
grid_length = 60;
start_pos = 30;
end_pos = grid_length;
iteration = 30;
tot_hops=zeros(1,iteration);
for i=1:iteration
curr_pos = start_pos;
num_hops = 0;
while curr_pos ~= end_pos
    [num_hops,curr_pos]=Tipsy_Hops(grid_length,num_hops,curr_pos);
end
tot_hops(i)=num_hops;
end
% Average of total number of hopes.
avg=ceil(sum(tot_hops)/iteration);
fprintf("Tipsy's average number of hopes in %g simulation is %g.\n",iteration,avg)
index=1:1:iteration;
Iteration=index';
Number_of_hops=tot_hops';
table(Iteration,Number_of_hops)