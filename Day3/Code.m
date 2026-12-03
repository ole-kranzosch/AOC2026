clear; close all;
%% Read input
inp = readlines("input.txt");
map = char(inp);
map(map=='.') = '0'; map(map=='#') = '1'; 
map = map - '0';
%% Part 1 
squares = 0;
for i = 2:size(map,1)
    ker = zeros(i,i);
    ker(1,1) = 1; ker(i,1) = 1; ker(1,i) = 1; ker(i,i) = 1;
    conv_map = conv2(map,ker,"valid");
    squares = squares + sum(conv_map==4,"all");
end
sol1 = squares;
fprintf('Part 1 Solution: %d \n', sol1);
%% Part 2
squares_rot = 0;
for i = 2:size(map,1)
    for k=2:(i-1)
        ker = zeros(i,i);
        ker(1,k) = 1; ker(k,i) = 1; ker(i,i-k+1) = 1; ker(i-k+1,1) = 1;
        conv_map = conv2(map,ker,"valid");
        squares_rot = squares_rot + sum(conv_map==4,"all");
    end
end
sol2 = squares + squares_rot;
fprintf('Part 2 Solution: %d \n', sol2);
