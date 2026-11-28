clc; clear; close all;

%% ---------- Load Recovered and Reference Images ----------
[pt, rf1] = uigetfile('*.tif', 'Select the reference image');
rf = imread([rf1 pt]);
if size(rf,3)>1
    rf = rgb2gray(rf);
end
rf = im2double(rf);

[pt2, rf2] = uigetfile('*.tif', 'Select the recovered/encrypted image');
imrec = imread([rf2 pt2]);
if size(imrec,3)>1
    imrec = rgb2gray(imrec);
end
imrec = im2double(imrec);

% Resize to same dimensions
[M,N] = size(rf);
imrec = imresize(imrec, [M N]);

%% ---------- Compute Performance Metrics ----------
% 1) RMS Error
mse = sum(sum((rf-imrec).^2)) / (M*N);
rm = sqrt(mse);

% 2) Entropy
E = entropy(imrec);

% 3) Correlation Coefficient
CC = corr2(rf, imrec);

% 4) SSIM
[mssim, ssim_map] = ssim_index(rf, imrec);

% 5) PSNR
PSNR = 20*log10(255/sqrt(mse));

%% ---------- Display Metrics ----------
disp(['RMS Error: ', num2str(rm)]);
disp(['Entropy: ', num2str(E)]);
disp(['Correlation: ', num2str(CC)]);
disp(['SSIM: ', num2str(mssim)]);
disp(['PSNR: ', num2str(PSNR)]);

%% ---------- Performance Graph ----------
metrics = [rm, E, CC, mssim, PSNR];
metric_names = {'RMS Error', 'Entropy', 'Correlation', 'SSIM', 'PSNR'};

figure('Name','Image Performance Metrics','NumberTitle','off');
bar(metrics);
set(gca, 'XTickLabel', metric_names, 'FontSize',10);  % MATLAB 2013 compatible
ylabel('Metric Value');
title('Performance Metrics Comparison');
grid on;