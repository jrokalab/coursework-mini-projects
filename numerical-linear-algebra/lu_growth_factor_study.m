N = [10 100 200 300 400 500 1000 2000];
TimeMyCode=zeros(1,length(N));
TimeInbltCode=zeros(1,length(N));
for q=1:length(N)
    tic
    [L U]= LUFac(rand(N(q)));
    TimeMyCode(q)=toc;
end
TimeMyCode
for z=1:length(N)
    tic
    [L U]= lu(rand(N(z)));
    TimeInbltCode(z)=toc;
end
TimeInbltCode
plot(N,TimeInbltCode,"r-")
hold on
plot(N,TimeMyCode,"b-")
hold off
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