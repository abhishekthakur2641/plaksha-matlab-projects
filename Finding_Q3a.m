clc
clear
format long

% Codes for Checking Bonus's Emission matrix
states2 = ["normal","alternate", "direct"];
start_p2 = [0.8 0.1 0.1];
trans_p2 = [0.7 0.1 0.2;0.4 0.5 0.1; 0.2 0.3 0.5];
obs_space2 = ["up","down"];
d=10;
ABC=[];
Forward_Prob2c1=[];
for a=0:d
%     b=a;c=a;
    for b=0:d
        for c=0:d
            ABC(end+1,:)=[a/d b/d c/d];
            emit_p2c1 = [a/d 1-a/d;b/d 1-b/d;c/d 1-c/d];
            % obs_set22=  ["up","up","up","up","up","up","up","up"];
            obs_set22=["down", "up", "down", "up", "down", "up", "down", "up"];
            % obs_set22=["up","down","up","down","up","down","up","down"];
            % obs_set22=["down", "down", "down", "down","down","down","down","down","up"];
            % obs_set22=["down", "down", "down", "down", "down", "down", "down", "down"];
            Forward_Prob2c1(end+1)=Forward_Algo(states2,start_p2,trans_p2,emit_p2c1,obs_space2,obs_set22);
%             if Forward_Prob2c1(end)-1/length(obs_space2)^length(obs_set22)<0.00000000000001
%                 emit_p2c1
%                 Forward_Prob2c1
%                 break
%             end
        end
    end
end
[Max_Prob,Max_Entry]=max(Forward_Prob2c1)
ABC(Max_Entry,:)