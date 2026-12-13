%% Part 1: Signal Modulation and Multiplexing
% Parameters
Fs = 2.4e6; % Sampling frequency (2.4 MHz)
T = 10;     % Signal duration (10 seconds)
t = 0:1/Fs:T-1/Fs; % Time vector
fc = [100e3, 300e3, 500e3]; % Carrier frequencies (100 kHz, 300 kHz, 500 kHz)

% Generate source signals
s1 = cos(2*pi*1e3*t); % Tone signal 1 (1 kHz)
s2 = cos(2*pi*2e3*t); % Tone signal 2 (2 kHz)
s3 = cos(2*pi*3e3*t); % Tone signal 3 (3 kHz)

% AM Modulation
mu = 1; Ac = 1;
x1 = Ac * (1 + mu * s1) .* cos(2*pi*fc(1)*t);

% DSB Modulation
x2 = Ac * s2 .* cos(2*pi*fc(2)*t);

% FM Modulation
kf = 2*pi*100e3; % Frequency deviation constant (100 kHz)
x3 = Ac * cos(2*pi*fc(3)*t + kf * cumsum(s3)/Fs);

% Combine the signals
x_combined = x1 + x2 + x3;

% Save combined signal to file
save('project.mat', 'x_combined', 'Fs', 'fc');


%% Part 2: Signal Transmission (Visualization)
