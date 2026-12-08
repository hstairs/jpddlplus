# Supplementary Material

This archive contains the implementation of **ID-DPEX** together with the benchmark domains and problem instances used in the AAAI27 paper "Controlling Search Effort with Bounded Exploration in Numeric Planning with Control Variables".

## Directory Structure

```
.
├── domains/        Domain files
├── problems/       Benchmark instances
├── src/            Source code implementing ID-DPEX
├── enhsp25.jar     Precompiled version of ENHSP with ID-DPEX
└── README.md
```

## Precompiled Planner

The file `enhsp25.jar` contains a precompiled version of **ENHSP** including our implementation of **ID-DPEX**. This version can be used directly to reproduce the experiments without recompiling the planner.

The planner was compiled using:

```
openjdk 25 2025-09-16
OpenJDK Runtime Environment (build 25+36-3489)
OpenJDK 64-Bit Server VM (build 25+36-3489, mixed mode, sharing)
```

## Source Code

The modified source code is provided in the `src/` directory.

To rebuild the planner from source:

1. Clone the ENHSP repository using the `enhsp25-dpex` branch:

```bash
git clone -b enhsp25-dpex https://github.com/hstairs/jpddlplus.git
```

2. Replace the repository's `src/` directory with the `src/` directory included in this supplementary material.

3. Compile the project:

```bash
./compile
```

This produces a compiled planner equivalent to the one provided as `enhsp25.jar`.

## Running ID-DPEX

Experiments can be executed as follows:

```bash
java \
    -jar enhsp25.jar \
    -s iddpex \
    -h <heuristic> \
    -rect <rectification> \
    -n_samp 10 \
    -relaxation signature \
    -iddpexm <M> \
    -iddpexdelta <Δ> \
    -o domains/<domain>/<domain>_<instance>.pddl \
    -f problems/<domain>/<instance>.pddl
```

where:

- `<heuristic>` is the heuristic used by ID-DPEX (e.g., `blind`, `gc`, `hmrp`, `hmax`).
- `<rectification>` is the rectification function (e.g., `logarithmic`).
- `<M>` is the iteration budget.
- `<Δ>` is the bound increment between successive iterations.
- `<domain>` and `<instance>` identify the benchmark being solved.

The `domains/` and `problems/` directories included in this archive correspond to those used in the experimental evaluation reported in the paper.
