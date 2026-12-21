clear; clc; close all;

% Connect to Arduino
s = serialport("/dev/ttyACM0", 115200, "Timeout", 20);
configureTerminator(s, "LF");
flush(s);

disp("Waiting for voltage sweep...");

% Wait for the beginning of a complete sweep
while true
    line = strtrim(readline(s));

    if strcmp(line, "DAC,Vs,Vd,Id_uA")
        break;
    end
end

% Collect 51 measurement points
data = zeros(51, 4);

for i = 1:51
    line = readline(s);
    values = sscanf(char(line), "%f,%f,%f,%f");

    if numel(values) ~= 4
        error("Invalid measurement received.");
    end

    data(i,:) = values.';
end

% Separate measurement variables
DAC = data(:,1);
Vs = data(:,2);
Vd = data(:,3);
Id = data(:,4);

% Plot diode characteristics
figure;
plot(Vd, Id, "bo-", "LineWidth", 1.5);
grid on;

xlabel("Diode Voltage (V)");
ylabel("Diode Current (\muA)");
title("1N4007 Forward I-V Characteristics");

% Save experimental results
T = table(DAC, Vs, Vd, Id);
writetable(T, "diode_measurements.csv");

disp("Measurement complete!");

% Close serial connection
clear s;