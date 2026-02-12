# Server Performance Stats

This project is a CLI tool designed to provide a quick and comprehensive overview of server health. It was developed following the [Server Stats](https://roadmap.sh/projects/server-stats) project from **roadmap.sh**.

## Features

The script extracts and formats the following critical system metrics:
  CPU Usage**: Total percentage of CPU currently in use.
  Memory Stats**: Detailed Used vs. Free RAM with percentage calculation.
  Disk Stats**: Storage utilization for the root partition.
  Process Analysis**: Lists the Top 5 processes by both CPU and Memory consumption.
  Security & System**: Displays OS version, uptime, load average, and failed login attempts.


## How to Use

  Clone the repository** to your server.
  Grant execution permissions**:
   
   chmod +x server-stats.sh

## Run the script:

    ./server-stats.sh

##  Prerequisites

To run this script correctly, ensure your environment has:

 Linux OS**: (Tested on Ubuntu Server).
 Standard Utilities**: `top`, `ps`, `df`, `free`, and `grep`.
 The `bc` Package**: Required for floating-point calculations (percentages).
   
   sudo apt update && sudo apt install bc -y
