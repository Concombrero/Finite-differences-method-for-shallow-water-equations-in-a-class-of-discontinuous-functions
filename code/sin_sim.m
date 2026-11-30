function sin_sim(T_max)
    l = 10;
    n = 200;
    dx = 2 * l / n;
    tau = 0.03;
    g = 1;
    bc = 0.1;
    freq = 4;
    u0 = ones(n+1, 1);
    h0 = ones(n+1, 1);

    x = linspace(-l, l, n+1).';
    v0 = u0 .* x;
    q0 = q0_sin(x, bc, freq, l);
    H = H_sin(x, bc, freq, l);
    h0 = 1 - H;

    [u, h, q, v] = shallowWater(dx, l, tau, T_max, u0, h0, q0, v0, H, g);

    figure('Position', [100, 100, 900, 420]);

    subplot(1, 2, 1);
    plot(x, u(:, end));
    xlabel('x');
    ylabel('u');
    title(sprintf('u at t = %.2f', T_max));
    axis square; % <-- Rend le 1er graphique carré

    subplot(1, 2, 2);
    plot(x, h(:, end) + H);
    hold on;
    plot(x, H, 'r--');
    xlabel('x');
    ylabel('h + H');
    title(sprintf('h + H at t = %.2f', T_max));
    hold off;
    axis square; % <-- Rend le 2e graphique carré
end

function results = H_sin(x, bc, freq, l)
    omega = 2 * pi * freq / (2 * l);
    results = bc * (1 + sin(omega * x));
end


function results = q0_sin(x, bc, freq, l)
    omega = 2 * pi * freq / (2 * l);
    results = (1 - bc) * x + (bc / omega) * (cos(omega * x) - 1);
end