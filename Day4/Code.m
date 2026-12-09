clear; close all;
%% Read input
inp = readlines("input.txt");
codes = inp;
%% Part 1
ad_instr = zeros(size(codes));
for i=1:numel(codes)
    cde = char(codes(i));
    idx_color = find(cde~='?');
    colors = unique(cde(idx_color));
    N = numel(colors);
    if N==1 || N==0
        ad_instr(i) = 1;
    else
        for k = N:numel(cde)
            if k == N
            P = perms(colors);
            for j=1:size(P,1)
                instruction = repmat(P(j,:),1,ceil(numel(cde)/N));
                instruction = instruction(1:numel(cde));
                if check_instruction(cde, instruction)
                    ad_instr(i) = k;
                    break
                end
            end

            if ad_instr(i) ~=0
                break
            end

            else    
                add_color = colors;
                for adds = 1:(k-N)
                    cell_colors = cell(1,adds);
                    cell_colors(:) = {colors};
                    comb = table2array(combinations(cell_colors{:}));
                    for n = 1:size(comb,1)
                        add_color(N+1:N+adds) = comb(n,:);
                        P = perms(add_color);
                        for j=1:size(P,1)
                            instruction = repmat(P(j,:),1,ceil(numel(cde)/numel(P(j,:))));
                            instruction = instruction(1:numel(cde));
                            if check_instruction(cde, instruction)
                                ad_instr(i) = numel(add_color);
                                break
                            end
                        end
                        if ad_instr(i) ~=0
                            break
                        end
                    end
                    if ad_instr(i) ~=0
                        break
                    end
                end
                if ad_instr(i) ~=0
                    break
                end
            end
            if ad_instr(i) ~=0
                break
            end
        end
    end
end
sol1 = sum(ad_instr,'all');
fprintf('Part 1 Solution: %d \n', sol1);
%% Part 2
code_long = char(join(codes,''));
while true
    current_instr = code_long(1);
    new_instr = get_instr(code_long, current_instr);
    if strcmp(new_instr, code_long)
        break
    end
    code_long = new_instr;
end
sol2 = numel(new_instr);
fprintf('Part 2 Solution: %d \n', sol2);

%% Helper functions
function is_legal = check_instruction(barcode, instruction)
    for i=1:numel(barcode)
        if ~(barcode(i) == '?' || (barcode(i) == instruction(i)))
            is_legal = false;
            break
        end
        is_legal = true;
    end
end

function new_instr = get_instr(code_long, current_instr)
pos = 1;
for i = 2:numel(code_long)
    current_char = code_long(i);
    if (current_instr(pos) == '?') || (current_instr(pos) == code_long(i))
        current_instr(pos) = current_char;
        pos = pos +1;
        if pos > numel(current_instr)
            pos = 1;
        end
    elseif current_char == '?'
        pos = pos +1;
        if pos > numel(current_instr)
            pos = 1;
        end
    else
        current_instr = code_long(1:i);
        pos = 1;
    end
end
    new_instr = current_instr;
end