function plot_dtc_200hp(out)
% Plot the 200 HP DTC scenario results
t = out.tout;
wm = out.wm;          % rpm (already converted in model)
Te = out.Te;          % Nm
ia = out.ia;          % A
Vbus = out.Vbus;      % V
wref = out.wref;      % rpm (already converted in model)
Tqref = out.Tqref;    % Nm
% speeds already in rpm
wm_rpm = wm;
wref_rpm = wref;

%% Fig 1: speed (ref + actual) and torque (ref + actual) — two subplots
fig1 = figure('Name','DTC 200HP Speed & Torque','Position',[60 80 1000 700]);

subplot(2,1,1);
plot(t, wref_rpm, '--', 'Color',[0.5 0.5 0.5], 'LineWidth',1.2); hold on;
plot(t, wm_rpm, '-', 'Color',[0.00 0.45 0.74], 'LineWidth',1.6);
ylabel('Rotor speed (rpm)');
ylim([-100 650]);
grid on;
legend({'\omega_{ref}','\omega_m'},'Location','best');
title('DTC 200 HP: speed & torque — ref (dashed) vs actual (solid)');

subplot(2,1,2);
plot(t, Tqref, '--', 'Color',[0.6 0.2 0.6], 'LineWidth',1.0); hold on;
plot(t, Te, '-', 'Color',[0.85 0.10 0.10], 'LineWidth',1.3);
xlabel('Time (s)');
ylabel('Torque (N\cdotm)');
ylim([-1400 1400]);
grid on;
legend({'T_{ref}','T_e'},'Location','best');

%% Fig 2: DC bus voltage
fig2 = figure('Name','DTC DC Bus Voltage','Position',[80 100 1000 350]);
plot(t, Vbus, 'Color',[0.20 0.60 0.20], 'LineWidth',1.5);
xlabel('Time (s)'); ylabel('DC bus voltage (V)');
title('DC bus voltage regulation');
ylim([640 660]); grid on;
yline(650,'--k');

%% Fig 3: stator current (phase a)
fig3 = figure('Name','DTC Stator Current','Position',[100 120 1000 350]);
plot(t, ia, 'Color',[0.90 0.55 0.10], 'LineWidth',1.0);
xlabel('Time (s)'); ylabel('Stator current i_a (A)');
title('Motor stator current (phase a)');
grid on;

%% Fig 4: stator flux trajectory
pa = out.phis_d(:); pb = out.phis_q(:);
m = sqrt(pa.^2+pb.^2);
fig4 = figure('Name','DTC Flux Trajectory','Position',[120 140 650 600]);
plot(pa, pb, 'Color',[0.00 0.50 0.00], 'LineWidth',0.8); axis equal; grid on;
hold on; th=linspace(0,2*pi,200);
plot(mean(m)*cos(th), mean(m)*sin(th), '--', 'Color',[0.5 0.5 0.5]);
xlabel('\psi_{s\alpha} (V\cdots)'); ylabel('\psi_{s\beta} (V\cdots)');
title(sprintf('Stator flux trajectory (|\\psi|\\approx%.3f Wb)', mean(m)));
legend({'trajectory','reference circle'},'Location','best');

saveas(fig1,'exp3_dtc_200hp_speed_torque.png');
saveas(fig2,'exp3_dtc_200hp_dcbus.png');
saveas(fig3,'exp3_dtc_200hp_current.png');
saveas(fig4,'exp3_dtc_200hp_flux.png');
fprintf('Saved 4 figures.\n');
fprintf('Flux |psi| mean=%.4f Wb\n', mean(m));
fprintf('Speed final=%.1f rpm\n', wm_rpm(end));
end
