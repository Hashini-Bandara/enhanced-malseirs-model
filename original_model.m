% MalSEIRS ODE function (original)

function dydt = original_model(t, y, p, Lambda, mu, alpha, sigma, phi, beta0, xi, c, a, m)
    S = y(1); E = y(2); I = y(3); R = y(4);
    
    % Original Rate Functions
    beta = beta0 / (1 + xi*I);
    gamma = tanh(I / c);
    omega = abs(exp(-a*t) * cos(2*pi*t/m));
    
    % ODE System (Martinez et al. 2021)
    dSdt = p*Lambda - beta*S*I + omega*R - (mu + phi)*S;
    dEdt = beta*S*I - sigma*E - mu*E;
    dIdt = sigma*E - gamma*I - (mu + alpha)*I;
    dRdt = (1-p)*Lambda + gamma*I - omega*R - mu*R + phi*S;
    
    dydt = [dSdt; dEdt; dIdt; dRdt];
end