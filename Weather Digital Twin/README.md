
![Header](https://capsule-render.vercel.app/api?type=waving&color=0:00D2DF,50:008B9C,100:004D70&height=240&section=header&text=Weather%20Digital%20Twin&fontSize=42&fontColor=FFFFFF&fontAlignY=35&desc=Copenhagen%20Airport%20%7C%20Denmark&descSize=18&descAlignY=58)

<div align="center">

# 🌍 Weather Digital Twin

### Copenhagen Airport | Denmark 🇩🇰

**Connecting the physical weather environment with its digital counterpart.**

![Digital Twin](https://img.shields.io/badge/Digital%20Twin-6A0DAD?style=for-the-badge)
![Databricks](https://img.shields.io/badge/Databricks-FF3621?style=for-the-badge&logo=databricks&logoColor=white)
![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-00758F?style=for-the-badge)
![Apache Spark](https://img.shields.io/badge/Apache%20Spark-E25A1C?style=for-the-badge&logo=apachespark&logoColor=white)
![Delta Lake](https://img.shields.io/badge/Delta%20Lake-00ADD8?style=for-the-badge)
![DMI](https://img.shields.io/badge/DMI-Open%20Data-005B96?style=for-the-badge)

![Status](https://img.shields.io/badge/Project%20Status-In%20Development-orange?style=flat-square)
![Dashboard](https://img.shields.io/badge/Dashboard-Published-brightgreen?style=flat-square)

</div>

---

## 🌦️ Project Overview

This project aims to develop a **Weather Digital Twin** prototype of the atmospheric environment at Copenhagen Airport (Kastrup), Denmark.

The goal is to connect real meteorological observations with a dynamic digital representation that supports weather monitoring, predictive modelling, and simulation.

The project combines meteorological science, data engineering, data analytics, and machine learning within the Databricks environment.

Rather than focusing only on historical weather analysis, this project explores how a **Digital Twin** can represent and monitor a changing physical environment.

---

## 🎯 Project Objectives

- 🌍 Develop a digital representation of the physical weather environment.
- 📡 Synchronize the digital model with near-real-time meteorological observations.
- 📊 Monitor and visualize changes in atmospheric conditions.
- 🧠 Explore predictive weather modelling.
- 🔬 Simulate weather-related what-if scenarios.
- ✈️ Explore applications in aviation weather monitoring and decision support.

---

## 🏗️ Digital Twin Architecture

![Weather Digital Twin Architecture](./weather-digital-twin-architecture.svg)

## 🌡️ Meteorological Parameters

The planned Digital Twin will incorporate multiple atmospheric parameters.

| Parameter | Unit | Status |
|---|---|---|
| 🌡️ Air temperature | °C | 🟢 Bronze, Silver, Gold and dashboard completed |
| 🌬️ Wind speed | m/s | Planned |
| 🧭 Wind direction | Degrees | Planned |
| 💧 Relative humidity | % | Planned |
| 🌫️ Atmospheric pressure | hPa | Planned |
| 🌧️ Precipitation | mm | Planned |
| 👁️ Visibility | m | Planned |

---

## 🏛️ Medallion Architecture

The project uses a three-layer data architecture to support the Weather Digital Twin.

### 🥉 Bronze — Raw Data

![Bronze](https://img.shields.io/badge/Bronze-Raw%20Data-CD7F32?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Completed-success)

Completed activities:

- Connected to the DMI Open Data API.
- Collected meteorological observations.
- Extracted observations from GeoJSON responses.
- Preserved source observation values and metadata.
- Recorded ingestion timestamps.
- Created a managed Bronze Delta table.
- Implemented Delta MERGE operations.
- Prevented repeated insertion of existing observation IDs.
- Tested idempotent execution.

#### 📊 Data Quality Results

| Validation metric | Result |
|---|---:|
| API response | HTTP 200 |
| Initial test records | 10 |
| Storage format | Delta |
| Ingestion timestamp | Recorded |
| Initial re-execution test | Passed |



### 🥈 Silver — Processed Data

![Silver](https://img.shields.io/badge/Silver-Processed%20Data-C0C0C0?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Completed-success)

Completed activities:

- Processed 4,320 meteorological observations.
- Applied data transformation and validation.
- Created a managed Silver Delta table.
- Implemented Delta MERGE operations.
- Validated source and target record counts.
- Verified zero null observation IDs.
- Verified zero duplicate observation IDs.
- Tested idempotent execution.
- Standardization of weather parameters.
  
#### 📊 Data Quality Results

| Validation metric | Result |
|---|---:|
| Source records | 4,320 |
| Silver records | 4,320 |
| Null observation IDs | 0 |
| Duplicate observation IDs | 0 |
| Storage format | Delta |
| Re-execution test | Passed |

### 🥇 Gold — Analytical Data

![Gold](https://img.shields.io/badge/Gold-Analytical%20Data-FFD700?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen)

Completed activities:

- Calculated hourly and daily weather metrics.
- Analysed temperature dynamics.
- Calculated rolling 24-hour statistics.
- Detected potential temperature anomalies using Z-scores.
- Created two managed Gold Delta tables.
- Implemented Delta MERGE operations.
- Validated record counts and unique keys.
- Tested idempotent execution.

#### 📊 Data Quality Results

| Validation metric | Result |
|---|---:|
| Source observations | 4,320 |
| Gold hourly records | 721 |
| Gold daily records | 31 |
| Valid 24-hour rolling windows | 696 |
| Normal hours | 673 |
| Potential anomalies | 22 |
| Hours not assessed | 26 |
| Duplicate keys | 0 |
| Null keys | 0 |
| Storage format | Delta |
| Re-execution test | Passed |

---

## 📊 Interactive Weather Dashboard

![Status](https://img.shields.io/badge/Status-Published-brightgreen)

The dashboard uses Databricks AI/BI and Gold Delta tables to visualize historical weather data.

### Dashboard Features

- Four summary metric cards.
- Hourly and daily temperature trends.
- Temperature anomaly detection using Z-scores.
- Anomaly status distribution.
- Daily data completeness.
- Interactive date range filtering.

📂 [View Dashboard PDF and JSON files](./dashboard/)

---

## 🧠 Digital Twin Capabilities

The planned Weather Digital Twin will integrate four main capabilities.

| Capability | Purpose |
|---|---|
| 📡 Synchronization | Update the digital representation with meteorological observations |
| 📊 Monitoring | Represent current atmospheric conditions |
| 🔮 Prediction | Estimate future weather conditions using predictive models |
| 🔬 Simulation | Explore alternative weather scenarios |

These capabilities will transform meteorological observations into a dynamic digital representation of the physical environment.

---

## 🛠️ Technologies

| Technology | Application |
|---|---|
| Databricks | Lakehouse and development environment |
| Python | API integration and data processing |
| Pandas | Initial data structuring |
| PySpark | Scalable data processing |
| Spark SQL | Data management and transformation |
| Delta Lake | Reliable data storage and MERGE operations |
| DMI API | Meteorological observations |
| Machine Learning | Planned predictive modelling |
| Databricks AI/BI Dashboards | Interactive visualization and historical weather monitoring |
| GitHub | Version control and documentation |

---

## 📂 Project Structure

The following structure will expand as the project develops.

```text
Weather Digital Twin/
│
├── README.md
├── weather-digital-twin-architecture.svg
│
├── 01_Data_Collection.ipynb        🟢 Completed
├── 02_Data_Transformation.ipynb    🟢 Completed
├── 03_Weather_Analytics.ipynb      🟢 Completed
├── 04_Predictive_Modelling.ipynb   ⚪ Planned
├── 05_Digital_Twin.ipynb           ⚪ Planned
│
└── dashboard/                      🟢 Completed
    ├── Copenhagen-Airport-Weather-Dashboard.pdf
    └── Copenhagen-Airport-Weather.lvdash.json

```


---

## 🚀 Project Roadmap

| Phase | Description | Status |
|---|---|---|
| 01 | DMI API connection | 🟢 Completed |
| 02 | Initial weather data collection | 🟢 Completed |
| 03 | Initial Bronze Delta table | 🟢 Completed |
| 04 | Extended temperature data collection | 🟢 Completed |
| 05 | Automated data ingestion | ⚪ Planned |
| 06 | Initial Silver data processing | 🟢 Completed |
| 07 | Gold analytical layer | 🟢 Completed |
| 08 | Predictive weather modelling | ⚪ Planned |
| 09 | Digital Twin development | ⚪ Planned |
| 10 | Interactive weather dashboard | 🟢 Completed |
| 11 | Weather scenario simulation | ⚪ Planned |

---

## 💡 Project Motivation

With an academic background in Physics and professional experience in meteorological data analysis, I am interested in connecting atmospheric science with modern data engineering and artificial intelligence.

This project explores how real-world meteorological observations can support the development of a **Weather Digital Twin**, bringing together my previous experience in weather analysis and my growing expertise in data technologies.

---


## 👥 Project Team

### 👩‍💻 Alma Sanishad
**Project Developer**

B.Sc. in Physics | Data Analytics & AI

[![LinkedIn](https://img.shields.io/badge/LinkedIn-Connect-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/alma-sanishad)


📍 Copenhagen, Denmark

### 🤝 Mohammadhossein Homaei
**Technical Mentor & Advisor**

Providing technical guidance and support throughout
the development of the Weather Digital Twin project.

[![LinkedIn](https://img.shields.io/badge/LinkedIn-Connect-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/mhhomaei/)


---

<div align="center">

### 🌍 From Physical Observations to Digital Intelligence

**Observe • Connect • Model • Predict • Simulate**

🌱 This project is actively under development.

</div>

![Footer](https://capsule-render.vercel.app/api?type=waving&color=0:00D2DF,50:008B9C,100:004D70&height=120&section=footer)
