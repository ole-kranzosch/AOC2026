clear; close all;
%% Read input
inp = readlines("input.txt");
%% Part 1
IDs = str2double(inp);
[B,BG,~] = groupcounts(IDs);
[~, idx] = maxk(B,3);
sol1 = prod(BG(idx));
fprintf('Part 1 Solution: %d \n', sol1);
%% Part 2
[~, idx] = mink(B,3);
sol2 = prod(BG(idx));
fprintf('Part 2 Solution: %d \n', sol2);
