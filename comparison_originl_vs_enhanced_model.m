clear; clc; close all;

% Parameters (Default Values)
p = 0.1;            % Birth susceptibility rate
Lambda = 1;         % New nodes joining network
mu = 0.1;           % Machine failure rate (non-malware)
alpha = 0.2;        % Machine failure rate (malware)
sigma = 0.9;        % Malware execution rate
phi = 0.46;         % Immunization rate

% Original Model Parameters
beta0 = 0.8;        % Initial infection rate
xi = 1;             % Infection decay adjuster
c = 5;              % Recovery scaling factor
a = 0.1;            % Immunity loss damping
m = 1;              % Immunity loss period (months)

% Enhanced Model Parameters
k = 0.5;            % Herd immunity effect
gamma_max = 0.3;    % Max recovery rate
r = 0.2;            % Patch rollout steepness
t0 = 20;            % Patch deployment midpoint
omega0 = 0.05;      % Base immunity loss rate
A = 0.02;           % Seasonal amplitude
lambda = 2*pi/12;   % Seasonal frequency (yearly)

% Initial Conditions
S0 = 30; E0 = 2; I0 = 1; R0 = 0;
tspan = [0 100];    % Simulation time (months)

% Solve ODEs
[t_orig, Y_orig] = ode45(@(t,y) original_model(t,y,p,Lambda,mu,alpha,sigma,phi,beta0,xi,c,a,m), tspan, [S0 E0 I0 R0]);
[t_enh, Y_enh] = ode45(@(t,y) enhanced_model(t,y,p,Lambda,mu,alpha,sigma,phi,beta0,k,gamma_max,r,t0,omega0,A,lambda), tspan, [S0 E0 I0 R0]);

% Also solve original model with m = 12 for dashed comparison
m_dash = 12;
[t_orig_m12, Y_orig_m12] = ode45(@(t,y) original_model(t,y,p,Lambda,mu,alpha,sigma,phi,beta0,xi,c,a,m_dash), tspan, [S0 E0 I0 R0]);

% Create comprehensive comparison figure
figure('Position', [50, 50, 900, 900]);

% Rate Functions Comparison beta
subplot(1,3,1)
plot(t_orig, beta0./(1 + xi*Y_orig(:,3)), 'r', 'LineWidth', 1); hold on;
N_enh = sum(Y_enh, 2);                 % S+E+I+R at each time
beta_enh = beta0 * exp(-k * Y_enh(:,4) ./ N_enh);
plot(t_orig_m12, beta0./(1 + xi*Y_orig_m12(:,3)), 'k:', 'LineWidth', 1); % dashed for m=12
plot(t_enh, beta_enh,'b', 'LineWidth', 1);
title('(a) Infection Rate (\beta(t))', 'FontSize', 12, 'FontWeight', 'bold');
xlabel('Time (months)');
set(gca, 'FontSize', 11);
legend('Original m=1','Original m=12', 'Enhanced','Location', 'south', 'Interpreter', 'tex');
grid on;
hold off;

% Rate Functions Comparison gamma
subplot(1,3,2)
plot(t_orig, tanh(Y_orig(:,3)/c), 'r', 'LineWidth', 1); hold on;
plot(t_orig_m12, tanh(Y_orig_m12(:,3)/c), 'k:', 'LineWidth', 1); % dashed for m=12
plot(t_enh, gamma_max./(1 + exp(-r*(t_enh - t0))),'b', 'LineWidth', 1);
title('(b) Recovery Rate (\gamma(t))', 'FontSize', 12, 'FontWeight', 'bold');
xlabel('Time (months)');
set(gca, 'FontSize', 11);
legend('Original m=1','Original m=12', 'Enhanced', 'Interpreter', 'tex');
grid on;
hold off;

% Rate Functions Comparison omega
subplot(1,3,3)
plot(t_orig, abs(exp(-a*t_orig).*cos(2*pi*t_orig/m)), 'r', 'LineWidth', 1); hold on;
plot(t_orig_m12, abs(exp(-a*t_orig_m12).*cos(2*pi*t_orig_m12/m_dash)), 'k:', 'LineWidth', 1); % dashed for m=12
plot(t_enh, omega0 + A*sin(lambda*t_enh),'b', 'LineWidth', 1);
title('(c) Immunity Loss Rate (\omega(t))', 'FontSize', 12, 'FontWeight', 'bold');
xlabel('Time (months)');
set(gca, 'FontSize', 11);
legend('Original m=1','Original m=12', 'Enhanced', 'Interpreter', 'tex');
grid on;
hold off;

% --- Export clean single PDF (no extra copies) ---
set(gcf, 'PaperPositionMode', 'auto');      % keep on-screen size
print(gcf, 'Rate function_comparison.pdf', '-dpdf', '-r300', '-bestfit');

