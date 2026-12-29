# RAMZI Bench

An interactive simulator for a **ring-assisted Mach–Zehnder interferometer**
(RAMZI): an MZI with an all-pass microring in one arm, or one in each arm
driven push–pull. It runs in your browser.

Move the coupling, loss, geometry and drive sliders, and the ring response,
device spectrum, modulator transfer and figures of merit (Q, finesse,
bandwidth, insertion loss, extinction) update live.

## Run it in your browser

**<https://m49a.github.io/ramzi-bench/>**

Nothing to install. This is the web version of the simulator, published from
this repository with GitHub Pages.

## Run it locally

Download or clone this repository, then from its folder run:

```bash
./run_bench.sh
```

On Windows, or without a terminal, open `index.html` in your browser.

- [SETUP.md](SETUP.md): requirements, installation, options and troubleshooting
- [RAMZI_Bench_Guide.md](RAMZI_Bench_Guide.md): every control, number and plot, with the equations

## Model

The simulator uses closed-form expressions for an all-pass ring in a balanced
MZI with ideal 3 dB couplers. The guide gives the derivations and assumptions.
The default values are illustrative; set them to suit your own device.

## Third-party files

The IBM Plex fonts in `fonts/` are under the
[SIL Open Font License 1.1](fonts/OFL.txt).
