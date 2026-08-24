% Parameters
mu = 0;                 % Mean
sigma = 1;              % Standard deviation
num_samples = 10000;    % Number of samples

% Generate Gaussian distributed data
data = mu + sigma * randn(num_samples, 1);

% Plot Empirical PDF
figure;
subplot(3, 1, 1);
hold on;

% Empirical PDF with histogram
h = histogram(data, 50, 'Normalization', 'pdf', 'FaceColor', 'b', 'FaceAlpha', 0.5, 'EdgeColor', 'none');
bin_centers = h.BinEdges(1:end-1) + h.BinWidth / 2;  % Bin centers for plotting
pdf_empirical = h.Values;  % Get normalized histogram values

% Theoretical PDF using normpdf
x_theory = linspace(min(data), max(data), 1000);
pdf_theory = normpdf(x_theory, mu, sigma);
plot(x_theory, pdf_theory, 'r--', 'DisplayName', 'Theoretical PDF');

title('Empirical and Theoretical PDF');
xlabel('x');
ylabel('PDF');
legend;
hold off;

% Plot Empirical CDF
subplot(3, 1, 2);
hold on;

% Empirical CDF using the same histogram
cdf_empirical = cumsum(pdf_empirical) * h.BinWidth;  % Cumulative sum for empirical CDF
plot(bin_centers, cdf_empirical, 'b', 'DisplayName', 'Empirical CDF');

% Theoretical CDF using normcdf
cdf_theory = normcdf(x_theory, mu, sigma);
plot(x_theory, cdf_theory, 'r--', 'DisplayName', 'Theoretical CDF');

title('Empirical and Theoretical CDF');
xlabel('x');
ylabel('CDF');
legend;
hold off;

% Define epsilon values for bounds on probability |X| < epsilon
eps = 0.5:0.5:5;

% Calculate empirical probabilities, Chebyshev, and Chernoff bounds
X = data;  % Use the generated data
emp_prob = zeros(size(eps));  % Preallocate array for empirical probabilities
for i = 1:length(eps)
    emp_prob(i) = mean(abs(X) < eps(i));  % Probability that |X| < epsilon
end

cheb_bound = 1 - (1 ./ (eps.^2));  % Chebyshev bound
chern_bound = 1 - 2 * exp(-(eps.^2) / 2);  % Chernoff bound

% Plot empirical probability, Chebyshev, and Chernoff bounds
subplot(3, 1, 3);
plot(eps, emp_prob, 'r', 'DisplayName', 'Empirical Probability');  % Plot empirical probability
hold on;
plot(eps, cheb_bound, 'b', 'DisplayName', 'Chebyshev Bound');      % Plot Chebyshev bound
plot(eps, chern_bound, 'g', 'DisplayName', 'Chernoff Bound');      % Plot Chernoff bound
xlabel('\epsilon'); ylabel('Probability');                        % Label x and y axes
title('Empirical Probability and Theoretical Bounds');             % Title of the figure
legend;                                                            % Display the legend
hold off;
