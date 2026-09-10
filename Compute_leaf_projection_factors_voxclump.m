% this code derives the leaf projection factors from each scan position for
% the voxclump experiement. It reads the positions of each scan from a .csv
% file generated from riscan, and reads the leaf plane file which contains
% the position and normal vector of each leaf within the voxel cube. these
% same planes are used for all 4 scan positions. the geometry is derived
% from Monson and Baldocchi page 259 and
% onlinemschool.com/library/analytic_geometry/plane_line/

%number_of_scans=5;
%TLS positions file:

filename_pos='test_branch.CSV';

%Planes file:
filename_planes='Planes.txt';


        path=strcat('F:\testing voxclump processing\');
%         file1=strcat(path,tree_name,'_pos5_',type,'.txt');
        %file2=strcat(path,tree_name,'_',type,'.txt');
%         file3=strcat(path,tree_name,'_pos7_',type,'.txt');
%         file4=strcat(path,'scan4_other_last.txt');
file=strcat(path,filename_planes);
fid_planes=fopen(file);
file=strcat(path,filename_pos);
fid_pos=fopen(file);

 fileres=strcat(path,'projection_factors_',filename_pos,'.txt');
 fidres=fopen(fileres,'w');

%for scan=1:number_of_scans
    while ~feof(fid_pos)
    %scan
    bidon=fscanf(fid_pos,'%c',[8]);
    if isempty(bidon), break, end
    scan_num=fscanf(fid_pos,'%c',[2]);
    scan_num=str2num(scan_num);
    fprintf(fidres, 'G(%d)=',scan_num);
    bidon=fscanf(fid_pos,'%c',[1]); %skip comma
    x_tls=fscanf(fid_pos, '%f', [1]);
    bidon=fscanf(fid_pos,'%c',[1]); %skip comma
    y_tls=fscanf(fid_pos, '%f', [1]);
    bidon=fscanf(fid_pos,'%c',[1]); %skip comma
    z_tls=fscanf(fid_pos, '%f', [1]);
    bidon=fscanf(fid_pos,'%c',[2]); %skip end of line
    
    %angle=0;
    sum_ratios=0;
    num_leaves=0;
    fgets(fid_planes); %skip one  line
    while ~feof(fid_planes)
        
        
        bidon=fscanf(fid_planes,'%c',[9]); %skip 9 first characters of line
        if isempty(bidon), break, end
        num_leaves=num_leaves+1;
        x_leaf=fscanf(fid_planes, '%f', [1]);
        
        bidon=fscanf(fid_planes,'%c',[1]); %skip comma
        y_leaf=fscanf(fid_planes, '%f', [1]);
        
        bidon=fscanf(fid_planes,'%c',[1]); %skip comma
        z_leaf=fscanf(fid_planes, '%f', [1]);
        
        bidon=fscanf(fid_planes,'%c',[1]); %skip comma
        bidon=fscanf(fid_planes, '%f', [1]);
        bidon=fscanf(fid_planes,'%c',[1]); %skip comma
        bidon=fscanf(fid_planes, '%f', [1]);
        
        bidon=fscanf(fid_planes,'%c',[1]); %skip comma
        x_normal=fscanf(fid_planes, '%f', [1]);
        bidon=fscanf(fid_planes,'%c',[1]); %skip comma
        y_normal=fscanf(fid_planes, '%f', [1]);
        bidon=fscanf(fid_planes,'%c',[1]); %skip comma
        z_normal=fscanf(fid_planes, '%f', [1]);
        
        bidon=fscanf(fid_planes,'%c',[1]); %skip comma
        bidon=fscanf(fid_planes, '%f', [1]);
        bidon=fscanf(fid_planes,'%c',[1]); %skip comma
        bidon=fscanf(fid_planes, '%f', [1]);
        bidon=fscanf(fid_planes,'%c',[1]); %skip comma
        bidon=fscanf(fid_planes, '%f', [1]);
        bidon=fscanf(fid_planes,'%c',[1]); %skip comma
        bidon=fscanf(fid_planes, '%f', [1]);
        bidon=fscanf(fid_planes,'%c',[1]); %skip comma
        bidon=fscanf(fid_planes, '%f', [1]);
        bidon=fscanf(fid_planes,'%c',[2]); %skip comma
        
        x_vector=x_leaf-x_tls;
        y_vector=y_leaf-y_tls;
        z_vector=z_leaf-z_tls;
        
        num=abs(x_vector*x_normal+y_vector*y_normal+z_vector*z_normal);
        denum=sqrt(x_vector^2+y_vector^2+z_vector^2)*sqrt(x_normal^2+y_normal^2+z_normal^2);
        alpha=asind(num/denum);
        %ratio_of_projected_to_total_leaf_area=sind(asind(num/denum))
        ratio_of_projected_to_total_leaf_area=num/denum;
        %angle=angle+asind(num/denum);
        sum_ratios=sum_ratios+ratio_of_projected_to_total_leaf_area;
    end
    
    num_leaves;
    %average_angle=angle/num_leaves
    average_ratio=sum_ratios/num_leaves
    %ratio_of_projected_to_total_leaf_area=sind(average_angle)
    fprintf(fidres, '%f;\n',average_ratio);
    frewind (fid_planes);
end

    fclose all;
