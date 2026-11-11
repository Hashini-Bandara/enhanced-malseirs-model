% MalSEIRS ODE function (enhanced)

function dydt = enhanced_model(t, y, p, Lambda, mu, alpha, sigma, phi, beta0, k, gamma_max, r, t0, omega0, A, lambda)
    S = y(1); E = y(2); I = y(3); R = y(4);
    
    % Enhanced Rate Functions
    beta = beta0 * exp(-k*R);
    gamma = gamma_max / (1 + exp(-r*(t - t0)));
    omega = omega0 + A*sin(lambda*t);
    
    % ODE System (Proposed)
    dSdt = p*Lambda - beta*S*I + omega*R - (mu + phi)*S;
    dEdt = beta*S*I - sigma*E - mu*E;
    dIdt = sigma*E - gamma*I - (mu + alpha)*I;
    dRdt = (1-p)*Lambda + gamma*I - omega*R - mu*R + phi*S;
    
    dydt = [dSdt; dEdt; dIdt; dRdt];
end