function [Tot_prob] = Forward_Algo(states,start_p,trans_p,emit_p,obs_space,obs_set)
    numObs_set=length(obs_set);
    for k = 1:numObs_set
        obs(k) = find(obs_space == obs_set(k));
    end
    % initialization
    numStates = length(states); 
    for i=1:numStates
        Forward(1,i) = start_p(i)*emit_p(i,obs(1)); 
    end
    % recursion 
    numObs = length(obs);
    for t=2:numObs
        for i=1:numStates
            Forward(t,i)=0;
          for j=1:numStates
             Forward(t,i)=Forward(t,i)+Forward(t-1,j)*trans_p(j,i)*emit_p(i,obs(t));
          end 
        end
    end
    Tot_prob=sum(Forward(end,:));
end