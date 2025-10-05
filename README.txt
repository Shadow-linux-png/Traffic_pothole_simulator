UrbanTraffic - MATLAB R2014 Compatible Starter Pack
--------------------------------------------------
Contents:
- main.m                  : Entry point. Launches GUI.
- gui.m                   : Programmatic MATLAB GUI (uicontrols) for selecting city, fetching anomalies, running simulation.
- import_osm_stub.m       : Dummy OSM import function (R2014 demo-friendly). Replace with real OSM import if available.
- fetch_and_plot.m        : Helper: loads potholes CSV and overlays on map axes.
- simulate.m              : Simple simulation: spawns vehicles and slows them near anomalies.
- mapillary_fetch.py      : Optional Python script to fetch Mapillary images and run YOLO detection (requires Python & YOLO).
- data/delhi_potholes.csv : Sample CSV (lon,lat) for Delhi.
- data/mumbai_potholes.csv: Sample CSV (lon,lat) for Mumbai.
- LICENSE.txt             : MIT License (recommended for GitHub).

Quick start (one-time steps):
1) If using Python-based Mapillary fetch, set MAPILLARY_TOKEN in environment and run the python script:
    python mapillary_fetch.py
   This will create data/delhi_potholes.csv and data/mumbai_potholes.csv (if detections found).
2) Open MATLAB (R2014) and ensure current folder is the project folder (where main.m resides).
3) In MATLAB command window run:
    main
4) In the GUI: select city (Delhi/Mumbai), click 'Load Potholes' to display overlay, then 'Run Simulation' to visualize vehicles.

Notes:
- This starter pack is designed for MATLAB R2014 (no App Designer). GUI is built using uicontrols (compatible).
- import_osm_stub.m is a simple placeholder that creates demo roads. If you have real delhi.osm / mumbai.osm and newer MATLAB, replace functionality.
- simulate.m is a lightweight demo: vehicles are simple moving points that slow down near anomalies.
- For advanced integration (Driving Scenario Designer, RoadRunner) upgrade MATLAB to R2018+ and adapt scripts.
