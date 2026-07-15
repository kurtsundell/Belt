clear all
close all
clc

load MDA_data




YSP = cell2num(data(2:end,40));
YSP_2s = cell2num(data(2:end,41));

YGC1s = cell2num(data(2:end,20));
YGC1s_2s = cell2num(data(2:end,21));





yax = [1:1:157]';







figure
hold on


ppp2 = plot([(YGC1s(1:103,1)+YGC1s_2s(1:103,1))'; (YGC1s(1:103,1)-YGC1s_2s(1:103,1))'], [yax(1:103,1)'; yax(1:103,1)'], '-r', 'Color', [1 0 0 0.3], 'LineWidth',5); % Error bars, nicer than the errorbar function
ppp2 = plot([(YGC1s(152:157,1)+YGC1s_2s(152:157,1))'; (YGC1s(152:157,1)-YGC1s_2s(152:157,1))'], [yax(104:109,1)'; yax(104:109,1)'], '-r', 'Color', [1 0 0 0.3], 'LineWidth',5); % Error bars, nicer than the errorbar function

%ppp2 = plot([(YSP(1:103,1)+YSP_2s(1:103,1))'; (YSP(1:103,1)-YSP_2s(1:103,1))'], [yax(1:103,1)'; yax(1:103,1)'], '-r', 'Color', [0 0 1 0.7], 'LineWidth',5); % Error bars, nicer than the errorbar function
%ppp2 = plot([(YSP(152:157,1)+YSP_2s(152:157,1))'; (YSP(152:157,1)-YSP_2s(152:157,1))'], [yax(104:109,1)'; yax(104:109,1)'], '-r', 'Color', [0 0 1 0.7], 'LineWidth',5); % Error bars, nicer than the errorbar function



scatter(YGC1s(1:103,1), yax(1:103,1), 100, 'filled','d', 'markeredgecolor','k','markerfacecolor','r','linewidth',1)
scatter(YGC1s(152:157,1), yax(104:109,1), 100, 'filled','d', 'markeredgecolor','k','markerfacecolor','r','linewidth',1)

%scatter(YSP(1:103,1), yax(1:103,1), 100, 'filled','s', 'markeredgecolor','k','markerfacecolor','b','linewidth',1)
%scatter(YSP(152:157,1), yax(104:109,1), 100, 'filled','s', 'markeredgecolor','k','markerfacecolor','b','linewidth',1)



facealpha = .6;

xmin = 1000;
xmax = 2000;


%depo_LowerBelt =[1465 1465 1470 1470];
%depo_LowerBeltxy = [1 6 6 1];
%patch(depo_LowerBelt,depo_LowerBeltxy,'k','FaceAlpha',facealpha,'EdgeColor', 'none')
plot([xmin xmax], [6.5 6.5], 'k')
text(xmax-10, 0.5, 'Pre-Belt','fontsize',12, 'horizontalAlignment', 'right')

depo_LowerBelt =[1465 1465 1470 1470];
depo_LowerBeltxy = [6.5 34.5 34.5 6.5];
patch(depo_LowerBelt,depo_LowerBeltxy,'k','FaceAlpha',facealpha,'EdgeColor', 'none')
plot([xmin xmax], [34.5 34.5], 'k')
text(xmax-10, 7.5, 'Lower Belt','fontsize',12, 'horizontalAlignment', 'right')

depo_Ravalli =[1460 1460 1465 1465];
depo_Ravallixy = [34.5 50.5 50.5 34.5];
patch(depo_Ravalli,depo_Ravallixy,'k','FaceAlpha',facealpha,'EdgeColor', 'none')
plot([xmin xmax], [50.5 50.5], 'k')
text(xmax-10, 35.5, 'Ravalli Gp.','fontsize',12, 'horizontalAlignment', 'right')

depo_Piegan =[1450 1450 1460 1460];
depo_Pieganxy = [50.5 58.5 58.5 50.5];
patch(depo_Piegan,depo_Pieganxy,'k','FaceAlpha',facealpha,'EdgeColor', 'none')
plot([xmin xmax], [58.5 58.5], 'k')
text(xmax-10, 51.5, 'Piegan Gp.','fontsize',12, 'horizontalAlignment', 'right')

depo_Snowslip =[1440 1440 1450 1450];
depo_Snowslipxy = [58.5 60.5 60.5 58.5];
patch(depo_Snowslip,depo_Snowslipxy,'k','FaceAlpha',facealpha,'EdgeColor', 'none')
plot([xmin xmax], [60.5 60.5], 'k')
text(xmax-10, 59.5, 'Snowslip Fm.','fontsize',12, 'horizontalAlignment', 'right')

depo_Shepard =[1435 1435 1440 1440];
depo_Shepardxy = [60.5 62.5 62.5 60.5];
patch(depo_Shepard,depo_Shepardxy,'k','FaceAlpha',facealpha,'EdgeColor', 'none')
plot([xmin xmax], [62.5 62.5], 'k')
text(xmax-10, 61.5, 'Shepard Fm.','fontsize',12, 'horizontalAlignment', 'right')

depo_MtShieldsGateway =[1415 1415 1440 1440];
depo_MtShieldsGatewayxy = [62.5 72.5 72.5 62.5];
patch(depo_MtShieldsGateway,depo_MtShieldsGatewayxy,'k','FaceAlpha',facealpha,'EdgeColor', 'none')
plot([xmin xmax], [72.5 72.5], 'k')
text(xmax-10, 63.5, 'Mt. Shields/Gateway Fms.','fontsize',12, 'horizontalAlignment', 'right')

depo_BonnerPhillips =[1410 1410 1415 1415];
depo_BonnerPhillipsxy = [72.5 79.5 79.5 72.5];
patch(depo_BonnerPhillips,depo_BonnerPhillipsxy,'k','FaceAlpha',facealpha,'EdgeColor', 'none')
plot([xmin xmax], [79.5 79.5], 'k')
text(xmax-10, 73.5, 'Bonner/Phillips Fms.','fontsize',12, 'horizontalAlignment', 'right')

depo_McNamaraRooseville =[1390 1390 1410 1410];
depo_McNamaraRoosevillexy = [79.5 87.5 87.5 79.5];
patch(depo_McNamaraRooseville,depo_McNamaraRoosevillexy,'k','FaceAlpha',facealpha,'EdgeColor', 'none')
plot([xmin xmax], [87.5 87.5], 'k')
text(xmax-10, 80.5, 'McNamara/Rooseville Fms.','fontsize',12, 'horizontalAlignment', 'right')

depo_GarnetRangeMtNelson =[1375 1375 1390 1390];
depo_GarnetRangeMtNelsonxy = [87.5 100.5 100.5 87.5];
patch(depo_GarnetRangeMtNelson,depo_GarnetRangeMtNelsonxy,'k','FaceAlpha',facealpha,'EdgeColor', 'none')
plot([xmin xmax], [100.5 100.5], 'k')
text(xmax-10, 88.5, 'Garnet Range/Mt. Nelson Fms.','fontsize',12, 'horizontalAlignment', 'right')

depo_Pilcher =[1370 1370 1375 1375];
depo_Pilcherxy = [100.5 103.5 103.5 100.5];
patch(depo_Pilcher,depo_Pilcherxy,'k','FaceAlpha',facealpha,'EdgeColor', 'none')
plot([xmin xmax], [103.5 103.5], 'k')
text(xmax-10, 101.5, 'Pilcher Fm.','fontsize',12, 'horizontalAlignment', 'right')


%depo_AppleCreekLeaton1 =[1370 1370 1390 1390];
%depo_AppleCreekLeaton1xy = [104 109 109 104];
%patch(depo_AppleCreekLeaton1,depo_AppleCreekLeaton1xy,'k','FaceAlpha',facealpha,'EdgeColor', 'none')
%plot([xmin xmax], [109.5 109.5], 'k')
text(xmax-10, 104.5, 'Post-Belt','fontsize',12, 'horizontalAlignment', 'right')


%xlim([1300 1600])
ylim([-1 111])

xlabel('Age (Ma)')
ylabel('Sample Number')
%title('MDAs: Youngest Statistical Population (YSP)')




























figure
hold on




ppp2 = plot([(YGC1s(108:151,1)+YGC1s_2s(108:151,1))'; (YGC1s(108:151,1)-YGC1s_2s(108:151,1))'], [yax(108:151,1)'; yax(108:151,1)'], '-r', 'Color', [1 0 0 0.3], 'LineWidth',5); % Error bars, nicer than the errorbar function
%ppp2 = plot([(YSP(108:151,1)+YSP_2s(108:151,1))'; (YSP(108:151,1)-YSP_2s(108:151,1))'], [yax(108:151,1)'; yax(108:151,1)'], '-r', 'Color', [0 0 1 0.7], 'LineWidth',5); % Error bars, nicer than the errorbar function


scatter(YGC1s(108:151,1), yax(108:151,1), 100, 'filled','d', 'markeredgecolor','k','markerfacecolor','r','linewidth',1)
%scatter(YSP(108:151,1), yax(108:151,1), 100, 'filled','s', 'markeredgecolor','k','markerfacecolor','b','linewidth',1)




depo_BigCreek =[1440 1440 1450 1450];
depo_BigCreekxy = [107 109.5 109.5 107];
patch(depo_BigCreek,depo_BigCreekxy,'k','FaceAlpha',facealpha,'EdgeColor', 'none')
plot([xmin xmax], [109.5 109.5], 'k')
text(xmax-10, 108.5, 'Big Creek Fm.','fontsize',12, 'horizontalAlignment', 'right')

depo_WestFkInyoCkYellowjacket =[1435 1435 1440 1440];
depo_WestFkInyoCkYellowjacketxy = [109.5 112.5 112.5 109.5];
patch(depo_WestFkInyoCkYellowjacket,depo_WestFkInyoCkYellowjacketxy,'k','FaceAlpha',facealpha,'EdgeColor', 'none')
plot([xmin xmax], [112.5 112.5], 'k')
text(xmax-10, 110.5, 'West Fk./Inyo Ck./Yellowjacket Fms.','fontsize',12, 'horizontalAlignment', 'right')

depo_Gunsight =[1415 1415 1440 1440];
depo_Gunsightxy = [112.5 118.5 118.5 112.5];
patch(depo_Gunsight,depo_Gunsightxy,'k','FaceAlpha',facealpha,'EdgeColor', 'none')
plot([xmin xmax], [118.5 118.5], 'k')
text(xmax-10, 113.5, 'Gunsight Fm.','fontsize',12, 'horizontalAlignment', 'right')

depo_SwaugerHoodooGoatMt =[1410 1410 1415 1415];
depo_SwaugerHoodooGoatMtxy = [118.5 134.5 134.5 118.5];
patch(depo_SwaugerHoodooGoatMt,depo_SwaugerHoodooGoatMtxy,'k','FaceAlpha',facealpha,'EdgeColor', 'none')
plot([xmin xmax], [134.5 134.5], 'k')
text(xmax-10, 119.5, 'Swauger/Hoodoo/Goat Mt. Fms.','fontsize',12, 'horizontalAlignment', 'right')

depo_LawsonCreek =[1390 1390 1410 1410];
depo_LawsonCreekxy = [134.5 138.5 138.5 134.5];
patch(depo_LawsonCreek,depo_LawsonCreekxy,'k','FaceAlpha',facealpha,'EdgeColor', 'none')
plot([xmin xmax], [138.5 138.5], 'k')
text(xmax-10, 135.5, 'Lawson Creek Fm.','fontsize',12, 'horizontalAlignment', 'right')

depo_AppleCreekLeaton1 =[1370 1370 1390 1390];
depo_AppleCreekLeaton1xy = [138.5 146.5 146.5 138.5];
patch(depo_AppleCreekLeaton1,depo_AppleCreekLeaton1xy,'k','FaceAlpha',facealpha,'EdgeColor', 'none')
plot([xmin xmax], [146.5 146.5], 'k')
text(xmax-10, 139.5, 'Apple Creek/Leaton Gulch 1 Fms.','fontsize',12, 'horizontalAlignment', 'right')

%depo_Leaton2 =[1370 1370 1390 1390];
%depo_Leaton2xy = [147 151 151 147];
%patch(depo_AppleCreekLeaton1,depo_AppleCreekLeaton1xy,'k','FaceAlpha',facealpha,'EdgeColor', 'none')
%plot([xmin xmax], [151.5 151.5], 'k')
text(xmax-10, 147.5, 'Post-Belt','fontsize',12, 'horizontalAlignment', 'right')

%xlim([1300 1600])
ylim([107 152])

xlabel('Age (Ma)')
ylabel('Sample Number')
%title('MDAs: Youngest Single Grain (YSG)')


