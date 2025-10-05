function gui()
% GUI for UrbanTraffic (R2014 compatible)
% Creates a simple window with dropdown for city, buttons to load potholes and run simulation,
% and an axes to show map + anomalies.

fig = figure('Name','UrbanTraffic - Map & Anomalies','NumberTitle','off','Position',[200 200 900 600]);

% Axes for map - Create axes BEFORE using it in callbacks
ax = axes('Parent',fig,'Units','pixels','Position',[50 60 800 460]);
title(ax,'Map / Road - Anomalies Overlay');
xlabel(ax,'Longitude (or X)');
ylabel(ax,'Latitude (or Y)');
grid(ax,'on');

% City dropdown
uicontrol('Style','text','Position',[20 550 100 20],'String','Select City:');
cityPopup = uicontrol('Style','popupmenu','String',{'Delhi','Mumbai'},'Position',[120 550 120 25]);

% Load Potholes button
loadBtn = uicontrol('Style','pushbutton','String','Load Potholes','Position',[260 550 120 30],...
    'Callback',@(s,e) onLoadPotholes(cityPopup,ax));

% Run Python Fetch button (optional)
fetchBtn = uicontrol('Style','pushbutton','String','Fetch Online (Mapillary)','Position',[400 550 180 30],...
    'Callback',@(s,e) onFetchMapillary());

% Run Simulation button
runBtn = uicontrol('Style','pushbutton','String','Run Simulation','Position',[600 550 120 30],...
    'Callback',@(s,e) onRunSimulation(cityPopup,ax));

% Nested callbacks
function onLoadPotholes(cityPopup, axHandle)
    val = get(cityPopup,'Value');
    cities = get(cityPopup,'String');
    city = lower(cities{val});
    fprintf('Loading potholes for %s...\n', city);
    try
        fetch_and_plot(city, axHandle);
    catch ME
        fprintf('Error loading potholes: %s\n', ME.message);
    end
end

function onFetchMapillary()
    msgbox('This will call Python mapillary_fetch.py (if available). Make sure Python and dependencies are installed.','Info');
    % Run Python script (adjust python path if needed)
    pythonExe = 'python'; % or full path to python exe
    cmd = sprintf('%s mapillary_fetch.py', pythonExe);
    fprintf('Running: %s\n', cmd);
    status = system(cmd);
    if status == 0
        msgbox('Mapillary fetch script completed. Pothole CSVs should be in data/ folder.','Success');
    else
        msgbox('Mapillary fetch failed. Check Python script and network/token.','Error');
    end
end

function onRunSimulation(cityPopup, axHandle)
    val = get(cityPopup,'Value');
    cities = get(cityPopup,'String');
    city = lower(cities{val});
    fprintf('Running simulation for %s...\n', city);
    try
        simulate(city, axHandle);
    catch ME
        fprintf('Simulation error: %s\n', ME.message);
    end
end
end
