ik = imread('scene1.bmp');
i0 = double(ik);
a = youxiaogeshu(i0);
b = youxiaogeshu2(i0);
fprintf('a：%.4f\n', a);
fprintf('b：%.4f\n', b);

M = diyuzhi(b,i0);
imwrite(M,'M.bmp');
I0 = imread('M.bmp');

figure;
subplot(1,1,1),imshow(ik),title('原图');

figure;
subplot(1,1,1);
imhist(ik);
title('Histogram');
xlabel({'','','Gray value(0~255)'});
ylabel('Number of pixels');



figure;
subplot(3,2,1),imshow(ik),title('原图');
subplot(3,2,2);
imhist(ik);
subplot(3,2,3),imshow(I0),title('本文算法图像');
subplot(3,2,4);
imhist(I0);



u = xianxinglashen(i0);
imwrite(u,'u.bmp');
figure;
subplot(3,2,1),imshow(ik),title('原图');
subplot(3,2,2);
imhist(ik);
subplot(3,2,3),imshow(u),title('线性灰度拉伸图像');
subplot(3,2,4);
imhist(u);

%ip = double(ik)/255;
%HE0 = histeq(ip);
%HE = uint8(255*HE0);
HE = histeq(ik);
imwrite(HE,'HE.bmp');
figure;
subplot(3,2,1),imshow(ik),title('原图');
subplot(3,2,2);
imhist(ik);
subplot(3,2,3),imshow(HE),title('传统直方图均衡化图像');
subplot(3,2,4);
imhist(HE);



het = phistogram_8bit_gray(ik,480000,0);
imwrite(het,'het.bmp');
he1 = imread('het.bmp');
figure;
subplot(3,2,1),imshow(ik),title('原图');
subplot(3,2,2);
imhist(ik);
subplot(3,2,3),imshow(he1),title('自写传统直方图均衡化图像');
subplot(3,2,4);
imhist(he1);


%计算
% 读取图片
%img_gray = imread('I.tiff');
img_gray = ik;

% 计算信息熵
% img_gray = rgb2gray(img); % 转换为灰度图像
ent = entropy(img_gray);  % 计算信息熵
 
% 计算标准差
std_img = std2(img_gray); % 计算标准差
 
% 计算平均梯度
[grad_mag, ~] = imgradient(img_gray, 'prewitt'); % 计算梯度模长
mean_grad = mean(grad_mag(:))/sqrt (2); % 计算平均梯度
 
% 输出结果
fprintf('原图片的信息熵为：%.4f\n', ent);
fprintf('原图片的标准差为：%.4f\n', std_img);
fprintf('原图片的平均梯度为：%.4f\n', mean_grad);



%计算
% 读取图片
%img_gray2 = imread('T2.tiff');
img_gray2 = I0;

% 计算信息熵
ent2 = entropy(img_gray2);  % 计算信息熵
 
% 计算标准差
std_img2 = std2(img_gray2); % 计算标准差
 
% 计算平均梯度
[grad_mag2, ~] = imgradient(img_gray2, 'prewitt'); % 计算梯度模长
mean_grad2 = mean(grad_mag2(:))/sqrt (2); % 计算平均梯度
 
% 输出结果
fprintf('本文算法增强图片的信息熵为：%.4f\n', ent2);
fprintf('本文算法增强图片的标准差为：%.4f\n', std_img2);
fprintf('本文算法增强图片的平均梯度为：%.4f\n', mean_grad2);



%计算
% 读取图片
%img_gray3 = imread('W0.tiff');
img_gray3 = u;

% 计算信息熵
ent3 = entropy(img_gray3);  % 计算信息熵
 
% 计算标准差
std_img3 = std2(img_gray3); % 计算标准差
 
% 计算平均梯度
[grad_mag3, ~] = imgradient(img_gray3, 'prewitt'); % 计算梯度模长
mean_grad3 = mean(grad_mag3(:))/sqrt (2); % 计算平均梯度
 
% 输出结果
fprintf('线性灰度拉伸增强图片的信息熵为：%.4f\n', ent3);
fprintf('线性灰度拉伸增强图片的标准差为：%.4f\n', std_img3);
fprintf('线性灰度拉伸增强图片的平均梯度为：%.4f\n', mean_grad3);

%计算
% 读取图片
%img_gray4 = imread('W1.tiff');
img_gray4 = HE;

% 计算信息熵
ent4 = entropy(img_gray4);  % 计算信息熵
 
% 计算标准差
std_img4 = std2(img_gray4); % 计算标准差
 
% 计算平均梯度
[grad_mag4, ~] = imgradient(img_gray4, 'prewitt'); % 计算梯度模长
mean_grad4 = mean(grad_mag4(:))/sqrt (2); % 计算平均梯度
 
% 输出结果
fprintf('传统直方图均衡化图片的信息熵为：%.4f\n', ent4);
fprintf('传统直方图均衡化图片的标准差为：%.4f\n', std_img4);
fprintf('传统直方图均衡化图片的平均梯度为：%.4f\n', mean_grad4);


%计算
% 读取图片
%img_gray5 = imread('W1.tiff');
img_gray5 = he1;

% 计算信息熵
ent5 = entropy(img_gray5);  % 计算信息熵
 
% 计算标准差
std_img5 = std2(img_gray5); % 计算标准差
 
% 计算平均梯度
[grad_mag5, ~] = imgradient(img_gray5, 'prewitt'); % 计算梯度模长
mean_grad5 = mean(grad_mag5(:))/sqrt (2); % 计算平均梯度
 
% 输出结果
fprintf('自写传统直方图均衡化图片的信息熵为：%.4f\n', ent5);
fprintf('自写传统直方图均衡化图片的标准差为：%.4f\n', std_img5);
fprintf('自写传统直方图均衡化图片的平均梯度为：%.4f\n', mean_grad5);




d = min(min(ik))+1;
disp(d);
MS = diyuzhigaijin(b,d,i0);
imwrite(MS,'MS.bmp');
IS = imread('MS.bmp');

figure;
subplot(3,2,1),imshow(ik),title('原图');
subplot(3,2,2);
imhist(ik);
subplot(3,2,3),imshow(IS),title('本文继续改进算法图像');
subplot(3,2,4);
imhist(IS);


%计算
% 读取图片
%img_gray6 = imread('T2.tiff');
img_gray6 = IS;

% 计算信息熵
ent6 = entropy(img_gray6);  % 计算信息熵
 
% 计算标准差
std_img6 = std2(img_gray6); % 计算标准差
 
% 计算平均梯度
[grad_mag6, ~] = imgradient(img_gray6, 'prewitt'); % 计算梯度模长
mean_grad6 = mean(grad_mag6(:))/sqrt (2); % 计算平均梯度
 
% 输出结果
fprintf('本文继续改进算法增强图片的信息熵为：%.4f\n', ent6);
fprintf('本文继续改进算法增强图片的标准差为：%.4f\n', std_img6);
fprintf('本文继续改进算法增强图片的平均梯度为：%.4f\n', mean_grad6);




a1 = ik;
B1 = I0;
B2 = u;
B3 = HE;
B4 = he1;
B5 = IS;

C11 = psnr(a1, B1);%P1和I1必须大小相同。a1是原图，B1是处理后的
C12 = psnr(a1, B2);%P1和I1必须大小相同。a1是原图，B2是处理后的
C13 = psnr(a1, B3);%P1和I1必须大小相同。a1是原图，B3是处理后的
C14 = psnr(a1, B4);%P1和I1必须大小相同。a1是原图，B4是处理后的
C15 = psnr(a1, B5);%P1和I1必须大小相同。a1是原图，B4是处理后的
fprintf('本文算法增强图片的峰值信噪比为：%.4f\n', C11);
fprintf('线性灰度变换增强图片的峰值信噪比为：%.4f\n', C12);
fprintf('传统直方图均衡化图片的峰值信噪比为：%.4f\n', C13);
fprintf('自写传统直方图均衡化图片的峰值信噪比为：%.4f\n', C14);
fprintf('本文继续改进算法增强图片的峰值信噪比为：%.4f\n', C15);



r1 = max(max(M));
[x1,y1] = find (M == max(max(M)));
disp(r1);
disp([x1,y1]);

r2 = min(min(M));
[x2,y2] = find (M == min(min(M)));
disp(r2);
disp([x2,y2]);


r3 = max(max(I0));
[x3,y3] = find (I0 == max(max(I0)));
disp(r3);
disp([x3,y3]);

r4 = min(min(I0));
[x4,y4] = find (I0 == min(min(I0)));
disp(r4);
disp([x4,y4]);




r4 = max(max(MS));
[x4,y4] = find (MS == max(max(MS)));
disp(r4);
disp([x4,y4]);

r5 = min(min(MS));
[x5,y5] = find (MS == min(min(MS)));
disp(r5);
disp([x5,y5]);






figure;
subplot(1,1,1);
imhist(I0);
title('直方图');
xlabel({'','','灰度值(0~255)'});
ylabel('像素数(个)');

figure;
subplot(1,1,1);
imhist(u);
title('直方图');
xlabel({'','','灰度值(0~255)'});
ylabel('像素数(个)');

figure;
subplot(1,1,1);
imhist(HE);
title('直方图');
xlabel({'','','灰度值(0~255)'});
ylabel('像素数(个)');

figure;
subplot(1,1,1);
imhist(he1);
title('直方图');
xlabel({'','','灰度值(0~255)'});
ylabel('像素数(个)');

figure;
subplot(1,1,1);
imhist(IS);
title('直方图');
xlabel({'','','灰度值(0~255)'});
ylabel('像素数(个)');


