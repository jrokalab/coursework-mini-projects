%% Problem 4

%% Name: Jahnav Rokalaboina

%% ASU ID: 1222749060

%% (c)

%% Solving the equation numerically for M=4,8,16,32,64
M=[4,8,16,32,64];
for r=1:5
n= M(r)
in = 5;
fin = 60;
a = ones(n-1,1);  %Storing 4D Vectors
b = -2*ones(n-1,1);
c = ones(n-1,1);
d = zeros(n-1,1);
T = zeros(n,1);
T(n)=fin;
x=0:(1/n):1;

d(1)= ((-50/(n^2))*(sin(2*pi*(1/n))))-in;
d(n-1)=((-50/(n^2))*(sin(2*pi*((n-1)/n))))-fin;

for i=2:n-2
    d(i)=(-50/(n^2))*sin(2*pi*(i/n));
end

for j=2:n-1
    b(j)=b(j)-((a(j)/b(j-1))*c(j-1));
    d(j)=d(j)-((a(j)/b(j-1))*d(j-1));
end

T(n-1) = d(n-1)/b(n-1);

for k=n-2:-1:1
    T(k)=(1/b(k))*(d(k)-(c(k)*T(k+1)));
end
 NumSolution=[in;T]
 figure(r)
 plot(x,NumSolution)
 hold on
  V = zeros(n,1);
  V(n)=fin;
  for z=1:n+1
     V(z)=((50/(4*pi*pi))*sin(2*pi*x(z)))+(55*x(z))+5; %Analytical Solution Equation 
  end
  AnalyticalSol=V
  plot(x,V,'--')
  legend('Numerical','Analytical')
  title("M=",n)
  xlabel('X')
  ylabel('T')
 hold off
end
