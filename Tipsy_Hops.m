function [num_hops,curr_pos]=Tipsy_Hops(grid_length,num_hops,curr_pos)
    toss = rand(1);
    if toss < 0.5
        if curr_pos ~= 1
            curr_pos = curr_pos - 1;
        else
            curr_pos = grid_length;
        end
    else
        curr_pos = curr_pos + 1;
    end
    % Incrementing number of hops by 1.
    num_hops = num_hops + 1;
end