delete(serialportfind);
clear all;
clc;

available_ports = serialportlist("available");

if isempty(available_ports)
    error('Device not found');
else
    port = available_ports(1);
end

baudrate = 9600;

try
    arduino = serialport(port, baudrate);
    configureTerminator(arduino, "CR/LF");
    flush(arduino);
catch
    error('Connection Failed');
end

figure('Name', 'Drone Radar System', 'Color', 'black');
h = polarplot(0, 0, 'r-o', 'LineWidth', 4, 'MarkerSize', 15);
ax = gca;
ax.ThetaZeroLocation = 'top';
ax.ThetaDir = 'clockwise';
ax.Color = 'black';
ax.GridColor = [0 0.5 0];
ax.RAxis.Visible = 'off';
rlim([0 1]);
title('System Ready...', 'Color', 'white', 'FontSize', 14);

mic_angles_deg = [120, 180, 240, 300, 0, 60];
mic_angles_rad = deg2rad(mic_angles_deg);

while true
    try
        if arduino.NumBytesAvailable > 0
            data = readline(arduino);
            mic_id = str2double(data);
            
            if ~isnan(mic_id)
                if mic_id >= 0 && mic_id <= 5
                    angle = mic_angles_rad(mic_id + 1);
                    set(h, 'ThetaData', [0, angle], 'RData', [0, 1]);
                    title(sprintf('⚠️ DRONE DETECTED! (Mic %d)', mic_id), 'Color', 'red', 'FontSize', 16, 'FontWeight', 'bold');
                    drawnow;
                end
            end
        end
    catch
    end
end