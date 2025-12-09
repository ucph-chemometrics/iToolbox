% function autosc performs autoscaling
% the second input file is scaled on the average and standard deviation of the first one
function[xnorm]=autosc(xtr,xtest)
if nargin==1
  x=xtr;
else
  x=[xtr;xtest];
end
[o,v]=size(x);
xnorm=(x-ones(o,1)*mean(xtr))./(ones(o,1)*std(xtr));
