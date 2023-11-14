A= input('Enter the matrix:')
[L U]=LUFac(A)
Verify=L*U;
if Verify==A
    disp('The Factorisation is correct')
end
function [L U]=LUFac(A)
[n,m]=size(A);
L=eye(n);
U=A;
if n~=m
    error('The input is not a square matrix')
elseif n==m
for i=1:n-1
    for j=i:n-1
       L(j+1,i)=U(j+1,i)/U(i,i);
       U(j+1,:)=U(j+1,:)-((U(j+1,i)/U(i,i))*U(i,:));
    end
end
end
end
