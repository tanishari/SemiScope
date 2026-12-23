clear;
clc;
close all;

% Experiment configuration
ledColor = "Green";
port = "/dev/ttyACM0";
baud = 115200;
N = 51;

% Connect to Arduino
s = serialport(port, baud, "Timeout", 25);
configureTerminator(s, "LF");
flush(s);

disp("Waiting for LED sweep...");

% Synchronize with start of sweep
while true
    line = strtrim(readline(s));

    if line == "DAC,Vs,Vled,Iled_uA"
        break;
    end
end

% Collect measurements
data = zeros(N, 4);

for k = 1:N
    line = readline(s);
    values = sscanf(char(line), "%f,%f,%f,%f");

    if numel(values) ~= 4
        clear s;
        error("Invalid measurement received.");
    end

    data(k,:) = values.';
end

clear s;

% Organize data
T = array2table(data, ...
    'VariableNames', {'DAC','Vs','Vled','Iled_uA'});

% Plot I-V curve
figure;
plot(T.Vled, T.Iled_uA, 'go-', ...
    'LineWidth', 1.5, 'MarkerSize', 4);

grid on;
xlabel('LED Voltage (V)');
ylabel('LED Current (\muA)');
title(ledColor + " LED Forward I-V Characteristics");

% Save measurements
writetable(T, ledColor + "_LED_measurements.csv");

disp("Sweep complete.");