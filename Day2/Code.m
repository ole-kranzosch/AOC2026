clear; close all;
%% Read input
inp = readlines("input.txt");
prgrm = char(inp);
prgrm(prgrm=='r') = '1'; prgrm(prgrm=='o') = '2'; prgrm(prgrm=='y') = '3';
prgrm(prgrm=='g') = '4'; prgrm(prgrm=='b') = '5'; prgrm(prgrm=='v') = '6';
prgrm = prgrm - '0';
%% Part 1 
current_pos = 1;
dist = 0;
for i = 1:numel(prgrm)
    next_waypoint = prgrm(i);
    if current_pos < next_waypoint
        dist = dist + next_waypoint - current_pos;
    else
        dist = dist + next_waypoint - current_pos + 6;
    end
    current_pos = next_waypoint;
end
sol1 = dist;
fprintf('Part 1 Solution: %d \n', sol1);
%% Part 2
sol2 = numel(prgrm)*6 -5;
fprintf('Part 2 Solution: %d \n', sol2);
