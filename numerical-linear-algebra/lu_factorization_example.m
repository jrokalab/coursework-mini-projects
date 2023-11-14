A=[1 3 2;3 5 4;2 4 6];
B=[1 0 1;2 2 2;3 4 5];
C=[2 1 3;3 2 3;3 1 0];
[La Ua]= LUFac(A)
[Lb Ub]= LUFac(B)
[Lc Uc]= LUFac(C)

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
