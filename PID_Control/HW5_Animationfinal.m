
t = out.theta_nonlinear.Time;
theta = out.theta_nonlinear.Data;

x = interp1(out.x_nonlinear.Time, ...
    out.x_nonlinear.Data,t);

figure;

for k = 1:5:length(t)

    clf;
    hold on;

    rectangle('Position',[x(k)-0.25,-0.2,0.5,0.2], ...
        'FaceColor','b');

    xp = x(k) + l*sin(theta(k));
    yp = l*cos(theta(k));

    plot([x(k) xp],[0 yp],'k','LineWidth',3);
    plot(xp,yp,'ro','MarkerSize',12, ...
        'MarkerFaceColor','r');

    plot([-10 10],[-0.2 -0.2],'k');

    axis equal;
    xlim([min(x)-2 max(x)+2]);
    ylim([-0.5 1.5]);
    grid on;

    title(['Time = ' num2str(t(k),'%.2f') ' s']);

    xlabel('Position (m)');
    ylabel('Height (m)');

    drawnow;
    pause(0.02);

end

