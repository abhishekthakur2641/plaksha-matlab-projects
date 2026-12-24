function [bestPathSeq,viterbi_prob,viterbi_path] = Viterbi_Algo(states,start_p,trans_p,emit_p,obs_space,obs_set)
    numObs_set=length(obs_set);
    for k = 1:numObs_set
        obs(k) = find(obs_space == obs_set(k));
    end
    % initialization
    numStates = length(states); 
    for i=1:numStates
        viterbi_prob(i,1) = start_p(i)*emit_p(i,obs(1)); 
        viterbi_path(i,1) = 0;
    end
    % computing Viterbi probabilitites and Viterbi path
    numObs = length(obs);
    for t=2:numObs
        for i=1:numStates
            EmTransVit=(emit_p(i,obs(t)))*(trans_p(:,i).*viterbi_prob(:,t-1));
            viterbi_prob(i,t) = max(EmTransVit);
            argmax = find(EmTransVit == max(EmTransVit));% argmax calculation
            viterbi_path(i,t) = argmax(1);
        end
    end
    argmax_state = find(viterbi_prob(:,numObs) == max(viterbi_prob(:,numObs)));
    bestPathSeq(numObs) = states(argmax_state); 
    % retracking best path using backtracking pointer viterbi_path
    for t=numObs:-1:2
        argmax_state = viterbi_path(argmax_state,t);
        bestPathSeq(t-1) = states(argmax_state);
    end
end