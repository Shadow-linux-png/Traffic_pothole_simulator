# 🚗 Urban Traffic Pothole Simulator

![Urban Traffic Banner](https://img.shields.io/badge/Urban%20Traffic-Pothole%20Simulator-blue?style=for-the-badge)
![MATLAB Compatible](https://img.shields.io/badge/MATLAB-R2014%20Compatible-orange?style=for-the-badge)
![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)

## 🌟 Overview

Urban Traffic Pothole Simulator is an innovative MATLAB-based application that simulates traffic flow and visualizes road anomalies (potholes) in urban environments. The system combines real-world data from Mapillary with advanced traffic simulation to help urban planners and transportation engineers understand the impact of road conditions on traffic flow.

## ✨ Key Features

- **🗺️ Interactive Map Visualization**: View city roads and detected potholes on an interactive map
- **🚦 Real-time Traffic Simulation**: Observe how vehicles slow down near road anomalies
- **🔍 Pothole Detection**: Integration with YOLOv8 model for pothole detection from Mapillary images
- **🌐 Online Data Fetching**: Retrieve real-world road condition data from Mapillary API
- **📊 Data Analysis**: Analyze the impact of potholes on traffic flow
- **🔄 MATLAB R2014 Compatibility**: Works with older MATLAB versions for broader accessibility

## 🚀 Getting Started

### Prerequisites

- MATLAB (R2014 or newer)
- Python 3.x (for Mapillary data fetching)
- Python packages: ultralytics, requests, numpy, python-dotenv

### Installation

1. Clone this repository:
   ```bash
   git clone https://github.com/Shadow-linux-png/Traffic_pothole_simulator.git
   ```

2. Set up your Mapillary API token:
   - Create a `.env` file in the project root
   - Add your Mapillary API token: `MAPILLARY_TOKEN=your_token_here`

3. Launch MATLAB and navigate to the project directory

4. Run the main script:
   ```matlab
   main
   ```

## 🖥️ Usage

1. **Select a City**: Choose from available cities in the dropdown menu
2. **Load Potholes**: Click "Load Potholes" to visualize existing pothole data
3. **Fetch Online Data**: Click "Fetch Online (Mapillary)" to retrieve fresh data
4. **Run Simulation**: Click "Run Simulation" to observe traffic flow around potholes

## 🔧 Technical Architecture

The system consists of several integrated components:

- **GUI Module**: User interface for interaction and visualization
- **Data Fetching Module**: Retrieves and processes Mapillary image data
- **Pothole Detection Module**: Uses YOLOv8 to identify potholes in images
- **Simulation Engine**: Models vehicle behavior around road anomalies
- **Visualization System**: Renders roads, vehicles, and potholes on the map

## 📊 Data Sources

- **Road Networks**: Simplified OSM-like road data (extensible to real OpenStreetMap)
- **Pothole Data**: Generated from Mapillary images using computer vision
- **Simulation Parameters**: Configurable vehicle count, speed, and behavior settings

## 🔮 Future Enhancements

- Integration with real-time traffic data APIs
- Enhanced machine learning models for more accurate pothole detection
- Support for additional cities and road types
- Traffic optimization recommendations based on simulation results
- Mobile app for crowdsourced pothole reporting

## 📄 License

This project is licensed under the MIT License - see the LICENSE.txt file for details.

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📞 Contact

For questions or feedback, please open an issue on GitHub.

---

<p align="center">
  <i>Driving innovation in urban traffic management and road maintenance</i>
</p>