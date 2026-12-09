clear; close all;
%% Read input
inp = char(readlines("input.txt"));
buttons = inp(2:end-1);
buttons = strsplit(buttons,"] [");
%% Part 1 
cell_inp = cell(1,3);
cell_inp(:) = {1:numel(buttons)};
comb = combinations(cell_inp{:});
nmbrs = zeros(size(comb,1),1);
for i = 1:size(comb,1)
    presses = table2array(comb(i,:));
    num = '0';
    for k=1:numel(presses)
        button = buttons{presses(k)};
        num = press_button(num, button);
    end
    nmbrs(i) = str2double(num);
end
sol1 = sum(unique(nmbrs));
fprintf('Part 1 Solution: %d \n', sol1);

%% Part 2
reachable_nmbrs.instr = {};
reachable_nmbrs.nmbr = [];
old_num = '0';
for i = 1:numel(buttons)
    button = buttons{i};
    new_num = press_button(old_num, button);
    if ~any(reachable_nmbrs.nmbr == str2double(new_num)) && new_num ~= '0'
        instr = find(ismember(buttons, button));
        reachable_nmbrs.instr{end+1} = instr;
        reachable_nmbrs.nmbr(end+1) = str2double(new_num);
    end
end
for k = 1:100
    N = numel(reachable_nmbrs.nmbr);
    instructions = reachable_nmbrs.instr;
    numbers = reachable_nmbrs.nmbr;
    for i = 1:N
        old_instr = instructions{i};
        old_num = char(string(numbers(i)));
        for b = 1:numel(buttons)
            button = buttons{b};
            new_num = press_button(old_num, button);
            if numel(new_num) > 4
                new_num = old_num;
            end
            if ~any(reachable_nmbrs.nmbr == str2double(new_num)) && ~(strcmp(new_num,'0'))
                instr = [old_instr, find(ismember(buttons, button))];
                reachable_nmbrs.instr{end+1} = instr;
                reachable_nmbrs.nmbr(end+1) = str2double(new_num);
            end
        end
    end
    if numel(numbers) == numel(reachable_nmbrs.nmbr)
        break
    end
end
sol2 = sum(reachable_nmbrs.nmbr);
fprintf('Part 2 Solution: %d \n', sol2);

%% Helper functions
function num = press_button(num, button)
if isscalar(button)
    if num == '0'
        num = button;
    else
        num(end+1)=button;
    end
elseif button(1) == '*'
    num = char(string(str2double(num)*str2double(button(2))));
elseif button(1) == '/'
    num = char(string(floor(str2double(num)/str2double(button(2)))));
elseif button(2) == '-'
    num(num==button(1)) = button(end);
elseif button(1) == 'o'
    num = dec2base(str2double(num),8);
elseif button(1) == 'b'
    if isscalar(num)
        num = '0';
    else
        num = num(1:end-1);
    end
else
    error('invalid button')
end
end