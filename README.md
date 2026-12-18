# Computer Management

### A Hardware-Software Integrated LAN Monitoring and Remote Control System

An integrated computer management system that combines **software-based workstation monitoring** and **ESP32-based hardware control** to monitor, manage, and remotely control multiple computers across a local area network (LAN).

The system consists of a centralized web application, a Linux monitoring client written in C++, and ESP32 relay controllers. These components work together to provide real-time system monitoring, remote PC power management, and hardware-level control through a unified web dashboard.

## Features

### 1. Centralized Computer Management
- Manage multiple workstations across a local area network.
- Provide a responsive web dashboard for centralized monitoring and remote control.
- Automatically discover ESP32 controllers within the local subnet using parallel network scanning.
- Monitor workstation availability and hardware status.

### 2. Software-Based System Monitoring
- Collect real-time CPU information and utilization.
- Monitor RAM usage and network RX/TX traffic.
- Use a lightweight Linux monitoring client written in C++.
- Communicate with the server through TCP sockets using NDJSON.
- Support automatic reconnection and remote graceful shutdown.

### 3. Hardware-Based Remote Control
- Integrate ESP32-C3 microcontrollers with relay modules.
- Control physical PC power through Relay 1.
- Support configurable power-on pulses and forced shutdown.
- Control cooling fans through Relay 2.
- Provide remote HTTP-based communication with ESP32 controllers.

### 4. Web Dashboard and Backend
- Provide real-time workstation monitoring and device management.
- Display system resource statistics and device operating status.
- Manage remote hardware control operations.
- Store application data using SQLite.
- Implement a responsive web interface using Jinja2.
- Containerize the backend application using Docker.

## System Architecture

The system integrates three main components:

```mermaid
flowchart TB
    subgraph Workstations["LAN Workstations"]
        PC1["Linux Workstation 1"]
        PC2["Linux Workstation 2"]
        PCN["Linux Workstation N"]
        Client["C++ Monitoring Client"]
        PC1 --> Client
        PC2 --> Client
        PCN --> Client
    end

    subgraph Hardware["ESP32 Hardware Controllers"]
        ESP["ESP32-C3"]
        R1["Relay 1 - PC Power"]
        R2["Relay 2 - Cooling Fan"]
        ESP --> R1
        ESP --> R2
    end

    subgraph Server["Centralized Management Server"]
        TCP["TCP Socket Server"]
        API["FastAPI Backend"]
        DB[("SQLite Database")]
        TCP --> API
        API --> DB
    end

    Client <-->|"TCP / NDJSON"| TCP
    API <-->|"HTTP"| ESP

    API --> Dashboard["Web Dashboard"]
    User["Administrator"] --> Dashboard
```

### Communication

| Components | Protocol | Purpose |
|---|---|---|
| Linux Client ↔ Server | TCP Socket / NDJSON | System monitoring data |
| Server ↔ ESP32 | HTTP | Hardware discovery and relay control |
| Browser ↔ Server | HTTP | Dashboard and management |
| Server ↔ Database | SQLite | Application data persistence |

## Project Structure

This repository uses Git Submodules to organize and integrate the three independent components.

```text
computer-management/
├── computerManagement/
│   └── Centralized Management Server
│
├── computerMonitorClientService/
│   └── C++ Linux Monitoring Client
│
├── esp32-controller-device/
│   └── ESP32-C3 Controller Firmware
│
├── .gitmodules
├── update.sh
├── LICENSE
└── README.md
```

### Subprojects

| Component | Description | Repository |
|---|---|---|
| Computer Management | Backend server, web dashboard, and workstation management | [computer-management-hw](https://github.com/nguyenhung1903/computer-managemnet-hw) |
| Monitoring Client Service | C++ Linux client for real-time system monitoring and TCP communication | [computer-monitor-client-service](https://github.com/nguyenhung1903/computer-monitor-client-service) |
| ESP32 Controller Device | ESP32-C3 firmware for physical PC power and fan control | [ESP32C3-PC-Controller](https://github.com/nguyenhung1903/ESP32C3-PC-Controller) |

## Getting Started

### Prerequisites

- Git
- Docker and Docker Compose
- Linux workstation for the monitoring client
- ESP32-C3 development board
- Relay modules and appropriate hardware connections
- All devices connected to the same local network

### 1. Clone the Repository

Clone the repository together with all its submodules:

```bash
git clone --recurse-submodules \
    https://github.com/nguyenhung1903/computer-management.git

cd computer-management
```

If you have already cloned the repository without submodules:

```bash
git submodule update --init --recursive
```

### 2. Configure the Components

Configure each component independently:

- **Server:** Follow the setup instructions in `computerManagement/`.
- **Monitoring Client:** Configure the server address and TCP connection settings in `computerMonitorClientService/`.
- **ESP32 Controller:** Configure Wi-Fi credentials and network settings in `esp32-controller-device/`.

### 3. Build and Run

Refer to the individual subproject documentation for component-specific build, deployment, and firmware flashing instructions.

The backend can be deployed using Docker, while the Linux monitoring client and ESP32 firmware run on their respective devices.

## Updating Submodules

To synchronize and update all submodules to their latest remote commits:

```bash
git submodule sync --recursive
git submodule update --init --remote --recursive
```

Alternatively, use the provided update script:

```bash
chmod +x update.sh
./update.sh
```

**Note:** The update script also stages changes, creates a commit, and pushes to the `master` branch.

## Technologies

| Category | Technologies |
|---|---|
| Backend | Python, FastAPI |
| Database | SQLite |
| Web Interface | Jinja2, HTML, CSS, JavaScript |
| Monitoring Client | C++17, Linux `/proc` |
| Network Communication | TCP Sockets, NDJSON, HTTP |
| Embedded Hardware | ESP32-C3, Relay Modules |
| Deployment | Docker, Git Submodules |

## License

This project is licensed under the [Apache License 2.0](LICENSE).

---

**Author:** [An Hung Nguyen](https://github.com/nguyenhung1903)

**GitHub:** [nguyenhung1903/computer-management](https://github.com/nguyenhung1903/computer-management)
