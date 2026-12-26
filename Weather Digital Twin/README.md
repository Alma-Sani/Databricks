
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

```mermaid
flowchart TD
    A["🌍 Physical Environment<br/>Copenhagen Airport"]
    B["📡 DMI Open Data API"]
    C["⚙️ Databricks Data Ingestion"]
    D["🥉 Bronze Layer<br/>Raw Observations"]
    E["🥈 Silver Layer<br/>Validated & Cleaned Data"]
    F["🥇 Gold Layer<br/>Weather Metrics"]
    G["🧠 Predictive Modelling<br/>& Simulation"]
    H["🌦️ WEATHER DIGITAL TWIN"]
    I["📊 Monitoring & Visualization"]
    J["✈️ Decision Support"]

    A --> B
    B --> C
    C --> D
    D --> E
    E --> F
    F --> G
    F --> H
    G --> H
    H --> I
    H --> J

    classDef physical fill:#1565C0,color:#fff,stroke:#0D47A1
    classDef api fill:#00897B,color:#fff,stroke:#00695C
    classDef bronze fill:#CD7F32,color:#fff,stroke:#8B4513
    classDef silver fill:#B0BEC5,color:#222,stroke:#78909C
    classDef gold fill:#FFD700,color:#222,stroke:#DAA520
    classDef model fill:#7B1FA2,color:#fff,stroke:#4A148C
    classDef twin fill:#006064,color:#fff,stroke:#00BCD4,stroke-width:4px
    classDef output fill:#2E7D32,color:#fff,stroke:#1B5E20

    class A physical
    class B,C api
    class D bronze
    class E silver
    class F gold
    class G model
    class H twin
    class I,J output
```

> This diagram represents the target architecture. The project is currently in the initial data ingestion and storage phase.

---

## 📡 Data Source

The project uses real meteorological observations provided by the **Danish Meteorological Institute (DMI)**.

| Attribute | Description |
|---|---|
| Data provider | Danish Meteorological Institute |
| Data source | DMI Open Data API |
| Location | Copenhagen Airport, Kastrup |
| Country | Denmark 🇩🇰 |
| Station ID | 06180 |
| Data format | GeoJSON |
| Initial parameter | Air temperature |
| Initial sample | 10 observations |

🔗 [DMI Open Data](https://opendata.dmi.dk/)

---

## 🌡️ Meteorological Parameters

The planned Digital Twin will incorporate multiple atmospheric parameters.

| Parameter | Unit | Status |
|---|---|---|
| 🌡️ Air temperature | °C | Initial ingestion completed |
| 💨 Wind speed | m/s | Planned |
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

- Collect meteorological observations from the DMI API.
- Extract observations from GeoJSON responses.
- Preserve source observation values and metadata.
- Record ingestion timestamps.
- Store observations in a managed Delta table.
- Prevent repeated insertion of existing observation IDs.

### 🥈 Silver — Processed Data

![Silver](https://img.shields.io/badge/Silver-Processed%20Data-C0C0C0?style=for-the-badge)

Planned activities:

- Data cleaning and validation.
- Timestamp conversion.
- Missing-value analysis.
- Meteorological quality checks.
- Standardization of weather parameters.

### 🥇 Gold — Analytical Data

![Gold](https://img.shields.io/badge/Gold-Analytical%20Data-FFD700?style=for-the-badge)

Planned activities:

- Weather metrics and indicators.
- Historical trend analysis.
- Atmospheric condition monitoring.
- Data preparation for predictive models.
- Digital Twin dashboard integration.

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
| Delta Lake | Persistent data storage |
| DMI API | Meteorological observations |
| Machine Learning | Planned predictive modelling |
| Databricks Dashboards | Planned visualization |
| GitHub | Version control and documentation |

---

## 📂 Project Structure

The following structure will expand as the project develops.

```text
Weather Digital Twin/
│
├── README.md
├── 01_Data_Collection.ipynb
├── 02_Data_Processing.ipynb       (Planned)
├── 03_Weather_Analytics.ipynb      (Planned)
├── 04_Predictive_Modelling.ipynb   (Planned)
├── 05_Digital_Twin.ipynb           (Planned)
└── dashboards/                    (Planned)
```

---

## 🚀 Project Roadmap

| Phase | Description | Status |
|---|---|---|
| 01 | DMI API connection | 🟢 Completed |
| 02 | Initial weather data collection | 🟢 Completed |
| 03 | Initial Bronze Delta table | 🟢 Completed |
| 04 | Extended meteorological data collection | 🟡 Planned |
| 05 | Automated data ingestion | ⚪ Planned |
| 06 | Silver data processing | ⚪ Planned |
| 07 | Gold analytical layer | ⚪ Planned |
| 08 | Predictive weather modelling | ⚪ Planned |
| 09 | Digital Twin development | ⚪ Planned |
| 10 | Visualization and simulation | ⚪ Planned |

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
