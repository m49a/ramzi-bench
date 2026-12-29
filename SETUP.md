# Setup

There is nothing to compile and there are no packages to install. Once
downloaded, the simulator works offline.

## Requirements

| | needed for |
|---|---|
| A current browser (Chrome, Edge, Firefox or Safari) | running the simulator |
| Python 3.7 or newer | the local server in `run_bench.sh` (optional) |
| Bash | `run_bench.sh` (optional; included with macOS and most Linux systems) |

To check Python, run `python3 --version`. If it is missing, install it with:

- **macOS:** `xcode-select --install`, or the installer from [python.org](https://www.python.org/downloads/)
- **Ubuntu, Debian or WSL:** `sudo apt install python3`
- **Fedora:** `sudo dnf install python3`

## 1. Download

On the GitHub page, choose **Code → Download ZIP** and unzip it, or copy the
address shown under **Code** and run `git clone <address>`.

Keep the files together: the page loads its fonts from `fonts/`.

## 2. Run

### macOS and Linux

From the downloaded folder:

```bash
./run_bench.sh
```

Your browser opens the simulator. Press Ctrl-C in the terminal to stop.

| option | effect |
|---|---|
| `--port 9000` | use a specific port (default: the first free one in 8731–8760) |
| `--no-open` | start the server and print the address without opening a browser |
| `--file` | open the page directly, without a server |
| `--help` | list the options |

### Windows

Double-click `index.html`. To use a local server instead, run this in the
downloaded folder and open <http://127.0.0.1:8731/index.html>:

```powershell
py -m http.server 8731 --bind 127.0.0.1
```

`run_bench.sh` is also written to work inside WSL.

## 3. Check that it works

Press **Sweet spot**. The banner should read **over-coupled**, the plots should
be filled in, and **Extinction** should read about 20 dB.

## Publish it as a website

The folder is a ready-made static site, so GitHub Pages can serve it as is:

1. Put these files at the top level of a GitHub repository, including the
   hidden `.nojekyll` file.
2. Open **Settings → Pages**.
3. Under **Build and deployment**, choose **Deploy from a branch**, then your
   main branch and the **/ (root)** folder, and save.

After a minute or two the simulator is at
`https://<username>.github.io/<repository>/`.

## Troubleshooting

| problem | fix |
|---|---|
| `permission denied: ./run_bench.sh` | `chmod +x run_bench.sh`, or run `bash run_bench.sh` |
| `port … is already in use` | choose another with `--port`, or leave the option out |
| The browser does not open | copy the printed address into your browser |
| Running on a remote machine over SSH | run `./run_bench.sh --no-open --port 8731` there and `ssh -L 8731:127.0.0.1:8731 user@host` on your computer, then open the printed address locally |
| The text is in a different font | keep `fonts/` beside `index.html`. The results are not affected |

## Files

| file | purpose |
|---|---|
| `index.html` | the simulator: interface, physics and plots |
| `run_bench.sh` | launcher |
| `RAMZI_Bench_Guide.md` | user guide |
| `fonts/` | IBM Plex fonts and their licence |
