close all;

plotrc(); % Load Plot Configuration

m = 100;  % Output size
p = 10;   % Number of parameters
K = 1000; % Number of Iterations per Simulation
N = 1000; % Number of Simulations

snr_values = [20; 30; 100];

for i = 1:size(snr_values,1)
    
    x_kcz = zeros(p, N);
    x_ls = zeros(p, N);
    err_kcz = zeros(K, N);
    err_ls = zeros(K, N);

    for n = 1:N
        x = rand(p, 1);
        H = rand(m, p);

        y = awgn(H*x, snr_values(i), 'measured');

        [x_kcz(:,n), err_kcz(:,n)] = kaczmarz(H, y, x, K);
        [x_ls(:,n), err_ls(:,n)] = least_squares(H, y, x);
    end

    avg_err_ls = 1/N * sum(err_ls, 2);
    avg_err_kcz = 1/N * sum(err_kcz, 2);

    figure;
    plot(10*log10(avg_err_ls));
    hold on;
    plot(10*log10(avg_err_kcz));
    legend("LS","Kaczmarz");
    xlabel("Iteration $k$",'Interpreter','latex');
    ylabel('Error Magnitude in dB');
    
    % Somehow this fixes the margin on the y-axis on exported images
    yl = ylim;
    ylim(yl);

    fname = sprintf("Kaczmarz_%ddB.pdf", snr_values(i));
    export(gcf, fname, "UE01", [6 6])
    close gcf;
end

