# Boost Converter State-Space Modeling and PSIM Simulation

This repository contains an academic project for the Modeling and Control of Static Converters couse, focused on the modeling and simulation of a Boost converter using state-space representation, MATLAB analysis and PSIM validation.

## Objective

* Model a Boost converter using state-space equations
* Obtain the averaged state-space model
* Derive transfer functions for the converter
* Analyze the system response using MATLAB
* Validate the mathematical model through PSIM simulation

## Tools

* MATLAB
* PSIM
* State-space modeling
* Transfer function analysis

## Project description

The project presents the mathematical modeling of a Boost converter considering its switching stages. The converter is represented in state-space form using the inductor currents and capacitor voltages as state variables.

After obtaining the state-space matrices, MATLAB is used to calculate the averaged model, generate the transfer functions and analyze the system behavior.

The main transfer functions obtained are:

* `Gvd`: output voltage response with respect to the duty cycle variation
* `Gvu`: output voltage response with respect to the input voltage variation

The project also includes root locus, Bode diagram and step response analyses.

## Simulation

The PSIM simulation was used to compare the real converter output with the output obtained from the transfer function model. The comparison shows that both responses converge to similar behavior, validating the state-space modeling approach.


## Repository structure

* `docs/`: project report and documentation
* `simulation/`: PSIM schematic files

## Files

* `boost_converter_modeling_report.pdf`: technical report with modeling, equations and results
* `atv_2_boost.psimsch`: PSIM simulation file

## Topics

* Boost converter
* Power electronics
* State-space modeling
* Averaged model
* Transfer functions
* MATLAB analysis
* PSIM simulation
* Model validation
