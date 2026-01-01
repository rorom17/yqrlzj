function imOut = phistogram_8bit_gray(imPri,highPlateau,lowPlateau)
%imPri为8bit灰度图像
%highPlateau为PHE的高平台值
%lowPlateau为PHE的低平台值
%imOut为校正后输出的8bit图像

I = double(imPri);
[height,width] = size(I);
s = zeros(1,2^8);



%figure;
%subplot(2,2,1);
%imshow(I);      %显示原图像
%title('原图像');
%subplot(2,2,2);
%imhist(I);      %显示原图像hist
%title('原图像hist');




%%实现统计
for i = 1:1:height
    for j = 1:1:width           
        s(I(i,j)+1)=s(I(i,j)+1)+1;
    end
end

%加入高低平台，也就是对直方图值作一个判断，大于高平台值时，令其等于高平台值
%小于低平台值时，令其等于低平台值
for i = 1:1:2^8
    if s(i)>=highPlateau
        s(i) = highPlateau;
    elseif s(i)<=lowPlateau
        s(i) = lowPlateau;
    else
        s(i) = s(i);
    end
end

p = zeros(1,2^8);
%%得到累积分布
p(1) = s(1);
for i = 2:1:2^8
    p(i) = p(i-1)+s(i);
end

%对直方图进行判断，防止出现溢出
%如果不加平台，加入低平台后可能出现p(i)>height*width的情况
for i = 1:1:2^8
    if(p(i)>=height*width)
        p(i) = height*width;
    end
end

%%得到累积分布概率
c = p / (height*width);
%c = uint8((2^8-1).*c+0.5);
%c = uint8((2^8-1).*c);
%%实现映射
for i = 1:1:height
    for j=1:1:width
        I(i,j)=c(I(i,j)+1);
    end
end



%subplot(2,2,3);
%imshow(I);  %显示均衡后图像
%title('均衡后图像');
%subplot(2,2,4);
%imhist(I);  %显示均衡后图像hist
%title('均衡后图像hist');


imOut = I;
%imOut = double(I);

end
