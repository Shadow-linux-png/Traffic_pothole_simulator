function fetch_and_plot(city, axHandle)
% fetch_and_plot - load pothole CSV for given city and plot on axes
% CSV expected at data/<city>_potholes.csv with columns: lon,lat

csvfile = fullfile('data',[city '_potholes.csv']);
if ~exist(csvfile,'file')
    warning('Pothole CSV not found: %s', csvfile);
    % show demo road only
    roads = import_osm_stub(city);
    axes(axHandle);
    plot(roads(:,1), roads(:,2),'k-','LineWidth',2);
    title(sprintf('Map (%s) - No pothole data', city));
    return;
end

% Check if file has data beyond header
fid = fopen(csvfile, 'r');
header = fgetl(fid);
firstDataLine = fgetl(fid);
fclose(fid);

if isempty(firstDataLine) || firstDataLine == -1
    % File only has header or is empty
    warning('Pothole CSV has no data: %s', csvfile);
    roads = import_osm_stub(city);
    axes(axHandle);
    plot(roads(:,1), roads(:,2),'k-','LineWidth',2);
    title(sprintf('Map (%s) - No pothole data', city));
    return;
end

% File has data, proceed with reading
data = csvread(csvfile,1,0); % skip header
lon = data(:,1);
lat = data(:,2);

roads = import_osm_stub(city);
axes(axHandle);
cla(axHandle);
plot(roads(:,1), roads(:,2),'k-','LineWidth',2); hold on;
scatter(lon,lat,80,'r','filled');
title(sprintf('Map (%s) with Detected Anomalies', city));
legend('Road','Anomalies');
hold off;
end
