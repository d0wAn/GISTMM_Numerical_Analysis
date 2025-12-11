% 최대 부피 상자 (겉넓이 64) - Symbolic
syms x y z lambda positive
V = x*y*z;                     % volume
S = 2*(x*y + y*z + z*x);       % surface area

L = V - lambda*(S - 64);       % Lagrangian
eqs = [diff(L,x)==0, diff(L,y)==0, diff(L,z)==0, S==64];
sol = solve(eqs,[x y z lambda],'real',true);

dims = double([sol.x sol.y sol.z]);  % [a a a]
a = dims(1);                          % 한 변의 길이
Vmax = double(subs(V,[x y z],[a a a]));

fprintf('Dimensions (cm): a = %.6f, %.6f, %.6f\n', dims(1), dims(2), dims(3));
fprintf('Max Volume (cm^3): %.6f\n', Vmax);