# ElectronBeamGas

Steering files and inputs for electron beam-gas bremsstrahlung samples made
with [GETaLM](https://github.com/adamjaro/GETaLM).

## Release GETaLM1.0.0-2.0

Four samples, 30,000,000 events each, generated the same way.

| Electron energy | Steering file | Lattice | eps_x, eps_y (m) |
|---|---|---|---|
| 5 GeV | `steerFiles/GETaLM1.0.0-2.0_ElectronBeamGas_5GeV_emin10keV.ini` | `esr-ir6-100-05.txt` | 20e-9, 1.8e-9 |
| 9 GeV | `steerFiles/GETaLM1.0.0-2.0_ElectronBeamGas_9GeV_emin10keV.ini` | `esr-ir6-100-10.txt` | 20e-9, 1.3e-9 |
| 10 GeV | `steerFiles/GETaLM1.0.0-2.0_ElectronBeamGas_10GeV_emin10keV.ini` | `esr-ir6-100-10.txt` | 20e-9, 1.3e-9 |
| 18 GeV | `steerFiles/GETaLM1.0.0-2.0_ElectronBeamGas_18GeV_emin10keV.ini` | `esr-ir6-275-18.txt` | 24e-9, 2e-9 |

- Lattice files are named `esr-ir6-<hadron energy>-<electron energy>.txt`.
- The 9 GeV sample intentionally uses the 10 GeV lattice and emittances.
- All samples use the pressure profile in `Detector_chamber_210813.xlsx`,
  sheet "H2 only, 10000Ahrs", and a minimum photon energy of 10 keV.

### Generator version

The samples are generated with GETaLM revision `0929a0c`, which writes the
`.hepmc3.tree.root` file directly (`write_hepmc_root`). They are reproducible
with GETaLM release
[1.0.0](https://github.com/adamjaro/GETaLM/releases/tag/1.0.0): for these
configurations both revisions give identical events.

### Generating a sample

```
./generate.sh <energy: 5|9|10|18> [events]
```

The script clones GETaLM at the pinned revision, runs it inside the
`eic_xl:26.12.0-stable` container (needs `apptainer` and CVMFS), and writes
to `out/<energy>GeV/`:

- `<name>.hepmc3.tree.root` and `<name>.hepmc`
- the steering file as run, the log, and `provenance.txt` (container image,
  GETaLM commit, ROOT version)

`IMAGE`, `GETALM_REV` and `OUT` override the container, the GETaLM revision
and the output directory. GETaLM's random seeds are fixed, so a run with
fewer events gives the first events of the full sample.

## Earlier releases

| Release | Sample | Steering file |
|---|---|---|
| GETaLM1.0.0-1.0 | 10 GeV | `steerFiles/GETaLM1.0.0-1.0_ElectronBeamGas_10GeV_foam_emin10keV.ini` |
| GETaLM1.0.0-1.1 | 18 GeV | `steerFiles/GETaLM1.0.0-1.1_ElectronBeamGas_18GeV_emin10keV.ini` |
