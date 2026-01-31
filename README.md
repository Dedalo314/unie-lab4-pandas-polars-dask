# Big Data Processing Lab 4: Pandas vs. Polars vs. Dask
## Performance Benchmarking with Madrid Traffic Open Data

This project is a comprehensive laboratory designed for Big Data Processing students at UNIE to analyze and compare the performance, memory efficiency, and syntax of the three leading Python data manipulation libraries: **Pandas**, **Polars**, and **Dask**. 

Using real-world traffic data from the Madrid City Council, this lab simulates high-pressure environments where traditional in-memory processing fails, forcing the adoption of lazy evaluation and distributed computing strategies.


## 📖 Table of Contents
* [Overview](#overview)
* [Project Structure](#project-structure)
* [Project Objectives](#project-objectives)
* [Dataset Description](#dataset-description)
* [Technology Stack](#technology-stack)
* [Installation & Setup](#installation--setup)
* [Memory Constraint Simulation](#memory-constraint-simulation)
* [Copyright & License](#copyright--license)


## 🔍 Overview
As datasets grow beyond the limits of local RAM, the "standard" Data Science toolkit must evolve. This project provides a side-by-side comparison of:
1. **Pandas**: The industry standard for small-to-medium data (Eager execution).
2. **Polars**: A lightning-fast, Rust-based library utilizing Arrow memory and multi-threading.
3. **Dask**: A flexible library for parallel computing that scales from a single laptop to a cluster.

## 📂 Project Structure

```bash
.
├── datasets/
│   ├── download.sh
│   └── *-2025.csv # Traffic intensity data (downloaded)
├── src/ 
│   └── benchmark.ipynb # Complete executable pipeline
├── requirements.txt / pyproject.toml
├── Containerfile
└── README.md
```



## 🎯 Project Objectives
* **Benchmark I/O**: Measure CSV reading speeds across different engines.
* **Understand Evaluation Models**: Contrast Pandas' **Eager** execution with the **Lazy** evaluation used by Polars and Dask.
* **Memory Management**: Demonstrate how to process datasets larger than available RAM (1GB limit) using lazy evaluations.
* **Optimization**: Observe the impact of **Predicate Pushdown** and **Projection Pushdown** on execution graphs.


## 📊 Dataset Description
The lab utilizes the **Madrid Traffic Dataset (Historical)** provided by the Portal de Datos Abiertos del Ayuntamiento de Madrid.

* **Source**: [Madrid Open Data Portal](https://datos.madrid.es/portal/site/egob/menuitem.c05c1f754a33a9fbe4b2e4b284f1a5a0/)
* **Format**: CSV (Semicolon `;` separated).
* **Key Features**: Sensor ID (`id`), Date/Time (`fecha`), Traffic Intensity (`intensidad`), Load (`carga`), and Error codes (`error`).
* **Challenge**: The combined dataset for multiple months exceeds available RAM with a constrained container, providing an ideal scenario for "Big Data" stress testing.


## 🛠 Technology Stack
* **Language**: Python 3.11+
* **Libraries**:
    * `pandas`: Data manipulation and baseline profiling.
    * `polars`: High-performance Rust-based engine.
    * `dask[complete]`: Parallel and distributed computing.


## 🚀 Installation & Setup
### Quick start
Use the official container image for the lab:
```bash
podman build . -t bdp-lab4 && podman run -v ./datasets:/home/labuser/app/datasets -p 8888:8888 -p 8787:8787 bdp-lab4:latest
```

### Development
Clone the repository:

```bash
git clone [https://github.com/Dedalo314/unie-bigdata-lab4.git](https://github.com/your-username/unie-bigdata-lab4.git)
cd unie-bigdata-lab4
```

Install `uv`:
```bash
curl -LsSf https://astral.sh/uv/install.sh | sh
```

Create a virtual environment and installing dependencies:

```bash
uv sync --locked --no-install-project
```

Launch the Lab:

```bash
uv run jupyter lab
```


## 🧱 Memory Constraint Simulation
To simulate a production-grade Big Data environment on a local machine, the lab can be run inside Podman to cap the Python process memory. This forces students to use lazy evaluations.

```bash
podman run -v ./datasets:/home/labuser/app/datasets -p 8888:8888 -p 8787:8787 --memory 1g --rm bdp-lab4:latest
```

## Copyright and License

- **© 2026 Álvaro Martín Cortinas**
- **Code**: [MIT License](LICENSE).
- **Data**: [Ayuntamiento de Madrid Portal de Datos Abiertos](https://datos.madrid.es/egob/catalogo/aviso-legal). 
  - License allows both **commercial and non-commercial** reuse.
  - Attribution: "Origen de los datos: Ayuntamiento de Madrid".

Developed and tested on:

- **Python ≥ 3.11**  
- **Dependencies:** see pyproject.toml file

**Disclaimer:** Provided as is, for academic use only.
