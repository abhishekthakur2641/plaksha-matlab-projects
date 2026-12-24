clc
clear
format long

% Code for question Q3a1
states3a = ["normal","alternate", "direct"];
start_p3a = [0.8 0.1 0.1];
trans_p3a = [0.7 0.1 0.2;0.4 0.5 0.1; 0.2 0.3 0.5];
emit_p3a1 = [0.95 0.05;0.93 0.07; 0.9 0.1];
obs_space3a = ["up","down"];
obs_set3a11 = ["up","up","up","up","up","up","up","up"];
obs_set3a12 = ["up","up","up","up","up","up","up","down"];
obs_set3a13 = ["down","down","down","down","down","down","down","up"];
obs_set3a14 = ["down","down","down","down","down","down","down","down"];
Forward_Prob3a1=Forward_Algo(states3a,start_p3a,trans_p3a,emit_p3a1,obs_space3a,obs_set3a11)
Forward_Prob3a2=Forward_Algo(states3a,start_p3a,trans_p3a,emit_p3a1,obs_space3a,obs_set3a12)
Forward_Prob3a3=Forward_Algo(states3a,start_p3a,trans_p3a,emit_p3a1,obs_space3a,obs_set3a13)
Forward_Prob3a4=Forward_Algo(states3a,start_p3a,trans_p3a,emit_p3a1,obs_space3a,obs_set3a14)

% Code for question Q3a2
emit_p3a2 = [0.05 0.95;0.07 0.93; 0.1 0.9];
Forward_Prob3a5=Forward_Algo(states3a,start_p3a,trans_p3a,emit_p3a2,obs_space3a,obs_set3a11)
Forward_Prob3a6=Forward_Algo(states3a,start_p3a,trans_p3a,emit_p3a2,obs_space3a,obs_set3a12)
Forward_Prob3a7=Forward_Algo(states3a,start_p3a,trans_p3a,emit_p3a2,obs_space3a,obs_set3a13)
Forward_Prob3a8=Forward_Algo(states3a,start_p3a,trans_p3a,emit_p3a2,obs_space3a,obs_set3a14)