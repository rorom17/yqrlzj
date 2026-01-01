function [outputima] = diyuzhigaijin(ia,d,ima)
%UNTITLED 此处显示有关此函数的摘要
%   此处显示详细说明
%outputArg1 = inputArg1;
%outputArg2 = inputArg2;


I = double(ima);
[height,width] = size(I);
s = zeros(1,2^8);



%%实现统计
for i = 1:1:height
    for j = 1:1:width           
        s(I(i,j)+1)=s(I(i,j)+1)+1;
    end
end


L = double(height*width)/255;
ai = ia;
%t = double(255-ai)/255;
t = double(ai)/255;


if(i==1)
    s(i) = t*double(s(i));
end


%for i = 1:1:2^8
for i = 2:1:2^8
    if(s(i)~=0)
        s(i) = t*double(s(i)) + L;
    else
        s(i) = s(i);
    end
    
end



q = double(s(d));
if(d==1)
    T = double(255-t);
else
    T = double(255-t-1);
end

for i = 1:1:2^8
    if(i==d)
        s(i) = 0;
    else
        if(s(i)~=0)
           s(i) = s(i) + q/T;
        else
           s(i) = s(i); 
        end
    end
    
end







p = zeros(1,2^8);
%%得到累积分布
p(1) = s(1);
for i = 2:1:2^8
    p(i) = p(i-1)+s(i);
end



%p(1) = double(0);

%for i = 1:1:2^8
%    if(i==0)
%       p(i) = 0;
%    else
%       p(i) = p(i);
%    end
%end


%对直方图进行判断，防止出现溢出
%如果不加平台，加入低平台后可能出现p(i)>height*width的情况
%for i = 1:1:2^8
%    if(p(i)>=height*width)
%        p(i) = height*width;
%    end
%end

%%得到累积分布概率

c = zeros(1,2^8);
for i = 1:1:2^8
    c(i) = p(i) / (height*width);
end

%c = p / (height*width);

%c = uint8((2^8-1).*c+0.5);
%c = uint8((2^8-1).*c);
%%实现映射
for i = 1:1:height
    for j=1:1:width
        I(i,j)=c(I(i,j)+1);
    end
end




outputima = I;
%imOut = double(I);


end