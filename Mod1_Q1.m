% Initialize code, set starting parameters (grid length, start position).
clear; close all; clc
grid_length = 60;                           
start_pos = 10;                              
curr_pos = start_pos;
end_pos = grid_length;
num_hops = 0;
% Plot circle with radius 10 units with centre at origin.
r=10;                           
theta = 0:pi/180:2*pi;
hold on;
xc = r * cos(theta);
yc = r * sin(theta);
h = plot(xc,yc,'k','linewidth',2);
% Hide axis and set graph limits.
axis off
xlim ([-12.5,12.5])
ylim ([-10,12])
title('I am a mad hopping KANGAROO','FontSize',16)
% Indexing the individual positions around circular track.
i = 1;r1=11;
for theta_1 = 2*pi/grid_length: 2*pi/grid_length: 2*pi
y1 = -r1 * cos(theta_1);
x1 = r1 * sin(theta_1)-0.5;
text(x1,y1,num2str(i),'color',"k");
i=i+1;
end
% Tipsy's hops until he reaches back to the starting position.
while curr_pos ~= end_pos
    [num_hops,curr_pos]=Tipsy_Hops(grid_length,num_hops,curr_pos);
        % display Starting Position and Total Steps on Graph on completion
        if curr_pos == end_pos
            text(-3,1,strcat('Starting Position: ',num2str(start_pos)),'color',"k");
            text(-2,-1,strcat('Total Hops: ',num2str(num_hops)),'color',"k");
        end
    % Plot current position on track with '.' marker.
    theta_2 = 2*pi/grid_length*curr_pos;
    y2 = -r * cos(theta_2);    
    x2 = r * sin(theta_2);
    plot(x2,y2,'.','MarkerSize',30)
    % Plot arrow to indicate current position.
    plot([x2*8/9 x2*7/9],[y2*8/9 y2*7/9],'color',[0 0 0])
    % Storing the plot image into the frame. Store frame in variable POS.
    pause(0.1);
    POS = getframe();
    plot([x2/9*8 x2/9*7],[y2/9*8 y2/9*7],'color','#f0f0f0', 'LineWidth', 3)
end
% Play movie of frames stored in variable POS.
movie(POS)