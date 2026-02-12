
   #  Server Performance Stats

This repository contains a robust Bash script designed to provide a comprehensive, real-time overview of a Linux server's health and performance. This project was built following the requirements of the [Server Stats](https://roadmap.sh/projects/server-stats) project on **roadmap.sh**.

##  Features

The script automates the collection and formatting of the following critical system metrics:

* **CPU Utilization**: Calculates total CPU usage percentage.
* **Memory Management**: Displays total, used, and free RAM, including the percentage of utilization.
* **Disk Usage**: Shows used vs. free storage space on the root partition.
* **Process Analysis**: 
    * Top 5 processes by **CPU consumption**.
    * Top 5 processes by **Memory consumption**.
* **System Metadata (Bonus)**: 
    * Operating System version.
    * System Uptime and Load Average.
    * Number of currently logged-in users.
    * Count of failed login attempts for security auditing.

##  Prerequisites

To run this script correctly, ensure your environment has:

1. **Linux OS**: (Tested on Ubuntu Server).
2. **Standard Utilities**: `top`, `ps`, `df`, `free`, and `grep`.
3. **The `bc` Package**: Required for floating-point calculations (percentages).
   ```bash
   sudo apt update && sudo apt install bc -y

## How to Use

  Clone the repository** to your server.
  Grant execution permissions**:
   
   chmod +x server-stats.sh

## Run the script:

    ./server-stats.sh
