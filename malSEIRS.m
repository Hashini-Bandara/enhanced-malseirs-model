
function dydt = malSEIRS(t, y, p)
    % MalSEIRS ODE function
    S = y(1); E = y(2); I = y(3); R = y(4);
    
    % Enhanced Rate Functions
    beta = p.beta0 * exp(-p.k*R);
    gamma = p.gamma_max / (1 + exp(-p.r*(t - p.t0)));
    omega = p.omega0 + p.A*sin(p.lambda*t);
    
    dSdt = p.p*p.Lambda - beta*I*S + omega*R - (p.mu + p.phi)*S;
    dEdt = beta*I*S - p.sigma*E - p.mu*E;
    dIdt = p.sigma*E - gamma*I - (p.mu + p.alpha)*I;
    dRdt = (1-p.p)*p.Lambda + gamma*I - omega*R - p.mu*R + p.phi*S;
    
    dydt = [dSdt; dEdt; dIdt; dRdt];
end