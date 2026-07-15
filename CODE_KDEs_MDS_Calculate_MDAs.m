clear all
close all
clc

%[filename pathname] = uigetfile({'*'},'File Selector'); %load the supplemental file with zircon age eHfT data

% if ispc == 1
% 	fullpathname = char(strcat(pathname, '\', filename));
% end
% if ismac == 1
% 	fullpathname = char(strcat(pathname, '/', filename));
% end

fullpathname = '/Users/kurtC06868/Desktop/Belt_Manuscript_v01/Belt-DB_2025-08-08.xlsx';

% Read in data
[numbers, text1, data] = xlsread(fullpathname,'All_Data');












xmin = 1000;
xmax = 4000;
xint = 1;
x = xmin:xint:xmax;
kern = 15;

















locs = contains(string(data(:,1)),'Reference');

idxs = find(locs==1);

for i = 1:length(idxs)
	name(i,1) = data(idxs(i,1)+1,2);
end

for i = 1:length(idxs)
	Formation(i,1) = data(idxs(i,1)+1,5);
end

for i = 1:length(idxs)
	Group(i,1) = data(idxs(i,1)+1,6);
end

for i = 1:length(idxs)
	Region(i,1) = data(idxs(i,1)+1,7);
end

for i = 1:length(idxs)
	StudyName(i,1) = data(idxs(i,1)+1,8);
end

for i = 1:length(idxs)
	StratOrder(i,1) = data(idxs(i,1)+1,9);
end

		
idx_start = idxs + 1;
idx_end = idxs - 2;
idx_end(1) = [];
idx_end(length(idx_end)+1,1) = length(data(:,1));

n = idx_end - idx_start + 1;
N = length(idx_end);
n_max = max(n);








data_cols = zeros(n_max,N);
for i = 1:N
	data_cols(1:n(i),i) = cell2num(data(idx_start(i):idx_end(i),28));
end

for i = 1:N
	data_cols(1:n(i),i) = sort(nonzeros(data_cols(:,i)));
end

data_cols(isnan(data_cols))=0;

for i = 1:N
	n_unfiltered(i,1) = length(nonzeros(data_cols(:,i)));
end









data_cols_filtered_t = zeros(n_max,N);
for i = 1:N
	data_cols_filtered_t(1:n(i),i) = cell2num(data(idx_start(i):idx_end(i),35));
end

data_cols_filtered_t(isnan(data_cols_filtered_t))=0;

for i = 1:N
	n_filtered(i,1) = length(nonzeros(data_cols_filtered_t(:,i)));
end

data_cols_filtered = zeros(max(n_filtered),N);
for i = 1:N
	data_cols_filtered(1:n_filtered(i),i) = sort(nonzeros(data_cols_filtered_t(:,i)));
end

data_cols_filtered(isnan(data_cols_filtered))=0;













%{

%%% Histograms sample size

figure
hold on
histo_unfiltered = histogram(nonzeros(n_unfiltered));
histo_unfiltered.BinWidth = 5;
plot([mean(n_unfiltered) mean(n_unfiltered)], [0 16], 'linewidth', 3, 'color', 'r')
title('Unfiltered data')
ylabel('Number')
xlabel('Sample size (n)')
xlim([0 300])
ylim([0 16])

figure
hold on
histo_filtered = histogram(nonzeros(n_filtered));
histo_filtered.BinWidth = 5;
plot([mean(n_filtered) mean(n_filtered)], [0 16], 'linewidth', 3, 'color', 'r')
%title('Filtered data (10% Discordance, 5% Rev. Discordance, 10% Uncertainty (2s)')
%title('Filtered data (20% Discordance, 10% Rev. Discordance, 20% Uncertainty (2s)')
ylabel('Number')
xlabel('Sample size (n)')
xlim([0 300])
ylim([0 16])

%}











% Sorted and stacked KDEs

for k = 1:N
	%if n_filtered(k) > 50
		%if strmatch(Group(k,1),'Middle Belt')
			%if strmatch(Region(k,1),'C')
				if cell2num(StratOrder(k,1)) >= 154 && cell2num(StratOrder(k,1)) <= 164
					if sum(data_cols_filtered(:,k)) > 1
						dist_data_sel(:,k) = data_cols_filtered(:,k);
						name_sel(k,1) = StudyName(k,1);
						stratnum_out(k,1) = StratOrder(k,1);
					end
				end
			%end
		%end
	%end
end

name_sel = name_sel(~cellfun('isempty',name_sel));
stratnum_out = stratnum_out(~cellfun('isempty',stratnum_out));
dist_data_sel(:,all(dist_data_sel == 0))=[]; % removes column if the entire column is zero

stratnum_out = cell2num(stratnum_out);
[~,sortIdx0] = sort(stratnum_out);



figure

box1=[1000 1000 1600 1600];
box2=[1600 1600 2500 2500];
box3=[2500 2500 4000 4000];

boxy=[-1 1 1 -1]*100;

%plot(x,y)
patch(box1,boxy,[244/255 198/255 143/255],'FaceAlpha',0.5,'EdgeColor', 'none')
patch(box2,boxy,[229/255 122/255 142/255],'FaceAlpha',0.5,'EdgeColor', 'none')
patch(box3,boxy,[206/255 52/255 150/255],'FaceAlpha',0.5,'EdgeColor', 'none')

hold on
base = 0;
for k = 1:length(name_sel)
	dist_data = nonzeros(dist_data_sel(:,sortIdx0(k)));
	data_out_strat_order(:,k) = dist_data_sel(:,sortIdx0(k));
	kernel_dist_data(1:length(dist_data(:,1)),1) = kern;
	kde1=pdp5(dist_data(:,1),kernel_dist_data,xmin,xmax,xint);
	kde_out(:,k) = kde1;
	name_out(k,1) = name_sel(sortIdx0(k),1);
	kde1 = kde1*(1/(max(kde1)/(1/N)));
	patch([x,xmax,xmin], [kde1+base,min(kde1)+base,min(kde1)+base],'b')
	%hl1 = plot(x,kde1+base,'Color','k','LineWidth',2);
	n_tmp = length(dist_data(:,1));
	text(xmax, base + max(kde1)/2, strcat(name_sel(sortIdx0(k),1),'{ }','(n =','{ }',num2str(n_tmp),')'),'fontsize',12, 'horizontalAlignment', 'right')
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

diss = 1-Rsquared;

[XY,stress,disparities] = mdscale_new(diss,2,'Criterion','stress'); % 2D MDS plot and metric squared stress only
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

%[rubbish,sort_index] = sort(diss,1,'ascend');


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










%%%%%%%%%% MDAs




data_cols_filtered_t_unc = zeros(max(n_filtered),N*2);
for i = 1:N
	data_cols_filtered_t_unc(1:n(i),i*2-1:i*2) = cell2num(data(idx_start(i):idx_end(i),35:36));
end

data_cols_filtered_t_unc(isnan(data_cols_filtered_t_unc))=0;

data_cols_filtered_unc = zeros(max(n_filtered),N*2);
for i = 1:N 
	tmp = data_cols_filtered_t_unc(:,i*2-1:i*2);
	tmp=tmp(any(tmp,2),any(tmp,1));
	data_cols_filtered_unc(1:n_filtered(i),i*2-1:i*2) = sortrows(tmp);
end

%data_cols_filtered(isnan(data_cols_filtered))=0;



for k = 1:N
	
	dist_data = data_cols_filtered_unc(:,k*2-1:k*2);
	dist_data=dist_data(any(dist_data,2),any(dist_data,1));
	
	
	if isempty(dist_data) == 0
		
		dist_data(:,2)=dist_data(:,2)./2; % make 1s since all calcs below assume 1s input
		
		% Make PDP
		xint = 0.1;
		x=0:xint:4500;
		pdp = pdp5(dist_data(:,1),dist_data(:,2),0,4500,xint); %1 sigma pdp input data
		pdp = pdp/1/sum(pdp); % normalize pdp to 1
		
		% Youngest single grain (YSG)
		YSG_hi_tmp = dist_data(:,1) + 2*dist_data(:,2);
		[~,sortIdx0] = sort(YSG_hi_tmp);
		dist_data_sort0 = dist_data(sortIdx0,:);
		YSG = dist_data_sort0(1,1);
		YSG_1s = dist_data_sort0(1,2);
		YSG_2s = 2*dist_data_sort0(1,2);
		
		%Youngest graphical peak (YPP) modified 2025-05-19
		
		[pks,locs] = findpeaks(pdp,x);
		[~,locsP] = findpeaks(-pdp);
		
		if isempty(locsP) == 1
			f0 = fit(x',pdp','gauss1');
			f0_mode = f0.b1;
			f0_1s = f0.c1/sqrt(2);
			f0_2s = f0_1s*2;
			f0hat = feval(f0,x);
			f0_mode_lo = f0_mode - f0_2s;
			f0_mode_hi = f0_mode + f0_2s;
		end
		
		mode_req = 2;
		
		if isempty(locsP) == 0
			for i = 1:length(locs)
				[YPP_val(i,1),~] = min(abs(locs(1,i)-x(locsP)));
			end
			
			YPP_min_lo = locs' - YPP_val;
			YPP_min_hi = locs' + YPP_val;
			
			for i = 1:length(locs)
				[~,YPP_min_lo_idx(i,1)] = min(abs(YPP_min_lo(i,1)-x));
				[~,YPP_min_hi_idx(i,1)] = min(abs(YPP_min_hi(i,1)-x));
			end
		end
		
		if isempty(locsP) == 1
			for i = 1:length(locs)
				[~,YPP_min_lo_idx(i,1)] = min(abs(f0_mode_lo-x));
				[~,YPP_min_hi_idx(i,1)] = min(abs(f0_mode_hi-x));
			end
		end
		
		%figure % for QC of gaussian decomposition
		%hold on
		for i = 1:length(locs)
			f = fit(x(1,YPP_min_lo_idx(i,1):YPP_min_hi_idx(i,1))',pdp(1,YPP_min_lo_idx(i,1):YPP_min_hi_idx(i,1))','gauss1');
			f_mode(i,1) = f.b1;
			f_1s(i,1) = f.c1/sqrt(2);
			f_2s(i,1) = f_1s(i,1)*2;
			fhat = feval(f,x);
			f_mode_lo(i,1) = f_mode(i,1) - f_2s(i,1);
			f_mode_hi(i,1) = f_mode(i,1) + f_2s(i,1);
			%plot(x,fhat)
		end
		
		YPP_dist_hi = dist_data(:,1) + 2*dist_data(:,2);
		YPP_dist_lo = dist_data(:,1) - 2*dist_data(:,2);
		
		for i = 1:length(locs)
			YPP_idx(:,i) = YPP_dist_hi > f_mode_lo(i,1) & f_mode_hi(i,1) > YPP_dist_hi |...
				YPP_dist_lo > f_mode_lo(i,1) & f_mode_hi(i,1) > YPP_dist_lo |...
				dist_data(:,1) > f_mode_lo(i,1) & f_mode_hi(i,1) > dist_data(:,1) |...
				f_mode_lo(i,1) < YPP_dist_hi & f_mode_hi(i,1) > YPP_dist_lo;
			if sum(YPP_idx(:,i)) >= mode_req
				break
			end
		end
		
		f_mode_idx = i;
		YPP = f_mode(f_mode_idx,1);
		
		
		%Youngest Gaussian Fit of PDP (YGF)
		
		
		i = f_mode_idx;
		f = fit(x(1,YPP_min_lo_idx(i,1):YPP_min_hi_idx(i,1))',pdp(1,YPP_min_lo_idx(i,1):YPP_min_hi_idx(i,1))','gauss1');
		YGF = f.b1;
		YGF_1s = f.c1/sqrt(2);
		YGF_2s = YGF_1s*2;
		x32 = [0:0.1:4500];
		Yhat = feval(f,x32);
		
		% Youngest grain cluster at 1s (YGC1s)
		
		
		YGC1s_hi_tmp = dist_data(:,1) + dist_data(:,2);
		
		[~,sortIdx1] = sort(YGC1s_hi_tmp);
		dist_data_sort1 = dist_data(sortIdx1,:);
		YGC1s_hi = dist_data_sort1(:,1) + dist_data_sort1(:,2);
		YGC1s_lo = dist_data_sort1(:,1) - dist_data_sort1(:,2);
		
		
		for i = 1:length(dist_data_sort1(:,1))
			YGC1s_lo_LT(i,1) = YGC1s_lo(i,1) < YGC1s_hi(1,1);
		end
		for i = 1:length(YGC1s_lo_LT)
			if YGC1s_lo_LT(i,1) == 0
				break
			end
		end
		YGC1s_data = dist_data_sort1(1:i-1,:);
		
		
		if YGC1s_data ~= 0
			[YGC1s,YGC1s_1s,YGC1s_2s,YGC1s_mswd] = wm(YGC1s_data);
		else
			YGC1s = 0;
			YGC1s_1s = 0;
			YGC1s_2s = 0;
			YGC1s_mswd = 0;
		end
		
		
		
		
		
		% Youngest grain cluster at 2s (YGC2s)
		
		YGC2s_hi_tmp = dist_data(:,1) + 2*dist_data(:,2);
		
		[~,sortIdx2] = sort(YGC2s_hi_tmp);
		dist_data_sort2 = dist_data(sortIdx2,:);
		YGC2s_hi = dist_data_sort2(:,1) + 2*dist_data_sort2(:,2);
		YGC2s_lo = dist_data_sort2(:,1) - 2*dist_data_sort2(:,2);
		
		for i = 1:length(dist_data_sort2(:,1))
			YGC2s_lo_LT(i,1) = YGC2s_lo(i,1) < YGC2s_hi(1,1);
		end
		for i = 1:length(YGC2s_lo_LT)
			if YGC2s_lo_LT(i,1) == 0
				break
			end
		end
		YGC2s_data = dist_data_sort2(1:i-1,:);
		
		
		
		if length(YGC2s_data(:,1)) > 2
			[YGC2s,YGC2s_1s,YGC2s_2s,YGC2s_mswd] = wm(YGC2s_data);
		else
			YGC2s = 0;
			YGC2s_1s = 0;
			YGC2s_2s = 0;
			YGC2s_mswd = 0;
		end
		
		
		
		% Youngest three zircons (Y3Zo)
		
		Y3Zo_data = YGC2s_data;
		
		if length(YGC2s_data(:,1)) > 2
			Y3Zo_data = YGC2s_data(1:3,:);
			[Y3Zo,Y3Zo_1s,Y3Zo_2s,Y3Zo_mswd]  = wm(Y3Zo_data);
		else
			Y3Zo = 0;
			Y3Zo_1s = 0;
			Y3Zo_2s = 0;
			Y3Zo_mswd = 0;
		end
		
		
		% Youngest three zircons (Y3Za)
		
		Y3Za_data = dist_data(1:3,:);
		[Y3Za,Y3Za_1s,Y3Za_2s,Y3Za_mswd]  = wm(Y3Za_data);
		
		
		
		% Tau method (Barbeau et al., 2009)
		
		
		
		mode_req = 2;
		
		for i = 1:length(locs)
			TAU_idx(:,i) = dist_data(:,1) > f_mode_lo(i,1) & f_mode_hi(i,1) > dist_data(:,1);
			if sum(TAU_idx(:,i)) >= mode_req
				break
			end
		end
		TAU_data = dist_data(TAU_idx(:,i),:);
		if length(TAU_data(:,1)) >= mode_req
			[TAU,TAU_1s,TAU_2s,TAU_mswd]  = wm(TAU_data);
		else
			TAU = 0;
			TAU_1s = 0;
			TAU_2s = 0;
			TAU_mswd = 0;
		end
		
		
		
		
		% Youngest Statistical Population (YSP)
		
		dist_data_sort3 = dist_data;
		
		
		for i = 1:length(dist_data_sort3(:,1))-1
			YSP_data = dist_data_sort3(1:i+1,:);
			[YSP_wm(i,1),YSP_1s(i,1),YSP_2s(i,1),YSP_mswdt(i,1)] = wm(YSP_data);
		end
		YSP_sub = 1 - YSP_mswdt;
		[~,YSP_idx] = min(abs((YSP_sub)));
		YSP = YSP_wm(YSP_idx,1);
		YSP_1s = YSP_1s(YSP_idx,1);
		YSP_2s = YSP_2s(YSP_idx,1);
		YSP_mswd = YSP_mswdt(YSP_idx,1);
		
		
		MDAs(k,:) = [YSG,YSG_2s,	YPP,	YGF,YGF_2s,	YGC1s,YGC1s_2s,length(YGC1s_data(:,1)),YGC1s_mswd,	YGC2s,YGC2s_2s,length(YGC2s_data(:,1)),YGC2s_mswd, ...
			Y3Zo,Y3Zo_2s,length(Y3Zo_data(:,1)),Y3Zo_mswd, 	Y3Za,Y3Za_2s,length(Y3Za_data(:,1)),Y3Za_mswd, 	TAU,TAU_2s,length(TAU_data(:,1)),TAU_mswd, ...
			YSP,YSP_2s,YSP_idx+1,YSP_mswd];
		
		
		
		clearvars -except MDAs data_cols data_cols_filtered data_cols_filtered_t data_cols_filtered_t_unc data_cols_filtered_unc data
		
	end
	
end


































