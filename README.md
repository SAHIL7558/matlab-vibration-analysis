# Mechanical Vibration and Damping Analysis

A MATLAB portfolio project investigating the forced vibration of a motor mounted on a spring-damper system. The aim is to identify a damping ratio that keeps steady-state displacement below 1 mm across an operating frequency range of 8–12 Hz.

## System Model

The motor is represented by a single-degree-of-freedom mass-spring-damper model subjected to a sinusoidal force:

$$
m\ddot{x}+c\dot{x}+kx=F_0\sin(2\pi ft)
$$

| Parameter | Value |
|---|---:|
| Mass, m | 5 kg |
| Spring stiffness, k | 20,000 N/m |
| Excitation force amplitude, F₀ | 10 N |
| Operating frequency | 8–12 Hz |
| Maximum steady-state amplitude | 1 mm |

The damping coefficient is calculated from the damping ratio using $c=2\zeta\sqrt{km}$. The undamped natural frequency is approximately 10.07 Hz.

## Methodology

1. Calculate the analytical steady-state frequency response:
   
   $$
   X(\omega)=\frac{F_0}{\sqrt{(k-m\omega^2)^2+(c\omega)^2}}
   $$

2. Compare five damping ratios and determine the peak displacement within the operating range.
3. Select the lowest tested damping ratio that meets the displacement requirement.
4. Solve the governing differential equation with MATLAB's `ode45` at the selected design's peak-response frequency and compare steady-state amplitudes.

## Results

| Damping ratio | Peak amplitude (mm) | Peak frequency (Hz) | Design result |
|---:|---:|---:|:---|
| 0.05 | 5.006 | 10.04 | Fail |
| 0.10 | 2.513 | 9.96 | Fail |
| 0.20 | 1.276 | 9.65 | Fail |
| 0.25 | 1.033 | 9.41 | Fail |
| 0.30 | 0.874 | 9.12 | Pass |

Increasing the damping ratio from 0.05 to 0.30 reduced the predicted peak amplitude by **82.5%**. A damping ratio of 0.30 was the lowest tested value that met the 1 mm requirement.

### Frequency response

![Frequency response for five damping ratios](results/frequency_response.png)

### Numerical time response

The `ode45` simulation at 9.12 Hz produced a steady-state amplitude of **0.873 mm**, compared with the analytical result of **0.874 mm**. The reported values differ by just 0.001 mm.

![Steady-state displacement compared with the positive and negative 1 mm limits](results/time_response.png)

## How to Run

1. Open this repository folder in MATLAB.
2. Run `vibration_analysis.m` to calculate and plot the frequency response.
3. Run `time_response.m` to simulate displacement over time and compare the result with the analytical solution.

## Skills Demonstrated

- MATLAB scripting and data visualization
- Mechanical dynamics and forced-vibration modelling
- Parameter studies and design requirement evaluation
- Numerical integration of differential equations using `ode45`
- Analytical and numerical result comparison

## Scope

This guided portfolio exercise uses hypothetical system parameters. The findings are simulation results, not experimental measurements or physical design validation.

