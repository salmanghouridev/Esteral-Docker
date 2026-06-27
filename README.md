# Esterel Development & Simulation Environment

A containerized environment to develop, compile, and simulate Esterel V5 programs using the `cec` (Esterel-to-C) compiler on Apple Silicon Macs, Windows, and Linux.

---

## 🛠️ System Setup

Before starting, ensure that **Docker** is installed and running on your system.

### 🍏 macOS Setup
1. Download and install [Docker Desktop for Mac](https://www.docker.com/products/docker-desktop/) (Choose Apple Silicon or Intel based on your processor).
2. Open Docker Desktop and ensure the daemon is running.
3. Open your terminal in this directory.

### 🪟 Windows Setup
*Recommendation: Use WSL2 (Windows Subsystem for Linux).*
1. Install [Docker Desktop for Windows](https://www.docker.com/products/docker-desktop/) and enable WSL2 integration.
2. Open **PowerShell** or your **WSL2 Linux Terminal** in this directory.

### 🐧 Linux Setup
1. Install Docker Engine and Docker Compose:
   ```bash
   sudo apt-get install docker-ce docker-buildx-plugin docker-compose-plugin
   ```
2. Make sure your user is in the `docker` group to avoid running with `sudo`:
   ```bash
   sudo usermod -aG docker $USER
   ```

---

## 🚀 Running Esterel Programs (Single-Command Execution)

You can compile, link, and run Esterel programs inside the container in a **single command** from your host terminal.

### From macOS & Linux Terminal
```bash
docker compose run --rm esterel-env ./run_esterel.sh examples/hello.strl -c 10
```

### From Windows PowerShell
```powershell
docker-compose run --rm esterel-env ./run_esterel.sh examples/hello.strl -c 10
```

*This command automatically pulls the pre-built image from your Docker Hub (`salmanghori/esterel-env:latest`), spins up the container, runs the compilation pipeline on your `.strl` file, starts the simulation for 10 ticks, and cleans up the generated C files afterwards.*

---

## 💻 Interactive Development Mode

If you prefer to write and test code interactively inside the container shell:

1. **Enter the container**:
   ```bash
   ./run.sh
   ```
   *(On Windows PowerShell, use `docker-compose run --entrypoint bash esterel-env` or run `./run.sh` inside WSL).*

2. **Execute the helper script inside the container**:
   ```bash
   ./run_esterel.sh examples/hello.strl -c 5
   ```

3. **Or run manually using `cec` directly**:
   ```bash
   # 1. Compile Esterel code to C state-machine files:
   cec examples/hello.strl
   # 2. Compile C files into executable:
   gcc hello.c examples/hello_main.c -o hello.exec
   # 3. Run:
   ./hello.exec
   ```

4. **Exit the container**:
   Type `exit` and hit Enter.

---

## 🐳 Docker Hub Registry Details

This project is published on Docker Hub. You can pull or push the images with the following tags:

### Pulling the Image:
```bash
# Pull the latest image:
docker pull salmanghori/esterel-env:latest

# Pull the specific tag version:
docker pull salmanghori/esterel-env:tagname
```

### Pushing the Image:
```bash
# Tag and push the latest image:
docker tag esterel-dev-env:latest salmanghori/esterel-env:latest
docker push salmanghori/esterel-env:latest

# Tag and push the tagname image:
docker tag esterel-dev-env:latest salmanghori/esterel-env:tagname
docker push salmanghori/esterel-env:tagname
```

