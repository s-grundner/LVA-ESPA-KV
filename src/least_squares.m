function [x_ls, err] = least_squares(H, y, x)
    x_ls = H\y;
    err = norm(x-x_ls)^2;
end