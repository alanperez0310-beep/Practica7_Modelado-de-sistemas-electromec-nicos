

function dx = motorDC(t, x, va, Ra, La, Ke, Kt, Jm, b)
    % Estados:
    % x(1) = i_a(t)  Corriente de armadura [A]
    % x(2) = ω_m(t)  Velocidad angular [rad/s]
    % x(3) = θ_m(t)  Posición angular [rad]

    ia = x(1);
    omega = x(2);

    % Ecuaciones diferenciales:
    % (1) Ecuación eléctrica 
    dia = (1/La) * (va - Ra*ia - Ke*omega);

    % (2) Ecuación mecánica
    domega = (1/Jm) * (Kt*ia - b*omega);

    % (3) Relación cinemática
    dtheta = omega;

    % Vector de derivadas
    dx = [dia; domega; dtheta];
end
