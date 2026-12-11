clear; close all;
%% Read input
inp = readlines("input.txt");
%% Part 1 
seed = strsplit(inp(1),': ');
seed = char(seed(2));
pw_start = strsplit(inp(2),': ');
pw_start = str2double(pw_start(2));
pw_length = strsplit(inp(3),': ');
pw_length = str2double(pw_length(2));
N = numel(seed);
ext_string = seed;
i = 1;
while N < (pw_start + pw_length)
       ext_string = [ext_string, flip(ext_string(i:(2*i-1)))];
       N = N +i;
       i = i +1;
end
sol1 = ext_string(pw_start:(pw_start+pw_length-1));
fprintf('Part 1 Solution: %s \n', sol1);
%% Part 2
x_0 = numel(seed);
pw_start = pw_start + 1e14;
N = ceil(-.5 + sqrt(.25 + 2*(pw_start+pw_length-1-x_0)));
needed_chars = pw_start:(pw_start +pw_length-1); 
saved_chars = cell(1,N);
for i=flip(1:N)
    n = (i-1)*i/2;
    start_idx = x_0 + n +1;
    end_idx = start_idx + i -1;
    saved_chars{i} = needed_chars((needed_chars>= start_idx) & (needed_chars<=end_idx));
    overhang = needed_chars(needed_chars<start_idx);
    if ~isempty(saved_chars{i})
        added_idx = saved_chars{i} +1 -start_idx;
        next_chars = 2*i - added_idx;
    else
        next_chars = [];
    end
    needed_chars = unique([overhang, next_chars]);
end
keep_chars = seed;
keep_chars_idx = 1:numel(seed);
for i = 1:N
    n = x_0 + (i-1)*i/2;
    add_chars_idx = saved_chars{i}-n;
    curr_idx = saved_chars{i};
    if ~isempty(curr_idx)
        s_idx = 2*i - add_chars_idx(end);
        e_idx = 2*i - add_chars_idx(1);
        keep_chars = [keep_chars, flip(keep_chars(find(keep_chars_idx==s_idx):find(keep_chars_idx==e_idx)))];
        keep_chars_idx = [keep_chars_idx, saved_chars{i}];
    end
end
sol2 = keep_chars(find(keep_chars_idx==pw_start):find(keep_chars_idx==(pw_start +pw_length-1)));
fprintf('Part 2 Solution: %s \n', sol2);
