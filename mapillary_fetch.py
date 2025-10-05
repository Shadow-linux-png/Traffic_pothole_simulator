# mapillary_fetch.py - optional helper to fetch Mapillary images and run YOLO detection
# Requires: ultralytics (YOLOv8) + requests + numpy
# Set environment variable MAPILLARY_TOKEN for the Mapillary API token.
import os, requests, csv, sys
from ultralytics import YOLO
from dotenv import load_dotenv
load_dotenv()
TOKEN = os.getenv('MAPILLARY_TOKEN')
if TOKEN is None:
    print('MAPILLARY_TOKEN not set in environment. Exiting.')
    sys.exit(1)
model = YOLO('pothole_detector.pt') if os.path.exists('pothole_detector.pt') else None
def fetch_and_detect(city, bbox, outcsv):
    headers = {'Authorization': f'OAuth {TOKEN}'}
    url = f'https://graph.mapillary.com/images?fields=id,thumb_1024_url,geometry&bbox={bbox}&limit=30'
    r = requests.get(url, headers=headers, timeout=20)
    data = r.json().get('data', [])
    rows = []
    for img in data:
        img_url = img.get('thumb_1024_url')
        geom = img.get('geometry')
        if img_url and geom:
            lon, lat = geom['coordinates']
            # download small thumbnail
            try:
                resp = requests.get(img_url, timeout=15)
                fname = f"{city}_{img['id']}.jpg"
                with open(fname,'wb') as f:
                    f.write(resp.content)
                if model:
                    res = model(fname)
                    if res and res[0].boxes and len(res[0].boxes)>0:
                        rows.append([lon, lat])
            except Exception as e:
                print('Download/Detect error:', e)
    # write CSV
    os.makedirs('data', exist_ok=True)
    with open(outcsv,'w',newline='') as f:
        writer = csv.writer(f)
        writer.writerow(['lon','lat'])
        writer.writerows(rows)
    print('Saved', outcsv)
if __name__ == '__main__':
    # simple bboxes (Delhi, Mumbai) - tune these for better coverage
    fetch_and_detect('delhi','77.12,28.52,77.25,28.70','data/delhi_potholes.csv')
    fetch_and_detect('mumbai','72.79,18.91,72.95,19.07','data/mumbai_potholes.csv')
