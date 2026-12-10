clear; close all;
%% Read input
inp = readlines("input.txt");
%% Part 1
connectivity.ID = [];
connectivity.conn_Ids = {};
for i = 1:numel(inp)
    instr = (inp(i));
    instr = strsplit(instr,'-');
    ID = str2double(instr(1));
    conn_Ids = str2double(strsplit(instr(2),','));
    if any(connectivity.ID == ID)
        connectivity.conn_Ids{connectivity.ID == ID} = unique([conn_Ids, connectivity.conn_Ids{connectivity.ID == ID}]);
    else
        connectivity.ID(end+1) = ID;
        connectivity.conn_Ids{end+1} = conn_Ids;
    end
    for k = 1:numel(conn_Ids)
        ID_1 = conn_Ids(k);
        if any(connectivity.ID == ID_1)
            connectivity.conn_Ids{connectivity.ID == ID_1} = unique([ID, connectivity.conn_Ids{connectivity.ID == ID_1}]);
        else
            connectivity.ID(end+1) = ID_1;
            connectivity.conn_Ids{end+1} = ID;
        end
    end
end
connectivity.no_conn = cellfun(@(x) numel(x), connectivity.conn_Ids);
N = numel(connectivity.ID);
n_layers = (sqrt(N)-1)/2;
layers = cell(1,n_layers);
outer_Ids = [];
for i = 1:n_layers
    if i == 1
        add_ids = connectivity.ID(connectivity.no_conn == 2 | connectivity.no_conn == 3);
        layers{i} = add_ids;
        outer_Ids = add_ids;
        
    else
        prev_layer = layers{i-1};
        add_ids = [];
        for k = 1:numel(prev_layer)
            add_ids = unique([add_ids, connectivity.conn_Ids{connectivity.ID==prev_layer(k)}]);
        end
        if i == 2
            layers{i} = setdiff(add_ids, prev_layer);
        else
            layers{i} = setdiff(add_ids, [prev_layer,layers{i-2}]);
        end
        outer_Ids = unique([outer_Ids, add_ids]);
    end
end
sol1 = setdiff(connectivity.ID,outer_Ids);
fprintf('Part 1 Solution: %d \n', sol1);

%% Part 2
coords = [47 30; 29 59; 56 35];
coords_norm = coords;
coords_norm(:,1) = coords_norm(:,1) -coords(1,1);
coords_norm(:,2) = coords_norm(:,2) -coords(1,2);
L = sqrt(N);
x = 0:(L-1); y = 0:(L-1);
[X, Y] = meshgrid(x,y);
start_ID = connectivity.ID(connectivity.no_conn == 2);
start_ID = start_ID(1);
ID_grid = zeros(size(X));
ID_grid(1,1) = start_ID;
ID_grid(1,2) = connectivity.conn_Ids{connectivity.ID==start_ID}(1);
ID_grid(n_layers+1, n_layers+1) = sol1;
printed_IDs = [ID_grid(1,1:2), sol1];
for i=1:numel(layers)
    layer_IDs = layers{i};
    if i == 1
        for k = 3:(numel(layer_IDs))
            if k<=L
                col = k;
                row = 1;
                prev_col = k-1;
                prev_row = 1;
            elseif k<2*L
                col = L;
                row = k-L+1;
                prev_col = L;
                prev_row = k-L;
            elseif k<(3*L-1)
                col = L - (k-(2*L-1));
                row = L;
                prev_col = col + 1;
                prev_row = L;
            else
                col = 1;
                row = L - (k-(3*L-2));
                prev_col = 1;
                prev_row = row +1;
            end
            connected_IDs = connectivity.conn_Ids{connectivity.ID == ID_grid(prev_row,prev_col)};
            IDs_in_layer = intersect(connected_IDs, layer_IDs);
            next_ID = setdiff(IDs_in_layer,printed_IDs);
            ID_grid(row,col) = next_ID;
            printed_IDs = [printed_IDs, next_ID]; %#ok<AGROW>
        end
    else
        ID_1 = intersect(intersect(connectivity.conn_Ids{connectivity.ID == ID_grid(i-1,i)}, ...
            connectivity.conn_Ids{connectivity.ID == ID_grid(i,i-1)}), layer_IDs);
        ID_2 = intersect(intersect(connectivity.conn_Ids{connectivity.ID == ID_grid(i-1,i+1)}, ...
            connectivity.conn_Ids{connectivity.ID == ID_1}), layer_IDs);
        ID_grid(i,i) = ID_1;
        ID_grid(i,i+1) = ID_2;
        printed_IDs = [printed_IDs, ID_1, ID_2]; %#ok<AGROW>
        for k = 3:(numel(layer_IDs))
            if k<=(L-2*(i-1))
                col = k+i-1;
                row = i;
                prev_col = col-1;
                prev_row = i;
            elseif k<2*(L-2*(i-1))
                col = L-i+1;
                row = k-(L-2*(i-1))+i;
                prev_col = col;
                prev_row = row-1;
            elseif k<(3*(L-2*(i-1))-1)
                col = L-i+1-(k-(2*(L-2*(i-1))-1));
                row = L-i+1;
                prev_col = col + 1;
                prev_row = row;
            else
                col = i;
                row = L-i+1-(k-(3*(L-2*(i-1))-2));
                prev_col = col;
                prev_row = row +1;
            end
            connected_IDs = connectivity.conn_Ids{connectivity.ID == ID_grid(prev_row,prev_col)};
            IDs_in_layer = intersect(connected_IDs, layer_IDs);
            next_ID = setdiff(IDs_in_layer,printed_IDs);
            ID_grid(row,col) = next_ID;
            printed_IDs = [printed_IDs, next_ID]; %#ok<AGROW>
        end
    end
end
ID_1_coords = [X(ID_grid==1), Y(ID_grid==1)];
X = X - ID_1_coords(1);
Y = Y - ID_1_coords(2);
ID_2026_coords = [X(ID_grid==2026),Y(ID_grid==2026)];
ID_2_coords = [X(ID_grid==2), Y(ID_grid==2)];
while true
    if all(coords_norm(2,:) == ID_2_coords)
        break
    else
        ID_2026_coords = [-ID_2026_coords(2), ID_2026_coords(1)];
        ID_2_coords = [-ID_2_coords(2), ID_2_coords(1)];
    end
end
sol2 = [ID_2026_coords(1)+coords(1,1),ID_2026_coords(2)+coords(1,2)];
fprintf('Part 2 Solution: %d,%d  \n', sol2(1), sol2(2));
