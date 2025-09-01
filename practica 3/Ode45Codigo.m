k1 = 16182;
k2 = 19000;
f  = 0;

x_ini  = [0; 0; 0; 0];
tiempo = [0 10];

entrada1 = @(t) 0.05*sin(0.5*pi*t);
entrada2 = @(t) 0.05*sin(20*pi*t);

[tiempo1, sol1] = ode45(@(t,x) susp(t,x,entrada1), tiempo, x_ini);
[tiempo2, sol2] = ode45(@(t,x) susp(t,x,entrada2), tiempo, x_ini);

figure;
plot(tiempo1, sol1(:,1), 'm--','LineWidth',1.2); hold on;
plot(tiempo1, sol1(:,3), 'k-','LineWidth',1.2);
title('Respuesta con z(t) = 0.05·sin(0.5πt)');
xlabel('Tiempo [s]'); ylabel('Desplazamiento [m]');
legend('Carro (x1)','Rueda (x2)','Location','best'); 
grid minor;

figure;
plot(tiempo2, sol2(:,1), 'g-.','LineWidth',1.2); hold on;
plot(tiempo2, sol2(:,3), 'c-','LineWidth',1.2);
title('Respuesta con z(t) = 0.05·sin(20πt)');
xlabel('Tiempo [s]'); ylabel('Desplazamiento [m]');
legend('Carro (x1)','Rueda (x2)','Location','best');
grid minor;

function dx = susp(t,x,z)
    m1 = 250;
    m2 = 35;
    b1 = 1000;
    b2 = 50;
    k1 = 16182;
    k2 = 19000;
    dx = zeros(4,1);
    dx(1) = x(2);
    dx(2) = (-k1*(x(1)-x(3)) - b1*(x(2)-x(4)))/m1;
    dx(3) = x(4);
    dx(4) = (k1*(x(1)-x(3)) + b1*(x(2)-x(4)) - k2*(x(3)-z(t)) - b2*(x(4)-0))/m2;
end
