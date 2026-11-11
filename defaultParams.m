
function p = defaultParams()
    % Default parameter values
    % Model parameters
    p.beta0 = 0.8;        % Malware initial propagation rate (baseline)
    p.sigma = 0.9;        % Malware execution rate
    p.mu = 0.1;           % Machine unavailability rate provoked by other causes
    p.alpha = 0.2;        % Machine unavailability rate provoked by malware
    p.phi = 0.46;         % Immunization rate
    p.Lambda = 1;         % Number of new nodes
    p.p = 0.1;            % Birth susceptibility rate

    % Enhanced Model Parameters
    p.k = 0.05;           % Responsiveness to recovery level
    p.gamma_max = 0.3;    % Max recovery rate
    p.r = 0.2;            % Patch rollout steepness
    p.t0 = 10;            % Patch deployment midpoint
    p.omega0 = 0.05;      % Base immunity loss rate
    p.A = 0.02;           % Seasonal amplitude
    p.lambda = 2*pi/12;   % Seasonal frequency (yearly)
    
    % Original Model Parameters
    p.beta0 = 0.8;        % Initial infection rate
    p.xi = 1;             % Infection decay adjuster
    p.c = 5;              % Recovery scaling factor
    p.a = 0.1;            % Immunity loss damping
    p.m = 1;              % Immunity loss period (months)

end