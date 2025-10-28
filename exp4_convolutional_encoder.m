clc; clear all; close all; 
n = 7; 
K = 4;   
m = n - K; 
g0 = 1; g1 = 0; g2 = 1; g3 = 1; 
D = input('Enter the data (binary vector): '); 
D_pad = [D, zeros(1, m)]; 
S0 = 0; S1 = 0; S2 = 0; 
for i = 1:length(D_pad) 
    S0_old = S0; S1_old = S1; S2_old = S2; 
    S0 = xor(D_pad(i), S2_old);             
    S1 = xor(g1 & S2_old, S0_old);          
    S2 = xor(g2 & S2_old, S1_old);          
    fprintf('%d %d %d %d\n', D_pad(i), S2, S1, S0); 
end 
p = [S2, S1, S0]; 
c=[D,p]; 
disp('Code Bits ='); 
disp(c);