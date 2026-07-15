clear all
close all
clc


fullpathname = '/Users/kurtC06868/Desktop/Belt_Manuscript_v01/Supplemental_Materials_CODE/All_Data_Stratigraphic_Order_COMPOSITES-All.xlsx';
%fullpathname = '/Users/kurtC06868/Desktop/Belt_Code/All_Data_Stratigraphic_Order_COMPOSITES-W.xlsx';
%fullpathname = '/Users/kurtC06868/Desktop/Belt_Code/All_Data_Stratigraphic_Order_COMPOSITES-N.xlsx';
%fullpathname = '/Users/kurtC06868/Desktop/Belt_Code/All_Data_Stratigraphic_Order_COMPOSITES-S.xlsx';
%fullpathname = '/Users/kurtC06868/Desktop/Belt_Code/All_Data_Stratigraphic_Order_COMPOSITES-C.xlsx';
%fullpathname = '/Users/kurtC06868/Desktop/Belt_Code/All_Data_Stratigraphic_Order_COMPOSITES-E.xlsx';
%fullpathname = '/Users/kurtC06868/Desktop/Belt_Code/All_Data_Stratigraphic_Order_COMPOSITES-ALL_n_gtet_60.xlsx';



% Read in data
[numbers, text1, data] = xlsread(fullpathname);





xmin = 1000;
xmax = 4000;
xint = 1;
x = xmin:xint:xmax;
kern = 15;



N = length(data(1,:));

numbers(1,:) = [];

numbers(isnan(numbers))=0;





figure
hold on



box1=[1000 1000 1600 1600];
box2=[1600 1600 2500 2500];
box3=[2500 2500 4000 4000];

boxy=[-1 1 1 -1]*100;

%plot(x,y)
patch(box1,boxy,[244/255 198/255 143/255],'FaceAlpha',0.5,'EdgeColor', 'none')
patch(box2,boxy,[229/255 122/255 142/255],'FaceAlpha',0.5,'EdgeColor', 'none')
patch(box3,boxy,[206/255 52/255 150/255],'FaceAlpha',0.5,'EdgeColor', 'none')


base = 0;
for k = 1:N
	dist_data = nonzeros(numbers(:,k));
	
	kernel_dist_data(1:length(dist_data(:,1)),1) = kern;
	kde1=pdp5(dist_data(:,1),kernel_dist_data,xmin,xmax,xint);
	kde_out(:,k) = kde1;
	name_out(k,1) = data(1,k);
	kde1 = kde1*(1/(max(kde1)/(1/N)));
	patch([x,xmax,xmin], [kde1+base,min(kde1)+base,min(kde1)+base],'b')
	%hl1 = plot(x,kde1+base,'Color','k','LineWidth',2);
	n_tmp = length(dist_data(:,1));
	text(xmax, base + max(kde1)/2, strcat(name_out(k,1),'{ }','(n =','{ }',num2str(n_tmp),')'),'fontsize',12, 'horizontalAlignment', 'right')
	base = base + max(kde1) + .0005;
	%set(hl1,'linewidth',2)
	set(gca,'box','off')
	
end









xlabel('Age (Ma)','Color','k')
%ylabel('Probability','Color','k')
set(gca,'Ytick',[])

xlim([xmin xmax])
ylim([0 base])

set(gcf,'renderer','painters');



%%%% MDS



count = 1;
for j = 1:length(name_out)
	for k = 1:length(name_out)
		name_comp(count,1) = strcat(name_out(j,1), {' vs '}, name_out(k,1));
		Rsquared(j,k) = ((sum((kde_out(:,j) - mean(kde_out(:,j))).*(kde_out(:,k) - mean(kde_out(:,k)))))/(sqrt((sum((kde_out(:,j) - mean(kde_out(:,j)))...
			.*(kde_out(:,j) - mean(kde_out(:,j)))))*(sum((kde_out(:,k) - mean(kde_out(:,k))).*(kde_out(:,k) - mean(kde_out(:,k))))))))^2;
		count = count+1;
	end
end



[XY,stress,disparities] = mdscale_new(1-Rsquared,2,'Criterion','stress'); % 2D MDS plot and metric squared stress only
X=XY(:,1);
Y=XY(:,2);
dx = .01;
figure
hold on
for m = 1:length(name_out)
	scatter(X(m),Y(m),50, 'o', 'MarkerFaceColor','b','MarkerEdgeColor','black', 'linewidth', 2);
end
[rubbish,md] = sort(Rsquared,1,'descend');
text(X+dx,Y+dx,name_out, 'FontSize', 8, 'Interpreter', 'none', 'FontWeight', 'Bold');
set(gca,'FontSize',8)
xlabel('Dimension I')
ylabel('Dimension II')
%axis([-0.2 0.6 -0.15 0.35])
%xlim([-.2 0.6])
%ylim([-.2 0.4])


diss = 1-Rsquared;

dissimilarities=squareform(diss);
disp=squareform(disparities);
distances=pdist(XY);
high=max(distances);

[dum,ord] = sortrows([disp(:) dissimilarities(:)]);

figure
hold on
xlim([0 high+0.2]);
ylim([0 high+0.2]);
plot(dissimilarities, distances, 'bo')
plot(dissimilarities(ord),disp(ord),'r.-');
plot([0 high+0.2],[0 high+0.2],'k:');
xlabel('Dissimilarities');
ylabel('Distances/Disparities');
title(strcat('Shepard Plot, stress = ',num2str(stress)));
legend(gca,{'Distances' 'Disparities' '1:1'}, 'Location','NorthWest');
hold off






for i = 1:N
	perc_meso(i,1) = sum((numbers(:,i) > 1000) & (numbers(:,i) <= 1490)) / length(nonzeros(numbers(:,i))) * 100;
	perc_namg(i,1) = sum((numbers(:,i) > 1490) & (numbers(:,i) <= 1610)) / length(nonzeros(numbers(:,i))) * 100;	
	perc_paleolate(i,1) = sum((numbers(:,i) > 1610) & (numbers(:,i) <= 2000)) / length(nonzeros(numbers(:,i))) * 100;
	perc_paleoearly(i,1) = sum((numbers(:,i) > 2000) & (numbers(:,i) <= 2500)) / length(nonzeros(numbers(:,i))) * 100;
	perc_archean(i,1) = sum((numbers(:,i) > 2500) & (numbers(:,i) <= 4000)) / length(nonzeros(numbers(:,i))) * 100;
	perc_total(i,1) = perc_meso(i,1) + perc_namg(i,1) + perc_paleolate(i,1) + perc_paleoearly(i,1) + perc_archean(i,1);
	ntmp2(i,1) = length(nonzeros(numbers(:,i)));
end

yax = [1:1:N]';


figure
hold on
plot(perc_meso,yax)
plot(perc_meso+perc_namg,yax)
plot(perc_meso+perc_namg+perc_paleolate,yax)
plot(perc_meso+perc_namg+perc_paleolate+perc_paleoearly,yax)


for i = 1:max(yax)
	n_tmp = length(dist_data(:,1));
	text(100, yax(i,1), strcat(name_out(i,1),'{ }','(n =','{ }',num2str(ntmp2(i,1)),')'),'fontsize',12, 'horizontalAlignment', 'right')
end

plot(perc_meso,yax)
plot(perc_meso+perc_namg,yax)
plot(perc_meso+perc_namg+perc_paleolate,yax)
plot(perc_meso+perc_namg+perc_paleolate+perc_paleoearly,yax)




xlim([0 100])
ylim([1 N])




















