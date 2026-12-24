clc
clear
format long

% Codes for Question 1a
states1 = ["rainy","cloudy", "sunny"];
start_p1 = [0.29 0.51 0.2];
trans_p1 = [0.2 0.5 0.3;0.4 0.3 0.3; 0.1 0.5 0.4];
emit_p1 = [0.7 0.1 0.2; 0.3 0.5 0.2; 0.2 0.4 0.4];
obs_space1 = ["reading","playing", "shopping"];
obs_set1 = ["reading","reading","shopping","playing","shopping"];
[bestPathSeq1,viterbi_prob1,viterbi_path1]=Viterbi_Algo(states1,start_p1,...
    trans_p1,emit_p1,obs_space1,obs_set1)

% Codes for Question 1b
Forward_Prob1=Forward_Algo(states1,start_p1,trans_p1,emit_p1,obs_space1,obs_set1)
%%
% Codes for Question 2a
states2 = ["normal","alternate", "direct"];
start_p2 = [0.8 0.1 0.1];
trans_p2 = [0.7 0.1 0.2;0.4 0.5 0.1; 0.2 0.3 0.5];
emit_p2 = [0.6 0.4;0.3 0.7; 0.2 0.8];
obs_space2 = ["up","down"];
obs_set2a = ["up","down","down","down","up","up","up","down","up","down"];
[bestPathSeq2,viterbi_prob2,viterbi_path2]=Viterbi_Algo(states2,start_p2,...
    trans_p2,emit_p2,obs_space2,obs_set2a)
%%
% Codes for Question 2b
obs_set2b1=  ["up","up","up","up","up","up","up","up"];
obs_set2b2=  ["down","up","down","up","down","up","down","up"];
obs_set2b3=  ["up","down","up","down","up","down","up","down"];
obs_set2b4=  ["up","up","down","up","down","down","down","up"];
obs_set2b5=  ["down","down","down","down","down","down","down","down"];
Forward_Prob2b1=Forward_Algo(states2,start_p2,trans_p2,emit_p2,obs_space2,obs_set2b1)
Forward_Prob2b2=Forward_Algo(states2,start_p2,trans_p2,emit_p2,obs_space2,obs_set2b2)
Forward_Prob2b3=Forward_Algo(states2,start_p2,trans_p2,emit_p2,obs_space2,obs_set2b3)
Forward_Prob2b4=Forward_Algo(states2,start_p2,trans_p2,emit_p2,obs_space2,obs_set2b4)
Forward_Prob2b5=Forward_Algo(states2,start_p2,trans_p2,emit_p2,obs_space2,obs_set2b5)

%%
% Codes for Question 2c1
d=100;
for a=0:d
p=a/d
b=a;c=a;
emit_p2c1 = [a/d 1-a/d;b/d 1-b/d;c/d 1-c/d];
Forward_Prob2c12=Forward_Algo(states2,start_p2,trans_p2,emit_p2c1,obs_space2,obs_set2b2)
Forward_Prob2c13=Forward_Algo(states2,start_p2,trans_p2,emit_p2c1,obs_space2,obs_set2b3)
Forward_Prob2c14=Forward_Algo(states2,start_p2,trans_p2,emit_p2c1,obs_space2,obs_set2b4)
end
%%
% Codes for Question 2c2
emit_p2c2 = [0.5 0.5;0.5 0.5;0.5 0.5];
prob=1/length(obs_space2)^length(obs_set2b1)
Forward_Prob2c21=Forward_Algo(states2,start_p2,trans_p2,emit_p2c2,obs_space2,obs_set2b1)
Forward_Prob2c22=Forward_Algo(states2,start_p2,trans_p2,emit_p2c2,obs_space2,obs_set2b2)
Forward_Prob2c23=Forward_Algo(states2,start_p2,trans_p2,emit_p2c2,obs_space2,obs_set2b3)
Forward_Prob2c24=Forward_Algo(states2,start_p2,trans_p2,emit_p2c2,obs_space2,obs_set2b4)
Forward_Prob2c25=Forward_Algo(states2,start_p2,trans_p2,emit_p2c2,obs_space2,obs_set2b5)




