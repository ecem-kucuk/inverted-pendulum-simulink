
# Inverted Pendulum on a Cart
### Nonlinear Dynamic Modelling using MATLAB/Simulink

## Overview
This project focuses on the mathematical modelling, simulation and feedback control of an inverted pendulum mounted on a moving cart.

The objective is to investigate the nonlinear dynamics of the system and observe its response to different inputs and initial conditions.

The project was further extended by designing a PID controller to stabilize the pendulum around its upright equilibrium position. and initial conditions.

## Technologies Used
-MATLAB
-Simulink
-Control Systems
-Mathematical Modelling
-Nonlinear System Analysis
-PID Controller Design
-State-Space Modelling
-Closed-Loop Feedback Control
-Stability and Performance Analysis
-Data Visualization

## System Description
The system consists of a cart and an inverted pendulum.

The model uses four state variables:
- Cart position (x)
- Cart velocity (dx/dt)
- Pendulum angle (theta)
- Pendulum angular velocity (dtheta/dt)

The input is an external force applied to the cart.

## Model Implementation
The nonlinear equations of motion are represented using mathematical operation blocks and integrators in Simulink.

### Simulink Block Diagram
The following figure shows the nonlinear inverted pendulum model implemented in MATLAB/Simulink.

![Simulink Block Diagram](simulink_model.png)


The model is designed to observe:
- Cart displacement
- Pendulum angular position
- Cart velocity


## Simulation Results

The following figures show two sets of Scope outputs obtained from the MATLAB/Simulink model.

### Scope 1 — Simulation Output

![Scope 1](simulation_results1.png)

### Scope 2 — Simulation Output

![Scope 2](simulation_results2.png)

### Observations

The first Scope displays a rapidly increasing response during the simulation.

The outputs are presented for comparison and further analysis. Additional verification is required to distinguish the expected system dynamics from potential modelling or numerical issues.

### PID Controller Design and Closed-Loop Control

As an extension of the original project, a continuous-time PID controller was designed to regulate the angular position of the inverted pendulum.

### Control Objectives

-Maintain the pendulum at its upright equilibrium position (0°).
-Achieve zero steady-state angular error.
-Achieve a maximum unit-step overshoot below 20%
-Stabilize the closed-loop angular dynamics.
-Evaluate the controller using both linear and nonlinear models.

### PID Controller Parameters

| Parameter | Value |
|---|---:|
| Proportional Gain (Kp) | -415.031 |
| Integral Gain (Ki) | -320 |
| Derivative Gain (Kd) | -120 |
| Filter Coefficient (N) | 1000 |

### Linear Closed-Loop Simulink Model

![Linear Closed-Loop Model](Results/linear_closed_loop.png)

The controller was implemented using a state-space representation of the linearized system and a negative feedback configuration.

### Step Response

![Step Response](Results/step_response.png)

The unit-step response demonstrates convergence toward the reference value with limited overshoot.

### Linear Model Response

![Linear Response](Results/linear_response.png)

The linear model starts with an initial angular displacement of 0.01 rad and converges toward the upright equilibrium position under PID control.

### Nonlinear Model Response

![Nonlinear Response](Results/nonlinear_response.png)

The PID controller was also implemented in the nonlinear Simulink model to evaluate its performance.

### Linear and Nonlinear Model Comparison

![Model Comparison](Results/model_comparison.png)

Both models demonstrate convergence toward the upright angular reference.

The difference between their transient responses requires further model verification.

## Performance Results

| Performance Metric | Result |
|---|---:|
| Filtered Unit-Step Overshoot | 16.1966% |
| Settling Time | 2.1639 s |
| Linear Overshoot | 9.4050% |
| Nonlinear Overshoot | 1.8672% |
| Linear Final Angular Error | 1.382e-10 rad |
| Nonlinear Final Angular Error | 8.4879e-07 rad |

Since the angular reference is zero, the linear and nonlinear simulation overshoot values are normalized relative to the initial angular displacement of 0.01 rad.

## Stability Analysis

![Stability Analysis](Results/stability_analysis.png)

*Visualization reconstructed from MATLAB numerical outputs.*

The reduced angular closed-loop system is stable, with all its poles located in the left half-plane.

However, the complete state-space system retains two poles at the origin. Therefore, full-state asymptotic stability is not achieved through angular feedback alone.

## Pendulum Animation

Simulation data was exported to the MATLAB Workspace to visualize the movement of the cart and pendulum.

A MATLAB animation script was developed to demonstrate the pendulum's angular response and cart displacement over time.

![Pendulum Animation](Results/pendulum_animation.png)

## Project Files

The repository includes:

- Original inverted pendulum Simulink model
- PID controller design
- Linear and nonlinear closed-loop Simulink models
- MATLAB simulation and analysis scripts
- Stability and performance results
- Model comparison plots
- Pendulum animation script

The closed-loop implementation and supporting files are available in the [PID_Control](PID_Control) directory.

## Future Improvements

- Cart position and velocity control
- Full-state feedback control
- Linear Quadratic Regulator (LQR)
- Controller robustness analysis
- Further validation of nonlinear system dynamics

## Author

**Ecem Küçük**

Electrical and Electronics Engineering  
Boğaziçi University, Istanbul

