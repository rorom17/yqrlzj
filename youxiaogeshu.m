function [outputArg1] = youxiaogeshu(inputArg1)

I = inputArg1;
[height,width] = size(I);
s = zeros(1,2^8);

%%实现统计
for i = 1:1:height
    for j = 1:1:width           
        s(I(i,j)+1)=s(I(i,j)+1)+1;
    end
end

%%统计有效灰度个数
num = 0;
%for i = 1:1:2^8


%                 2开始
for i = 2:1:2^8
    if(s(i)~=0)
        num = num + 1;
    end
end

%num1 = height*width/num;

%[m,p] = max(s);

%outputArg1 = (num1 +m)/2;
%outputArg1 = uint16((num1 +m)/2);

%outputArg1 = double((2*num1 +m)/3);
outputArg1 = double(num);

end