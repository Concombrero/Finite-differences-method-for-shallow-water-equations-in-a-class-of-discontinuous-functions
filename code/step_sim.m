function step_sim(T_max)
    l = 10;
    n = 199;
    dx = 2 * l / n;
    tau = 0.03;
    g = 1;
    height = 0.2;
    width = 4;
    u0 = ones(n+1, 1);
    h0 = ones(n+1, 1);

    x = linspace(-l, l, n+1).';
    v0 = u0 .* x;
    q0 = q0_step(x, height, width);
    H = H_step(x, height, width);
    h0 = 1 - H;

    [u, h, q, v] = shallowWater(dx, l, tau, T_max, u0, h0, q0, v0, H, g);

    figure('Position', [100, 100, 900, 420]);

    subplot(1, 2, 1);
    plot(x, u(:, end));
    xlabel('x');
    ylabel('u');
    title(sprintf('u at t = %.2f', T_max));
    axis square;

    subplot(1, 2, 2);
    plot(x, h(:, end) + H);
    hold on;
    plot(x, H, 'r--');
    xlabel('x');
    ylabel('h + H');
    title(sprintf('h + H at t = %.2f', T_max));
    hold off;
    axis square;
end

function results = H_step(x, height, width)
    results = zeros(size(x));
    inside = x > -width/2 & x <= width/2;
    results(inside) = height;
end

function results = q0_step(x, height, width)
    half_width = width/2;
    results = x;
    left = x < -half_width;
    inside = abs(x) <= half_width;
    right = x > half_width;

    results(left) = x(left) + height*half_width;
    results(inside) = (1 - height)*x(inside);
    results(right) = x(right) - height*half_width;
end
