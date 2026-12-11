clear; close all;
%% Read input
inp = readlines("input.txt");
%% Part 1
N_instr = numel(inp);
locations = strings(N_instr,1);
instructions = strings(N_instr,1);
for i=1:N_instr
    instr = inp(i);
    instr = strsplit(instr, ' is ');
    locations(i) = instr(1);
    instructions(i) = instr(2);
end
x = unique(locations);
N = numel(x);
A = zeros(2*N);
b = zeros(2*N,1);
for i = 1:numel(x)
    ID = x(i);
    ID_instr = instructions(locations == ID);
    for k = 1:numel(ID_instr)
        curr_instr = char(ID_instr(k));
        if strcmp(curr_instr(1),"a")
            loc = curr_instr(4:end);
            c_idx = find(loc==',');
            loc1 = str2double(string(loc(1:c_idx-1)));
            loc2 = str2double(string(loc(c_idx+1:end)));
            A(2*i-1,2*i-1) = 1;
            A(2*i,2*i) = 1;
            b(2*i-1) = loc1;
            b(2*i) = loc2;
            break
        elseif strcmp(curr_instr(1),"b")
            loc = curr_instr(9:end);
            c_idx = strfind(loc,' and ');
            X = loc(1:c_idx-1);
            X_id = find(x==X);
            Y = loc(c_idx+5:end);
            Y_id = find(x==Y);
            A(2*i-1,2*i-1) = 1;
            A(2*i,2*i) = 1;
            A(2*i-1,2*X_id-1) = -.5;
            A(2*i-1,2*Y_id-1) = -.5;
            A(2*i,2*X_id) = -.5;
            A(2*i,2*Y_id) = -.5;
            
        else
            idx = strfind(curr_instr,' from ');
            loc = curr_instr(1:idx);
            X = curr_instr(idx+6:end);
            X_id = find(x==X);
            c_idx = find(loc==',');
            loc1 = str2double(string(loc(1:c_idx-1)));
            loc2 = str2double(string(loc(c_idx+1:end)));

            A(2*i-1,2*i-1) = 1;
            A(2*i,2*i) = 1;
            A(2*i-1,2*X_id-1) = -1;
            A(2*i,2*X_id) = -1;
            b(2*i-1) = loc1;
            b(2*i) = loc2;

        end
    end
end
Z = A\b;
s_idx = find(x=="SHOVEL");
sol1 = Z(2*s_idx-1:2*s_idx);
fprintf('Part 1 Solution: %d,%d \n', sol1(1), sol1(2));
%% Part 2
related_IDs = ["X"];
checked_IDs = [];
ID_relevant = cell(1, N_instr);
for i = 1:numel(inp)
    instr = inp(i);
    instr = strsplit(instr, ' is ');
    main_ID = instr(1);
    follow_instr = char(instr(2));
    if strcmp(follow_instr(1),"a")
        ID_relevant{i} = main_ID;
    elseif strcmp(follow_instr(1),"b")
        loc = follow_instr(9:end);
        c_idx = strfind(loc,' and ');
        X = loc(1:c_idx-1);
        Y = loc(c_idx+5:end);
        ID_relevant{i} = [main_ID, string(X), string(Y)];
    else
        idx = strfind(follow_instr,' from ');
        X = follow_instr(idx+6:end);
        ID_relevant{i} = [main_ID, string(X)];
    end
end
ID_arr = [];
for i=1:numel(ID_relevant)
    ID_arr = unique([ID_arr, ID_relevant{i}]);
end
N = numel(ID_arr);
M = numel(inp);
A = zeros(2*M,2*N);
b = zeros(2*M,1);
for i = 1:numel(inp)
    instr = inp(i);
    instr = strsplit(instr, ' is ');
    ID = instr(1);
    ID_instr = instr(2);
    dof = find(ID_arr==ID);
    curr_instr = char(ID_instr);
    if strcmp(curr_instr(1),"a")
        loc = curr_instr(4:end);
        c_idx = find(loc==',');
        loc1 = str2double(string(loc(1:c_idx-1)));
        loc2 = str2double(string(loc(c_idx+1:end)));
        A(2*i-1,2*dof-1) = 1;
        A(2*i,2*dof) = 1;
        b(2*i-1) = loc1;
        b(2*i) = loc2;
    elseif strcmp(curr_instr(1),"b")
        loc = curr_instr(9:end);
        c_idx = strfind(loc,' and ');
        X = loc(1:c_idx-1);
        X_id = find(ID_arr==X);
        Y = loc(c_idx+5:end);
        Y_id = find(ID_arr==Y);
        A(2*i-1,2*dof-1) = 1;
        A(2*i,2*dof) = 1;
        A(2*i-1,2*X_id-1) = -.5;
        A(2*i-1,2*Y_id-1) = -.5;
        A(2*i,2*X_id) = -.5;
        A(2*i,2*Y_id) = -.5;

    else
        idx = strfind(curr_instr,' from ');
        loc = curr_instr(1:idx);
        X = curr_instr(idx+6:end);
        X_id = find(ID_arr==X);
        c_idx = find(loc==',');
        loc1 = str2double(string(loc(1:c_idx-1)));
        loc2 = str2double(string(loc(c_idx+1:end)));

        A(2*i-1,2*dof-1) = 1;
        A(2*i,2*dof) = 1;
        A(2*i-1,2*X_id-1) = -1;
        A(2*i,2*X_id) = -1;
        b(2*i-1) = loc1;
        b(2*i) = loc2;

    end
end
X_idx = find(ID_arr=="X");
Z = A\b;
sol2 = round(Z(2*X_idx-1:2*X_idx,1));
fprintf('Part 2 Solution: %d,%d \n', sol2(1), sol2(2));
