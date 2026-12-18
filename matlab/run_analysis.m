function results = run_analysis(dataFile, outputDir)
%RUN_ANALYSIS TSPO laterality with the sign convention used in saved JASP.
% Requires Statistics and Machine Learning Toolbox. Positive LI = left.
root = fileparts(fileparts(mfilename('fullpath')));
if nargin < 1, dataFile = fullfile(root,'data','TSPO_original.xlsx'); end
if nargin < 2, outputDir = fullfile(root,'results','matlab'); end
if ~isfolder(outputDir), mkdir(outputDir); end
data = readtable(dataFile,'Range','A2');
assert(height(data)==72 && width(data)==32,'Unexpected workbook layout.');
data([9 10],:) = []; % Data rows, not Excel row numbers. Matches saved JASP.
data.Sex = categorical(data.Sex,{'male','female'});
data.Genotype = categorical(data.Genotype,{'MAB','HAB'});
regions = ["Thalamus","Putamen","Cerebellum","Occipital", ...
           "Temporal","Parietal","Frontal"];
n = numel(regions);
meanLI=zeros(n,1); tP=meanLI; wP=meanLI; matlabWP=meanLI; primaryP=meanLI;
rho=meanLI; corrP=meanLI; models=cell(n,1);
coefficientTables=cell(n,1);
for i=1:n
    name=regions(i);
    if i>3, name=name+"_Lobe"; end
    L=data.("Vt_"+name+"_L"); R=data.("Vt_"+name+"_R");
    VL=data.("Vol_"+name+"_L"); VR=data.("Vol_"+name+"_R");
    assert(all(L+R>0) && all(VL+VR>0),'Invalid LI denominator.');
    li=(L-R)./(L+R); lis=(VL-VR)./(VL+VR);
    data.("LI_"+regions(i))=li;
    meanLI(i)=mean(li);
    [~,tP(i)]=ttest(li);
    matlabWP(i)=signrank(li,0,'method','approximate');
    % JASP/R uses continuity correction; MATLAB signrank does not.
    nz=li(li~=0); ranks=tiedrank(abs(nz));
    signedDeviation=sum(ranks(nz>0))-sum(ranks)/2;
    z=(signedDeviation-0.5*sign(signedDeviation))/sqrt(sum(ranks.^2)/4);
    wP(i)=2*normcdf(-abs(z));
    % Use the coursework primary-test selection.
    % JASP saves both tests for every region. Temporal also passes Shapiro.
    if regions(i)=="Parietal", primaryP(i)=tP(i);
    else, primaryP(i)=wP(i); end
    [rho(i),corrP(i)]=corr(li,lis,'Type','Spearman');
    models{i}=fitglm(data,char("LI_"+regions(i)+" ~ Age + Sex + Genotype"), ...
        'Distribution','normal');
    c=models{i}.Coefficients;
    c.Term=string(c.Properties.RowNames);
    c.Properties.RowNames={};
    c.Region=repmat(regions(i),height(c),1);
    coefficientTables{i}=c;
end
results=table(regions',repmat(height(data),n,1),meanLI,tP,wP,primaryP, ...
    bh(tP),bh(wP),bh(primaryP),rho,corrP,bh(corrP),matlabWP, ...
    'VariableNames',{'Region','N','MeanLI','TP','WilcoxonP','PrimaryP', ...
    'TqBH','WilcoxonQBH','PrimaryQBH','StructureFunctionRho', ...
    'StructureFunctionP','StructureFunctionQBH','WilcoxonPNoContinuity'});
writetable(results,fullfile(outputDir,'regional_results.csv'));
coefficients=vertcat(coefficientTables{:});
mask=coefficients.Term~="(Intercept)";
coefficients.QBH21=nan(height(coefficients),1);
coefficients.QBH21(mask)=bh(coefficients.pValue(mask));
writetable(coefficients,fullfile(outputDir,'glm_coefficients.csv'));
save(fullfile(outputDir,'analysis.mat'),'data','results','models','coefficients');
disp(results);
end

function q=bh(p)
% Benjamini-Hochberg adjustment without Bioinformatics Toolbox dependency.
[s,order]=sort(p(:)); m=numel(p);
adjusted=flipud(cummin(flipud(s.*m./(1:m)')));
q=zeros(m,1); q(order)=min(adjusted,1);
end
