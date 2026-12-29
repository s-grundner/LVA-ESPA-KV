function [x_hat, err] = kaczmarz(H, y, x_true, K)

    [m, p] = size(H);
    x_hat = zeros(p, 1);
    err = zeros(K, 1);
    
    for k = 1:K
        k_corner = mod(k - 1, m) + 1;
        h = H(k_corner, :).';
        mu = norm(h)^(-2);

        x_hat = x_hat + mu * h * (y(k_corner) - h' * x_hat);
        err(k) = norm(x_true - x_hat)^2;
    end
end
