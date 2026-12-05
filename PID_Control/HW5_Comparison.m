figure;

plot(out.theta_linear.Time, ...
     out.theta_linear.Data,'b','LineWidth',2);

hold on;

plot(out.theta_nonlinear.Time, ...
     out.theta_nonlinear.Data,'r--','LineWidth',2);

yline(0,'k:');

grid on;

xlabel('Time (s)');
ylabel('Theta (rad)');
title('Linear and Nonlinear Model Comparison');

legend('Linear','Nonlinear','Reference');

thetaL = out.theta_linear.Data;
thetaNL = out.theta_nonlinear.Data;

Error_linear = abs(thetaL(end))

Error_nonlinear = abs(thetaNL(end))

Overshoot_linear = 100*max(0,-min(thetaL))/0.01

Overshoot_nonlinear = 100*max(0,-min(thetaNL))/0.01

PID_filtered = pid(Kp,Ki,Kd,1/1000);

T_filtered = feedback(PID_filtered*G,1);

Stability = isstable(T_filtered)

Filtered_info = stepinfo(T_filtered)