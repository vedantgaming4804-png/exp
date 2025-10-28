clc; 
clear all; 
close all; 
m=input('enter the no. of messages ensambles:'); 
z=[]; 
h=0; l=0; 
display('enter the probabilities in descending order'); 
for i=1:m 
    fprintf('ensemble%d\n',i); 
    p(i)=input(''); 
end 
a(1)=0; 
for j = 2:m; 
    a(j)=a(j-1)+p(j-1); 
end 
for i=1:m 
    n(i)=ceil(-1*(log2(p(i)))); 
end 
for i=1:m 
    int=a(i); 
    z=[]; 
    for j=1:n(i) 
        frac=int*2; 
        c=floor(frac); 
        frac=frac-c; 
        z=[z c]; 
        int=frac; 
    end 
    fprintf('codeword%d',i); 
    display(z); 
end 
l=0; h=0;
for i=1:m 
    x=p(i)*n(i); 
    l=l+x; 
    x=p(i)*log2(1/p(i)); 
    h=h+x; 
end 
display(l); 
display(h); 
display(100*h/l);