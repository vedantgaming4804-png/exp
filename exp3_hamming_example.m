clc; 
clear all; 
close all; 
disp('Parity Matrix'); 
P = [1 0 1; 0 1 1; 1 0 1; 1 1 1]; 
disp('Generator Matrix'); 
G = [eye(4), P]; 
disp('data'); 
D = [1 0 1 0]; 
disp('code'); 
C = mod(D * G, 2); 
disp('Error pattern'); 
E = [0 0 0 0 0 0 0]; 
disp('Received code'); 
R = mod(C + E, 2); 
disp('H Transpose'); 
HT = [P; eye(3)]; 
disp('Syndrome'); 
S = mod(R * HT, 2); 
if all(S == 0) 
    disp('There is no Error'); 
    D_Rx = C(1:4); 
else 
    disp('There is Error'); 
    [tf, index] = ismember(S, HT', 'rows'); 
    Error = zeros(1,7); 
    Error(index) = 1; 
    Corrected_R = mod(R + Error, 2); 
    D_Rx = Corrected_R(1:4); 
end