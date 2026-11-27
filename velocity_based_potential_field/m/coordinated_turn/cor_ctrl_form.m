%% HARMONIC OSCILLATOR DYNAMICS
Ax = [0, 1; -1, 0]; Bx = [0; 1];
Ay = [0, 1; -1, 0]; By = [0; 1];
Ayaw = [0, 1; -1, 0]; Byaw = [0; 1];

A = blkdiag(Ax, Ay, Ayaw);
B = blkdiag(Bx, By, Byaw);

R = diag([1, 1, 1]);
Q = diag([18, 12, 18, 12, 18, 12]);

% compute Riccati Equation
[X,K,L] = icare(A,B,Q,R);

K(3,5:6) = 0;
K(K<10e-10) = 0;
% fprintf('INFO: Control gain K is\n'); disp(K);