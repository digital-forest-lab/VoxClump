%This reads a file containing a series of reflectance values in dB from the
%VZ400 and outputs a file where dB is converted to app reflectance and
%bined for producing an histogram

filename='Pointcloud001.txt';

%leaf_wood_speration_threshold=-3.4; %in dB

        path=strcat('F:\testing voxclump processing\');
%         file1=strcat(path,tree_name,'_pos5_',type,'.txt');
        %file2=strcat(path,tree_name,'_',type,'.txt');
%         file3=strcat(path,tree_name,'_pos7_',type,'.txt');
%         file4=strcat(path,'scan4_other_last.txt');
file=strcat(path,filename);
        fileres=strcat(path,'histogram_',filename);
    
% fid1=fopen(file1);
fid=fopen(file);
% fid3=fopen(file3);
% fid4=fopen(file4);

fidres=fopen(fileres,'w');

refl_hist=zeros(101,1);

% npts(fid1)=fscanf(fid1, '%f', [1]);
%npts(fid2)=fscanf(fid2, '%f', [1]);
% npts(fid3)=fscanf(fid3, '%f', [1]);
% npts(fid4)=fscanf(fid4, '%f', [1]);

% for j=[fid1 fid2 fid3]
while ~feof(fid)
    %these next lines because Riscan is not exporting only reflectance
    %without x,y,z, so adding them
x=fscanf(fid, '%f', [1]);
if isempty(x), break, end
y=fscanf(fid, '%f', [1]);
z=fscanf(fid, '%f', [1]);
   deviation=fscanf(fid, '%d', [1]);
   
        dB= fscanf(fid, '%f', [1]);
       % visible=fscanf(fid, '%d', [1]);
       % if visible==0,continue, end
        if deviation>25, continue, end
        %there is no wood in these point clouds!! if dB>leaf_wood_speration_threshold, continue;end
         refl=round(10^((dB+20)/10));
%         refl=10^((dB+20)/10);
%         d=sqrt((x-x_tls(tree,bh))^2+(y-y_tls(tree,bh))^2+(z-z_tls(tree,bh))^2);
%         if d>9 && d<14, refl=round(refl+20.4-(0.76*d+9.76)); end
%         if d<=9, refl=round(refl+3.8); end
%         if d>=14, refl=round(refl);end
        if refl > 0 && refl <= 100
            refl_hist(refl)=refl_hist(refl)+1;
        else
            refl;
        end
    end
% end
    
for i=1:101, fprintf(fidres, '%f\n',refl_hist(i,1));end
beep
fclose all;