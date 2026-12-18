clear; clc; close all;

% Population Comparison: Closed vs Open System


% Initial conditions
S0 = 30; E0 = 2; I0 = 1; R0 = 0;
tspan = [0 100];

% Get default parameters
params = defaultParams();

% CLOSED POPULATION
closed_params = params;
closed_params.Lambda = 0;    % No new nodes
closed_params.mu = 0;        % No machine failures

% OPEN POPULATION
open_params = params;        % Uses original Lambda=1, mu=0.1

% Solve ODEs for both systems
[t_closed, Y_closed] = ode45(@(t,y) malSEIRS(t, y, closed_params), tspan, [S0; E0; I0; R0]);
[t_open, Y_open] = ode45(@(t,y) malSEIRS(t, y, open_params), tspan, [S0; E0; I0; R0]);

% Extract compartments
S_closed = Y_closed(:,1); E_closed = Y_closed(:,2); I_closed = Y_closed(:,3); R_closed = Y_closed(:,4);
S_open = Y_open(:,1); E_open = Y_open(:,2); I_open = Y_open(:,3); R_open = Y_open(:,4);

% Calculate total population
N_closed = S_closed + E_closed + I_closed + R_closed;
N_open = S_open + E_open + I_open + R_open;

% Create comprehensive comparison figure 
figure('Position', [50, 50, 900, 900]);

% Plot 1: Total Population Comparison
subplot(2,2,1);
plot(t_closed, N_closed, 'b-', 'LineWidth', 1); hold on;
plot(t_open, N_open, 'r--', 'LineWidth', 1);
xlabel('Time (months)');
ylabel('Total Population N(t)');
title('(a) Total Population: Closed vs Open');
set(gca, 'FontSize', 11);
legend('Closed (\Lambda=0, \mu=0)', 'Open (\Lambda=1, \mu=0.1)', 'Location', 'best','Interpreter', 'tex');
grid on;

% Plot 2: Infected Comparison
subplot(2,2,2);
plot(t_closed, I_closed, 'b-', 'LineWidth', 1); hold on;
plot(t_open, I_open, 'r--', 'LineWidth', 1);
xlabel('Time (months)');
ylabel('Infected Nodes I(t)');
title('(b) Infected Dynamics');
set(gca, 'FontSize', 11);
legend('Closed', 'Open', 'Location', 'best','Interpreter', 'tex');
grid on;

% Plot 3: Susceptible Comparison
subplot(2,2,3);
plot(t_closed, S_closed, 'b-', 'LineWidth', 1); hold on;
plot(t_open, S_open, 'r--', 'LineWidth', 1);
xlabel('Time (months)');
ylabel('Susceptible Nodes S(t)');
title('(c) Susceptible Dynamics');
set(gca, 'FontSize', 11);
legend('Closed', 'Open', 'Location', 'best','Interpreter', 'tex');
grid on;

% Plot 4: Recovered Comparison
subplot(2,2,4);
plot(t_closed, R_closed, 'b-', 'LineWidth', 1); hold on;
plot(t_open, R_open, 'r--', 'LineWidth', 1);
xlabel('Time (months)');
ylabel('Recovered Nodes R(t)');
title('(d) Recovered Dynamics');
set(gca, 'FontSize', 11);
legend('Closed', 'Open', 'Location', 'best','Interpreter', 'tex');
grid on;

% Display numerical results
fprintf('\n=== POPULATION COMPARISON RESULTS ===\n');
fprintf('Metric\t\t\tClosed\t\tOpen\n');
fprintf('Peak Infected:\t\t%.2f\t\t%.2f\n', max(I_closed), max(I_open));
fprintf('Time to Peak:\t\t%.2f\t\t%.2f\n', t_closed(I_closed == max(I_closed)), t_open(I_open == max(I_open)));
fprintf('Final Infected:\t\t%.4f\t\t%.4f\n', I_closed(end), I_open(end));
fprintf('Final Recovered:\t%.2f\t\t%.2f\n', R_closed(end), R_open(end));
fprintf('Final Total Pop:\t%.2f\t\t%.2f\n', N_closed(end), N_open(end));
