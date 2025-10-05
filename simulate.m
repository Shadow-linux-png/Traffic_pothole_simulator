function simulate(city, axHandle)
% simulate - simple vehicle simulation (points moving along demo roads)
% Vehicles slow down near anomalies loaded from data/<city>_potholes.csv

roads = import_osm_stub(city);
nVehicles = 30;
% Initialize random vehicle positions along road index and offsets
idx = randi(size(roads,1), nVehicles,1);
positions = roads(idx,:);
speeds = 0.0005 + 0.0005*rand(nVehicles,1); % degrees per simulation step (demo scale)

% Load anomalies if present
csvfile = fullfile('data',[city '_potholes.csv']);
anomalies = [];
if exist(csvfile,'file')
    % Check if file has data beyond header
    fid = fopen(csvfile, 'r');
    header = fgetl(fid);
    firstDataLine = fgetl(fid);
    fclose(fid);
    
    if ~isempty(firstDataLine) && firstDataLine ~= -1
        % File has data, proceed with reading
        anomalies = csvread(csvfile,1,0);
    else
        fprintf('Warning: Pothole CSV has no data: %s\n', csvfile);
    end
end

% Run simple animation
axes(axHandle);
cla(axHandle);
plot(roads(:,1), roads(:,2),'k-','LineWidth',2); hold on;
if ~isempty(anomalies)
    scatter(anomalies(:,1),anomalies(:,2),80,'r','filled');
end
h = scatter(positions(:,1),positions(:,2),40,'b','filled');
title(sprintf('Simulation (%s) - vehicles slow near anomalies', city));
drawnow;

for t=1:300
    % advance positions along road: simple index shift
    idx = idx + 1;
    idx(idx>size(roads,1)) = 1;
    positions = roads(idx,:) + 0.0001*randn(size(positions)); % small noise
    % speed reduction near anomalies
    if ~isempty(anomalies)
        for v=1:nVehicles
            d = sqrt((positions(v,1)-anomalies(:,1)).^2 + (positions(v,2)-anomalies(:,2)).^2);
            if any(d < 0.0006) % proximity threshold (degrees)
                speeds(v) = max(speeds(v)*0.6, 0.0001); % slow down
            else
                speeds(v) = speeds(v) + 0.00001*(0.5-rand); % slight variation
                speeds(v) = min(speeds(v), 0.001);
            end
        end
    end
    % update positions by moving to next index based on speed (approx)
    stepShift = max(1, round(speeds*10));
    idx = idx + stepShift;
    idx(idx>size(roads,1)) = mod(idx(idx>size(roads,1)), size(roads,1));
    positions = roads(idx,:) + 0.00005*randn(size(positions));
    set(h,'XData',positions(:,1),'YData',positions(:,2));
    drawnow;
    pause(0.02);
end
hold off;
end
