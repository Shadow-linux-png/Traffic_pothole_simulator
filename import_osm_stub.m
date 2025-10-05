function roads = import_osm_stub(city)
% import_osm_stub - R2014 demo-friendly road importer
% If a real OSM file (city.osm) exists, this function can be extended to parse it.
% For compatibility with older MATLAB, this creates a demo road network.

fprintf('Importing OSM/Demo roads for %s...\n', city);
switch lower(city)
    case 'delhi'
        x = linspace(77.205,77.215,80)'; % longitude-like
        y = 28.61 + 0.0005*sin(linspace(0,6*pi,80))'; % latitude-like wobble
    case 'mumbai'
        x = linspace(72.8,72.82,80)';
        y = 18.94 + 0.0004*sin(linspace(0,4*pi,80))';
    otherwise
        x = linspace(0,100,80)';
        y = sin(x/10)';
end
roads = [x y];
end
