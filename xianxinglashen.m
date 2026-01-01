function [output1] = xianxinglashen(input1)

K = double(input1);
d1 = max(max(K));
[X1,Y1] = find (K == max(max(K)));
disp(d1);
disp([X1,Y1]);

d2 = min(min(K));
[X2,Y2] = find (K == min(min(K)));
disp(d2);
disp([X2,Y2]);

[h, w] =size(K);
z = zeros(h, w); %(行，列)

for i=1:h
    for j= 1:w
        z(i,j) = 255*(K(i,j)-d2)/(d1-d2); 
    end
end


output1 = uint8(z);
end