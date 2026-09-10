%this code is adapted from voxlad v2 on juin 2019 to serve the needs of the voxclump
%experiment

%the code now reads the point cloud in the format exported by riscan,
%including tls positions


%Start of Required inputs section:
%******************************
tic
clear
%scanner type
%view window=1 (i.e. ILRIS-3D)
%hemispherical=2 (e.g. Z+F,Riegl)
TLS_type=2;

%if hemispherical, enter the elevation angle at which the measures are taken
%(the angle between the x axis of the VZ and the voxel center location)
%zenith_angle=20; %degrees  now defined below

%size of voxel
vox_size=0.4; %meters

ang_resolution=0.04; %degrees

poisson_correction=1.1 %TO OUTPUT THE CORRECTED OMEGA VALUE FOR THE LEAF SIZE VS VOXEL SIZE

path_tls_pos='F:\testing voxclump processing\'; %this is for scan position files

path_res='F:\testing voxclump processing\';
fileres_allresults=strcat(path_res,'voxlad4voxclump_results_omega.txt');
fidres_all=fopen(fileres_allresults,'w');

fileres_allresults_g=strcat(path_res,'voxlad4voxclump_results_g.txt');
fidres_all_g=fopen(fileres_allresults_g,'w');

fileres_allresults_lad=strcat(path_res,'voxlad4voxclump_results_lad.txt');
fidres_all_lad=fopen(fileres_allresults_lad,'w');

%a sample is associated with a branch, it includes multiple scans from
%different positions
%sample is a series of individual scans associated with a single tree branch, at the moment june 2019 this is 4
%scans per branch in the protocol
start_sample=24;
end_sample=24;

%maximum number of points in the scan files (for memory allocation
%purposes)
max_npts=3000000;

%path to file which will contain the results:



%*****************End of required inputs section

x=zeros(end_sample,max_npts);
y=zeros(end_sample,max_npts);
z=zeros(end_sample,max_npts);
pt_type=zeros(end_sample,max_npts);

for sample=start_sample:end_sample
    %sample
    
    
    switch sample
        case 1
            filename_pos='Voxclump_MorganMonroe_scans1-4.CSV';
            start_pos=1;
            end_pos=4;
            x_max=-1.2;
            y_max=0.15;
            z_max=2.7;
            LAD_v=5.670;
            pulse_center_on_leaf_lower_Threshold=9; %reflectance
            pulse_center_on_leaf_upper_Threshold=38;
            G(1)=0.438997;
            G(2)=0.538822;
            G(3)=0.534650;
            G(4)=0.458981;
            
            %             filename_pos='sample1_valleyoak_sample1.CSV';
            %             start_pos=1;
            %             end_pos=3;
            %             x_max=-4.91;
            %             y_max=0.15;
            %             z_max=0.26;
            %             LAD_v=6.07;
            %             pulse_center_on_leaf_lower_Threshold=9; %reflectance
            %             pulse_center_on_leaf_upper_Threshold=32;
            %             G(1)=0.551891;
            %             G(2)=0.604836;
            %             G(3)=0.571100;
            
            %             filename_pos='VoxClump_house_scans_1_5.CSV';
            %             start_pos=1;
            %             end_pos=5;
            %             x_max=2.2;
            %             y_max=5.5;
            %             z_max=213.73;
            %             LAD_v=1.953;
            %             pulse_center_on_leaf_lower_Threshold=15; %reflectance
            %             pulse_center_on_leaf_upper_Threshold=52;
            %             G(1)=0.778;
            %             G(2)=0.521;
            %             G(3)=0.362;
            %             G(4)=0.758;
            %             G(5)=0.452;
            
%               filename_pos='Voxclump_19july2018.CSV';
%             start_pos=1;
%             end_pos=4;
%             x_max=2.01;
%             y_max=0.23;
%             z_max=0.82;
%             LAD_v=4.82;
%             pulse_center_on_leaf_lower_Threshold=11; %reflectance
%             pulse_center_on_leaf_upper_Threshold=44;
%             G(1)=0.872662;
%             G(2)=0.834283;
%             G(3)=0.831243;
%             G(4)=0.719478;
             
%               filename_pos='voxclump_10july2018.CSV';
%             start_pos=1;
%             end_pos=4;
%             x_max=1.8;
%             y_max=0.3;
%             z_max=0.98;
%             LAD_v=6.29;
%             pulse_center_on_leaf_lower_Threshold=11; %reflectance
%             pulse_center_on_leaf_upper_Threshold=42;
%             G(1)=0.691384;
%             G(2)=0.774955;
%             G(3)=0.684491;
%             G(4)=0.530366;
            
%                   
            
        case 2
            filename_pos='Voxclump_MorganMonroe_scans5-8.CSV';
            start_pos=5;
            end_pos=8;
            x_max=2;
            y_max=0.15;
            z_max=1;
            LAD_v=3.53;
            pulse_center_on_leaf_lower_Threshold=9; %reflectance
            pulse_center_on_leaf_upper_Threshold=38;
            G(5)=0.691974;
            G(6)=0.746296;
            G(7)=0.653572;
            G(8)=0.622962;
            
            %             filename_pos='sample2_blackoak.CSV';
            %             start_pos=1;
            %             end_pos=3;
            %             x_max=-5.13;
            %             y_max=0.04;
            %             z_max=-0.09;
            %             LAD_v=5.26;
            %             pulse_center_on_leaf_lower_Threshold=9; %reflectance
            %             pulse_center_on_leaf_upper_Threshold=33;
            %             G(3)=0.423981;
            %             G(2)=0.591939;
            %             G(1)=0.409010;
            
            %               filename_pos='VoxClump_house_scans_6_10.CSV';
            %             start_pos=6;
            %             end_pos=10;
            %             x_max=1.93;
            %             y_max=4.847;
            %             z_max=213.9;
            %             LAD_v=5.047;
            %             pulse_center_on_leaf_lower_Threshold=11; %reflectance
            %             pulse_center_on_leaf_upper_Threshold=39;
            %             G(6)=0.383;
            %             G(7)=0.457;
            %             G(8)=0.492;
            %             G(9)=0.465;
            %             G(10)=0.477;
            
        case 3
            filename_pos='Voxclump_MorganMonroe_scans9-12.CSV';
            start_pos=9;
            end_pos=12;
            x_max=2;
            y_max=0.1;
            z_max=1;
            LAD_v=7.39;
            pulse_center_on_leaf_lower_Threshold=9; %reflectance
            pulse_center_on_leaf_upper_Threshold=38;
            G(9)=0.626261;
            G(10)=0.641144;
            G(11)=0.673721;
            G(12)=0.632390;
            
            %             filename_pos='sample3_valleyoak.CSV';
            %             start_pos=1;
            %             end_pos=3;
            %             x_max=-4.96;
            %             y_max=-0.18;
            %             z_max=-0.17;
            %             LAD_v=4.92;
            %             pulse_center_on_leaf_lower_Threshold=9; %reflectance
            %             pulse_center_on_leaf_upper_Threshold=33;
            %             G(1)=0.351057;
            %             G(2)=0.711719;
            %             G(3)=0.354151;
            
            %                 filename_pos='VoxClump_house_scans_11_15.CSV';
            %             start_pos=11;
            %             end_pos=15;
            %             x_max=0.067;
            %             y_max=1.865;
            %             z_max=213.924;
            %             LAD_v=4.87;
            %             pulse_center_on_leaf_lower_Threshold=11; %reflectance
            %             pulse_center_on_leaf_upper_Threshold=45;
            %             G(11)=0.608;
            %             G(12)=0.451;
            %             G(13)=0.418;
            %             G(14)=0.589;
            %             G(15)=0.418;
            
        case 4
            filename_pos='Voxclump_MorganMonroe_scans13-16.CSV';
            start_pos=13;
            end_pos=16;
            x_max=2;
            y_max=0.15;
            z_max=0.95;
            LAD_v=4.23;
            pulse_center_on_leaf_lower_Threshold=9; %reflectance
            pulse_center_on_leaf_upper_Threshold=38;
            G(13)=0.683986;
            G(14)=0.653443;
            G(15)=0.790559;
            G(16)=0.799434;
            
            %             filename_pos='sample4_blackoak.CSV';
            %             start_pos=1;
            %             end_pos=3;
            %             x_max=-4.89;
            %             y_max=0.21;
            %             z_max=-0.2;
            %             LAD_v=2.94;
            %             pulse_center_on_leaf_lower_Threshold=9; %reflectance
            %             pulse_center_on_leaf_upper_Threshold=30;
            %             G(3)=0.483349;
            %             G(2)=0.356959;
            %             G(1)=0.532518;
            
            %              filename_pos='VoxClump_house_scans_16_20.CSV';
            %             start_pos=16;
            %             end_pos=20;
            %             x_max=0.042;
            %             y_max=1.843;
            %             z_max=213.7;
            %             LAD_v=2.344;
            %             pulse_center_on_leaf_lower_Threshold=13; %reflectance
            %             pulse_center_on_leaf_upper_Threshold=42;
            %             G(16)=0.229;
            %             G(17)=0.396;
            %             G(18)=0.454;
            %             G(19)=0.298;
            %             G(20)=0.231;
            
            
        case 5
            filename_pos='sample5_liveoak_sample5.CSV';
            start_pos=1;
            end_pos=3;
            x_max=-4.88;
            y_max=0.22;
            z_max=-0.19;
            LAD_v=2.92;
            pulse_center_on_leaf_lower_Threshold=7; %reflectance
            pulse_center_on_leaf_upper_Threshold=28;
            G(1)=0.600217;
            G(2)=0.338224;
            G(3)=0.593171;
        case 6
            filename_pos='sample6_liveoak.CSV';
            start_pos=1;
            end_pos=3;
            x_max=-4.8;
            y_max=0.14;
            z_max=-0.19;
            LAD_v=3.94;
            pulse_center_on_leaf_lower_Threshold=8; %reflectance
            pulse_center_on_leaf_upper_Threshold=29;
            G(3)=0.544382;
            G(2)=0.482116;
            G(1)=0.525063;
        case 7
            filename_pos='sample7_valleyoak.CSV';
            start_pos=1;
            end_pos=3;
            x_max=-4.81;
            y_max=0.14;
            z_max=-0.19;
            LAD_v=5.26;
            pulse_center_on_leaf_lower_Threshold=9; %reflectance
            pulse_center_on_leaf_upper_Threshold=35;
            G(1)=0.488164;
            G(2)=0.596740;
            G(3)=0.488606;
            
        case 8
            filename_pos='house_july24_2020_branch1.CSV'
            path_pt_cloud='d:\Professor\VoxClump experiment\lvox input files\july24_2020_house\';
            zenith_angle=5; %degrees
            start_pos=1;
            end_pos=4;
            x_max=0.99;
            y_max=0.22;
            z_max=1.64;
            LAD_v=2.368; %page 157
            pulse_center_on_leaf_lower_Threshold=11; %reflectance
            pulse_center_on_leaf_upper_Threshold=44;
            G(1)=0.793149;
            G(2)=0.788439;
            G(3)=0.798155;
            G(4)=0.737517;
            
        case 9
            filename_pos='house_july24_2020_branch2.CSV'
            path_pt_cloud='d:\Professor\VoxClump experiment\lvox input files\july24_2020_house\';
            zenith_angle=5; %degrees
            start_pos=5;
            end_pos=8;
            x_max=0.99;
            y_max=0.22;
            z_max=1.64;
            LAD_v=4.412; %p 157
            pulse_center_on_leaf_lower_Threshold=11; %reflectance
            pulse_center_on_leaf_upper_Threshold=44;
            G(5)=0.742338;
            G(6)=0.621900;
            G(7)=0.766941;
            G(8)=0.864790;
        case 10
            filename_pos='house_planes_sept13_2020_branch4.CSV'
            path_pt_cloud='d:\Professor\VoxClump experiment\lvox input files\sept13_2020_branch4\';
            zenith_angle=20; %degrees
            start_pos=1;
            end_pos=4;
            x_max=1;
            y_max=0.2;
            z_max=1.71;
            LAD_v=2.89; %p 159
            pulse_center_on_leaf_lower_Threshold=11; %reflectance
            pulse_center_on_leaf_upper_Threshold=44;
            G(1)=0.628307;
            G(2)=0.815068;
            G(3)=0.825508;
            G(4)=0.667767;
            
        case 11
            filename_pos='14sept2020_branch1.CSV'
            path_pt_cloud='d:\Professor\VoxClump experiment\lvox input files\sept14_2020_branch1\';
            zenith_angle=20; %degrees
            start_pos=1;
            end_pos=4;
            x_max=1;
            y_max=0.17;
            z_max=1.7;
            LAD_v=2.35; %p 161
            pulse_center_on_leaf_lower_Threshold=11; %reflectance
            pulse_center_on_leaf_upper_Threshold=44;
            G(1)=0.733187;
            G(2)=0.755363;
            G(3)=0.859420;
            G(4)=0.814566;
            
        case 12
            filename_pos='14sept2020_branch2.CSV'
            path_pt_cloud='d:\Professor\VoxClump experiment\lvox input files\sept14_2020_branch2\';
            zenith_angle=20; %degrees
            start_pos=5;
            end_pos=8;
            x_max=0.92;
            y_max=0.24;
            z_max=1.7;
            LAD_v=2.67; %p 161
            pulse_center_on_leaf_lower_Threshold=11; %reflectance
            pulse_center_on_leaf_upper_Threshold=44;
            G(5)=0.691085;
            G(6)=0.799775;
            G(7)=0.786529;
            G(8)=0.676511;
            
        case 13
            filename_pos='13sept2020_branch3.CSV'
            path_pt_cloud='d:\Professor\VoxClump experiment\lvox input files\sept13_2020_branch3\';
            zenith_angle=20; %degrees
            start_pos=9;
            end_pos=12;
            x_max=1;
            y_max=0.18;
            z_max=1.7;
            LAD_v=3.5; %p 163
            pulse_center_on_leaf_lower_Threshold=11; %reflectance
            pulse_center_on_leaf_upper_Threshold=44;
            G(9)=0.782015;
            G(10)=0.586240;
            G(11)=0.624936;
            G(12)=0.810997;
            
        case 14
            filename_pos='12sept2020_branch2.CSV'
            path_pt_cloud='d:\Professor\VoxClump experiment\lvox input files\sept12_2020_branch2\';
            zenith_angle=20; %degrees
            start_pos=13;
            end_pos=16;
            x_max=0.9;
            y_max=0.24;
            z_max=1.7;
            LAD_v=3.03; %p 163
            pulse_center_on_leaf_lower_Threshold=11; %reflectance
            pulse_center_on_leaf_upper_Threshold=44;
            G(13)=0.765264;
            G(14)=0.697878;
            G(15)=0.623935;
            G(16)=0.731307;
            
        case 15
            filename_pos='12sept2020_branch3.CSV'
            path_pt_cloud='d:\Professor\VoxClump experiment\lvox input files\sept12_2020_branch3\';
            zenith_angle=20; %degrees
            start_pos=17;
            end_pos=20;
            x_max=1;
            y_max=0.2;
            z_max=1.7;
            LAD_v=3.36; %p 163
            pulse_center_on_leaf_lower_Threshold=11; %reflectance
            pulse_center_on_leaf_upper_Threshold=44;
            G(17)=0.725757;
            G(18)=0.816991;
            G(19)=0.716439;
            G(20)=0.655698;
            
        case 16
            filename_pos='20sept2020_branch2.CSV'
            path_pt_cloud='d:\Professor\VoxClump experiment\lvox input files\sept20_2020_branch2\';
            zenith_angle=20; %degrees
            start_pos=1;
            end_pos=4;
            x_max=1.2;
            y_max=0.17;
            z_max=1.7;
            LAD_v=2.15; %p 165
            pulse_center_on_leaf_lower_Threshold=11; %reflectance
            pulse_center_on_leaf_upper_Threshold=44;
            G(1)=0.636749;
            G(2)=0.851393;
            G(3)=0.765741;
            G(4)=0.577671;
            
        case 17
            filename_pos='20sept2020_branch1.CSV'
            path_pt_cloud='d:\Professor\VoxClump experiment\lvox input files\sept20_2020_branch1\';
            zenith_angle=20; %degrees
            start_pos=5;
            end_pos=8;
            x_max=1.1;
            y_max=0.18;
            z_max=1.7;
            LAD_v=2.47; %p 167
            pulse_center_on_leaf_lower_Threshold=11; %reflectance
            pulse_center_on_leaf_upper_Threshold=44;
            G(5)=0.805567;
            G(6)=0.887590;
            G(7)=0.693155;
            G(8)=0.671592;
            
        case 18
            filename_pos='19sept2020_branch3.CSV'
            path_pt_cloud='d:\Professor\VoxClump experiment\lvox input files\sept19_2020_branch3\';
            zenith_angle=20; %degrees
            start_pos=9;
            end_pos=12;
            x_max=1.07;
            y_max=0.17;
            z_max=1.7;
            LAD_v=1.7; %p 167
            pulse_center_on_leaf_lower_Threshold=11; %reflectance
            pulse_center_on_leaf_upper_Threshold=44;
            G(9)=0.686861;
            G(10)=0.695974;
            G(11)=0.857442;
            G(12)=0.750181;
            
        case 19
            filename_pos='19sept2020_branch1.CSV'
            path_pt_cloud='d:\Professor\VoxClump experiment\lvox input files\sept19_2020_branch1\';
            zenith_angle=20; %degrees
            start_pos=13;
            end_pos=16;
            x_max=1.16;
            y_max=0.17;
            z_max=1.68;
            LAD_v=2.93; %p 167
            pulse_center_on_leaf_lower_Threshold=11; %reflectance
            pulse_center_on_leaf_upper_Threshold=44;
            G(13)=0.796549;
            G(14)=0.827493;
            G(15)=0.698590;
            G(16)=0.710166;
            
        case 20
            filename_pos='20sept2020_branch3.CSV'
            path_pt_cloud='d:\Professor\VoxClump experiment\lvox input files\sept20_2020_branch3\';
            zenith_angle=20; %degrees
            start_pos=17;
            end_pos=20;
            x_max=1.2;
            y_max=0.16;
            z_max=1.67;
            LAD_v=2.32; %p 167
            pulse_center_on_leaf_lower_Threshold=11; %reflectance
            pulse_center_on_leaf_upper_Threshold=44;
            G(17)=0.648466;
            G(18)=0.771466;
            G(19)=0.831711;
            G(20)=0.634948;
                        
        case 21
            filename_pos='19sept2020_branch2.CSV'
            path_pt_cloud='d:\Professor\VoxClump experiment\lvox input files\sept19_2020_branch2\';
            zenith_angle=20; %degrees
            start_pos=21;
            end_pos=24;
            x_max=1.16;
            y_max=0.18;
            z_max=1.7;
            LAD_v=3.29; %p 165
            pulse_center_on_leaf_lower_Threshold=11; %reflectance
            pulse_center_on_leaf_upper_Threshold=44;
            G(21)=0.622980;
            G(22)=0.631153;
            G(23)=0.658944;
            G(24)=0.634704;
            
        case 22
            filename_pos='voxclump_july2_2019_house.CSV'
            path_pt_cloud='D:\Professor\VoxClump experiment\lvox input files\July2_2019_house\';
            zenith_angle=24; %degrees
            start_pos=1;
            end_pos=4;
            x_max=1.77;
            y_max=0.18;
            z_max=0.86;
            LAD_v=2.48; %page 93
            pulse_center_on_leaf_lower_Threshold=13; %reflectance
            pulse_center_on_leaf_upper_Threshold=44;
            G(1)=0.868840;
            G(2)=0.902315;
            G(3)=0.783173;
            G(4)=0.771935;
            
        case 23
            filename_pos='voxclump_july2_2019_house.CSV'
            path_pt_cloud='D:\Professor\VoxClump experiment\lvox input files\July2_2019_house\';
            zenith_angle=24; %degrees
            start_pos=5;
            end_pos=8;
            x_max=1.7;
            y_max=0.23;
            z_max=0.9;
            LAD_v=1.98; %page 93
            pulse_center_on_leaf_lower_Threshold=13; %reflectance
            pulse_center_on_leaf_upper_Threshold=38;
            G(5)=0.876206;
            G(6)=0.881209;
            G(7)=0.718133;
            G(8)=0.749713;
        case 24
            filename_pos='test_branch.CSV'
            path_pt_cloud='F:\testing voxclump processing\';
            zenith_angle=10; %degrees
            start_pos=1;
            end_pos=4;
            x_max=0.88;
            y_max=0.16;
            z_max=1.43;
            LAD_v=1.98; %page 93
            pulse_center_on_leaf_lower_Threshold=11; %reflectance
            pulse_center_on_leaf_upper_Threshold=43;
            G(1)=0.702590;
            G(2)=0.595931;
            G(3)=0.821396;
            G(4)=0.891847;
    end
    
    fileres=strcat(path_pt_cloud,'voxlad4voxclump_results.txt');
fidres=fopen(fileres,'w');

    fprintf(fidres,'sample:%d file name:%s voxel size:%.1f angular resolution:%.4f zenith angle:%d\n',sample, filename_pos, vox_size, ang_resolution,zenith_angle);
    
    file=strcat(path_tls_pos,filename_pos);
    fid_pos=fopen(file);
    
    for pos=start_pos:end_pos
        
        %scan
        if pos<10
            bidon=fscanf(fid_pos,'%c',[9]);
            scan_num=fscanf(fid_pos,'%c',[1]);
        else
            bidon=fscanf(fid_pos,'%c',[8]);
            scan_num=fscanf(fid_pos,'%c',[2]);
        end
        
        
        
        bidon=fscanf(fid_pos,'%c',[1]); %skip comma
        xtls=fscanf(fid_pos, '%f', [1]);
        bidon=fscanf(fid_pos,'%c',[1]); %skip comma
        ytls=fscanf(fid_pos, '%f', [1]);
        bidon=fscanf(fid_pos,'%c',[1]); %skip comma
        ztls=fscanf(fid_pos, '%f', [1]);
        bidon=fscanf(fid_pos,'%c',[2]); %skip end of line
        
        x_tls(str2num(scan_num))=xtls;
        y_tls(str2num(scan_num))=ytls;
        z_tls(str2num(scan_num))=ztls;
        %         resolution(pos)=deg2rad(ang_resolution);
        
    end
    
    for pos=start_pos:end_pos
        
        x_min=x_max-vox_size;
        y_min=y_max-vox_size;
        z_min=z_max-vox_size;
        
        
        num_points=1;
        Nb(pos)=0;
        Ni_l(pos)=0;
        Ni_w(pos)=0;
        Ni_n(pos)=0;
        
        %         message= ['loading points in memory for scan number ',num2str(pos)]
        
        
        if pos<10
            path=strcat(path_pt_cloud,'ScanPos00');
        else
            path=strcat(path_pt_cloud,'ScanPos0');
        end
        
        %******************************** below may be required to change
        %according to file naming
%         file=strcat(path,num2str(pos),'_sample',num2str(sample),'.txt');
                        file=strcat(path,num2str(pos),'.txt');
        fid=fopen(file);
        
        while ~feof(fid)
            
            x_= fscanf(fid, '%f', [1]);
            if isempty(x_), break, end
            x(pos,num_points)=x_;
            y(pos,num_points) = fscanf(fid, '%f', [1]);
            z(pos,num_points) = fscanf(fid, '%f', [1]);
            deviation=fscanf(fid, '%d', [1]);
            dB=fscanf(fid, '%f', [1]);
            refl=round(10^((dB+20)/10));
            return_number=fscanf(fid, '%d', [1]);
            number_of_returns=fscanf(fid, '%d', [1]);
            
            
            %             %for 2017 and before export format from
            %             riscan********************************
            %             number_of_returns=fscanf(fid, '%d', [1]);
            %             if isempty(number_of_returns), break, end
            %
            %             x(pos,num_points)=fscanf(fid, '%f', [1]);
            %             y(pos,num_points) = fscanf(fid, '%f', [1]);
            %             z(pos,num_points) = fscanf(fid, '%f', [1]);
            %
            %             dB=fscanf(fid, '%f', [1]);
            %             refl=round(10^((dB+20)/10));
            %             return_number=fscanf(fid, '%d', [1]);
            
            
            num_points=num_points+1;
            
            if return_number>1
                pt_type(pos,num_points)=3;
                continue
            end
            
            %below is deactivated for riscan 2017 format
            %export:********************************
            if deviation>25
                pt_type(pos,num_points)=3;
                continue
            end
            
            if refl <pulse_center_on_leaf_upper_Threshold && refl > pulse_center_on_leaf_lower_Threshold
                %point is centered inside a leaf
                pt_type(pos,num_points)=1;
            elseif refl>pulse_center_on_leaf_upper_Threshold
                %point is on wood or cube frame
                pt_type(pos,num_points)=2;
            else
                %point is centered off a leaf or perhaps wood
                pt_type(pos,num_points)=3;
                
            end
            
        end
  

        %Begin Aproj computation
        
        %smalest x,y,z coordinates of voxel:
        %itterations through bounding box from x=bbox xmin to xmax steps vox_size
   
        vox_center=[x_min+(vox_size/2), y_min+(vox_size/2), z_min+(vox_size/2)];
        
        %vox_vertex: x,y,z coordinates of the voxel's vertices
        %first index is vertez number
        % second index is x,y,z
        vox_vertex=zeros(8,3);
        
        vox_vertex(1,1)=x_min;
        vox_vertex(1,2)=y_min;
        vox_vertex(1,3)=z_min;
        
        vox_vertex(2,1)=x_min;
        vox_vertex(2,2)=y_min;
        vox_vertex(2,3)=z_max;
        
        vox_vertex(3,1)=x_max;
        vox_vertex(3,2)=y_min;
        vox_vertex(3,3)=z_max;
        
        vox_vertex(4,1)=x_max;
        vox_vertex(4,2)=y_min;
        vox_vertex(4,3)=z_min;
        
        vox_vertex(5,1)=x_min;
        vox_vertex(5,2)=y_max;
        vox_vertex(5,3)=z_min;
        
        vox_vertex(6,1)=x_min;
        vox_vertex(6,2)=y_max;
        vox_vertex(6,3)=z_max;
        
        vox_vertex(7,1)=x_max;
        vox_vertex(7,2)=y_max;
        vox_vertex(7,3)=z_max;
        
        vox_vertex(8,1)=x_max;
        vox_vertex(8,2)=y_max;
        vox_vertex(8,3)=z_min;
        
        %facet: matrix containing the four x,y,z coordinates (4 corners) of the
        %three voxels facets visible from the TLS position
        %first index is facet number
        %second index is corner number
        %third index is x,y,z
        facet=zeros(3,4,3);
        
        %determine visible facet aligned with the x axis (faces 1,2,3,4 and 5,6,7,8)
        
        if abs(y_tls(pos)-vox_vertex(1,2)) < abs(y_tls(pos)-vox_vertex(5,2))
            jx=[1,2,3,4];
            cx=-1;
            for i=1:4
                facet(1,i,1)=vox_vertex(jx(i),1);
                facet(1,i,2)=vox_vertex(jx(i),2);
                facet(1,i,3)=vox_vertex(jx(i),3);
            end
        else
            jx=[5,6,7,8];
            cx=1;
            for i=1:4
                facet(1,i,1)=vox_vertex(jx(i),1);
                facet(1,i,2)=vox_vertex(jx(i),2);
                facet(1,i,3)=vox_vertex(jx(i),3);
            end
            
        end
        
        %determine visible facet aligned with the y axis (faces 1,2,6,5 and 4,3,7,8)
        if abs(x_tls(pos)-vox_vertex(1,1)) < abs(x_tls(pos)-vox_vertex(4,1))
            jy=[1,2,6,5];
            cy=-1;
            for i=1:4
                facet(2,i,1)=vox_vertex(jy(i),1);
                facet(2,i,2)=vox_vertex(jy(i),2);
                facet(2,i,3)=vox_vertex(jy(i),3);
            end
        else
            jy=[4,3,7,8];
            cy=1;
            for i=1:4
                facet(2,i,1)=vox_vertex(jy(i),1);
                facet(2,i,2)=vox_vertex(jy(i),2);
                facet(2,i,3)=vox_vertex(jy(i),3);
            end
            
        end
        
        %determine visible facet aligned with the z axis (faces 1,5,8,4 and 2,6,7,3)
        if abs(z_tls(pos)-vox_vertex(1,3)) < abs(z_tls(pos)-vox_vertex(2,3))
            jz=[1,5,8,4];
            cz=-1;
            for i=1:4
                facet(3,i,1)=vox_vertex(jz(i),1);
                facet(3,i,2)=vox_vertex(jz(i),2);
                facet(3,i,3)=vox_vertex(jz(i),3);
            end
        else
            jz=[2,6,7,3];
            cz=1;
            for i=1:4
                facet(3,i,1)=vox_vertex(jz(i),1);
                facet(3,i,2)=vox_vertex(jz(i),2);
                facet(3,i,3)=vox_vertex(jz(i),3);
            end
            
        end
        
        %define the 6 pairs of vertices for each of the 8 cases of visible facets
        
        %triangle contains the voxel vertex number (in vox_vertex(8,3)) for each of the
        %6 triangles for the appropriate visible facet case
        %a triangle is formed composed of the ith index, the i+1th index and the
        %tls position
        triangle=zeros(1,7);
        
        if cx==1 && cy==1 && cz==1
            cas=1;
            farthest_pt=1;
            closest_pt=7;
            triangle(1)=4;
            triangle(2)=3;
            triangle(3)=2;
            triangle(4)=6;
            triangle(5)=5;
            triangle(6)=8;
            triangle(7)=4;
            
        elseif cx==-1 && cy==1 && cz==1
            cas=2;
            farthest_pt=5;
            closest_pt=3;
            triangle(1)=1;
            triangle(2)=2;
            triangle(3)=6;
            triangle(4)=7;
            triangle(5)=8;
            triangle(6)=4;
            triangle(7)=1;
            
        elseif cx==1 && cy==-1 && cz==1
            cas=3;
            farthest_pt=4;
            closest_pt=6;
            triangle(1)=8;
            triangle(2)=7;
            triangle(3)=3;
            triangle(4)=2;
            triangle(5)=1;
            triangle(6)=5;
            triangle(7)=8;
            
        elseif cx==1 && cy==1 && cz==-1
            cas=4;
            farthest_pt=2;
            closest_pt=8;
            triangle(1)=4;
            triangle(2)=3;
            triangle(3)=7;
            triangle(4)=6;
            triangle(5)=5;
            triangle(6)=1;
            triangle(7)=4;
            
        elseif cx==-1 && cy==1 && cz==-1
            cas=5;
            farthest_pt=6;
            closest_pt=4;
            triangle(1)=1;
            triangle(2)=2;
            triangle(3)=3;
            triangle(4)=7;
            triangle(5)=8;
            triangle(6)=5;
            triangle(7)=1;
            
        elseif cx==1 && cy==-1 && cz==-1
            cas=6;
            farthest_pt=3;
            closest_pt=5;
            triangle(1)=8;
            triangle(2)=7;
            triangle(3)=6;
            triangle(4)=2;
            triangle(5)=1;
            triangle(6)=4;
            triangle(7)=8;
            
        elseif cx==-1 && cy==-1 && cz==1
            cas=7;
            farthest_pt=8;
            closest_pt=2;
            triangle(1)=5;
            triangle(2)=6;
            triangle(3)=7;
            triangle(4)=3;
            triangle(5)=4;
            triangle(6)=1;
            triangle(7)=5;
            
        elseif cx==-1 && cy==-1 && cz==-1
            cas=8;
            farthest_pt=7;
            closest_pt=1;
            triangle(1)=5;
            triangle(2)=6;
            triangle(3)=2;
            triangle(4)=3;
            triangle(5)=4;
            triangle(6)=8;
            triangle(7)=5;
        end
        
        %facet_proj contains the four corners of the projected coordinates x,y,z
        %of the three surfaces needed to compute Aproj
        %the first index refers to the facet number
        %the second index refers to the vertex number
        %the third index refers to x,y,z
        facet_proj=zeros(3,4,3);
        xyz_distance_to_facet=sqrt((x_tls(pos)-vox_vertex(closest_pt,1))^2+(y_tls(pos)-vox_vertex(closest_pt,2))^2+(z_tls(pos)-vox_vertex(closest_pt,3))^2);
        xy_distance_to_facet=sqrt((x_tls(pos)-vox_vertex(closest_pt,1))^2+(y_tls(pos)-vox_vertex(closest_pt,2))^2);
        %***************
        
        
        %set point on plane to closest point on voxel
        x0=vox_vertex(closest_pt,1);
        y0=vox_vertex(closest_pt,2);
        z0=vox_vertex(closest_pt,3);
        
        %process facet 1 (in line with x axis)
        
        %there will now be only one plane, perpendicular to the direction
        %TLS-nearest point on the voxel. We will look for 3 areas defined
        %by the nearest point, which is part of all visible facets, and the
        %3 other points forming each voxel facet
        D=x0*(x_tls(pos)-x0)+y0*(y_tls(pos)-y0)+z0*(z_tls(pos)-z0);
        
        s1=(x_tls(pos)-x0)*x_tls(pos)+(y_tls(pos)-y0)*y_tls(pos)+(z_tls(pos)-z0)*z_tls(pos);
        
        %process facet vertices
        for i=1:4
            s2=(x_tls(pos)-x0)*(facet(1,i,1)-x_tls(pos))+(y_tls(pos)-y0)*(facet(1,i,2)-y_tls(pos))+(z_tls(pos)-z0)*(facet(1,i,3)-z_tls(pos));
            
            t=(D-s1)/s2;
            facet_proj(1,i,1)=x_tls(pos)+(facet(1,i,1)-x_tls(pos))*t;
            
            facet_proj(1,i,2)=y_tls(pos)+(facet(1,i,2)-y_tls(pos))*t;
            
            facet_proj(1,i,3)=z_tls(pos)+(facet(1,i,3)-z_tls(pos))*t;
            
        end
        
        %Compute area of facet triangles (uses cross product)
        center=[(facet_proj(1,1,1)+facet_proj(1,2,1)+facet_proj(1,3,1)+facet_proj(1,4,1))/4,(facet_proj(1,1,2)+facet_proj(1,2,2)+facet_proj(1,3,2)+facet_proj(1,4,2))/4,(facet_proj(1,1,3)+facet_proj(1,2,3)+facet_proj(1,3,3)+facet_proj(1,4,3))/4];
        
        p1=[facet_proj(1,1,1), facet_proj(1,1,2), facet_proj(1,1,3)];
        p2=[facet_proj(1,2,1), facet_proj(1,2,2), facet_proj(1,2,3)];
        p3=[facet_proj(1,3,1), facet_proj(1,3,2), facet_proj(1,3,3)];
        p4=[facet_proj(1,4,1), facet_proj(1,4,2), facet_proj(1,4,3)];
        %Triangle 1
        cp=cross((center-p1),(center-p2));
        A1=1/2*(sqrt(cp(1)^2+cp(2)^2+cp(3)^2));
        
        %Triangle 2
        cp=cross((center-p2),(center-p3));
        A2=1/2*(sqrt(cp(1)^2+cp(2)^2+cp(3)^2));
        
        %Triangle 3
        cp=cross((center-p3),(center-p4));
        A3=1/2*(sqrt(cp(1)^2+cp(2)^2+cp(3)^2));
        
        %Triangle 4
        cp=cross((center-p4),(center-p1));
        A4=1/2*(sqrt(cp(1)^2+cp(2)^2+cp(3)^2));
        
        A_facet1=A1+A2+A3+A4;
        
        %*****************
        %process facet 2 (in line with y axis)
        
        D=x0*(x_tls(pos)-x0)+y0*(y_tls(pos)-y0)+z0*(z_tls(pos)-z0);
        
        s1=(x_tls(pos)-x0)*x_tls(pos)+(y_tls(pos)-y0)*y_tls(pos)+(z_tls(pos)-z0)*z_tls(pos);
        
        %process facet vertices
        for i=1:4
            s2=(x_tls(pos)-x0)*(facet(2,i,1)-x_tls(pos))+(y_tls(pos)-y0)*(facet(2,i,2)-y_tls(pos))+(z_tls(pos)-z0)*(facet(2,i,3)-z_tls(pos));
            
            t=(D-s1)/s2;
            facet_proj(2,i,1)=x_tls(pos)+(facet(2,i,1)-x_tls(pos))*t;
            
            facet_proj(2,i,2)=y_tls(pos)+(facet(2,i,2)-y_tls(pos))*t;
            
            facet_proj(2,i,3)=z_tls(pos)+(facet(2,i,3)-z_tls(pos))*t;
            
        end
        
        %Compute area of facet triangles (uses cross product)
        center=[(facet_proj(2,1,1)+facet_proj(2,2,1)+facet_proj(2,3,1)+facet_proj(2,4,1))/4,(facet_proj(2,1,2)+facet_proj(2,2,2)+facet_proj(2,3,2)+facet_proj(2,4,2))/4,(facet_proj(2,1,3)+facet_proj(2,2,3)+facet_proj(2,3,3)+facet_proj(2,4,3))/4];
        
        
        p1=[facet_proj(2,1,1), facet_proj(2,1,2), facet_proj(2,1,3)];
        p2=[facet_proj(2,2,1), facet_proj(2,2,2), facet_proj(2,2,3)];
        p3=[facet_proj(2,3,1), facet_proj(2,3,2), facet_proj(2,3,3)];
        p4=[facet_proj(2,4,1), facet_proj(2,4,2), facet_proj(2,4,3)];
        %Triangle 1
        cp=cross((center-p1),(center-p2));
        A1=1/2*(sqrt(cp(1)^2+cp(2)^2+cp(3)^2));
        
        %Triangle 2
        cp=cross((center-p2),(center-p3));
        A2=1/2*(sqrt(cp(1)^2+cp(2)^2+cp(3)^2));
        
        %Triangle 3
        cp=cross((center-p3),(center-p4));
        A3=1/2*(sqrt(cp(1)^2+cp(2)^2+cp(3)^2));
        
        %Triangle 4
        cp=cross((center-p4),(center-p1));
        A4=1/2*(sqrt(cp(1)^2+cp(2)^2+cp(3)^2));
        
        A_facet2=A1+A2+A3+A4;
        
        %***************
        %process facet 3 (in line with z axis)
        
        
        
        D=x0*(x_tls(pos)-x0)+y0*(y_tls(pos)-y0)+z0*(z_tls(pos)-z0);
        
        s1=(x_tls(pos)-x0)*x_tls(pos)+(y_tls(pos)-y0)*y_tls(pos)+(z_tls(pos)-z0)*z_tls(pos);
        
        %process facet vertices
        
        for i=1:4
            s2=(x_tls(pos)-x0)*(facet(3,i,1)-x_tls(pos))+(y_tls(pos)-y0)*(facet(3,i,2)-y_tls(pos))+(z_tls(pos)-z0)*(facet(3,i,3)-z_tls(pos));
            
            t=(D-s1)/s2;
            facet_proj(3,i,1)=x_tls(pos)+(facet(3,i,1)-x_tls(pos))*t;
            
            facet_proj(3,i,2)=y_tls(pos)+(facet(3,i,2)-y_tls(pos))*t;
            
            facet_proj(3,i,3)=z_tls(pos)+(facet(3,i,3)-z_tls(pos))*t;
            
            %fprintf(fidcheck, '%f %f %f 0 255 0\n',facet_proj(3,i,1), facet_proj(3,i,2), facet_proj(3,i,3));
        end
        
        
        %Compute area of facet triangles (uses cross product)
        center=[(facet_proj(3,1,1)+facet_proj(3,2,1)+facet_proj(3,3,1)+facet_proj(3,4,1))/4,(facet_proj(3,1,2)+facet_proj(3,2,2)+facet_proj(3,3,2)+facet_proj(3,4,2))/4,(facet_proj(3,1,3)+facet_proj(3,2,3)+facet_proj(3,3,3)+facet_proj(3,4,3))/4];
        
        
        p1=[facet_proj(3,1,1), facet_proj(3,1,2), facet_proj(3,1,3)];
        p2=[facet_proj(3,2,1), facet_proj(3,2,2), facet_proj(3,2,3)];
        p3=[facet_proj(3,3,1), facet_proj(3,3,2), facet_proj(3,3,3)];
        p4=[facet_proj(3,4,1), facet_proj(3,4,2), facet_proj(3,4,3)];
        %Triangle 1
        cp=cross((center-p1),(center-p2));
        A1=1/2*(sqrt(cp(1)^2+cp(2)^2+cp(3)^2));
        
        %Triangle 2
        cp=cross((center-p2),(center-p3));
        A2=1/2*(sqrt(cp(1)^2+cp(2)^2+cp(3)^2));
        
        %Triangle 3
        cp=cross((center-p3),(center-p4));
        A3=1/2*(sqrt(cp(1)^2+cp(2)^2+cp(3)^2));
        
        %Triangle 4
        cp=cross((center-p4),(center-p1));
        A4=1/2*(sqrt(cp(1)^2+cp(2)^2+cp(3)^2));
        
        A_facet3=A1+A2+A3+A4;
        
        Aproj=A_facet1+A_facet2+A_facet3;
        
        %************************************************
        %End of Aproj computation
        
        d_bar(pos)=vox_size^3/Aproj;
        
        
        %the two next values for ang_resolution(pos) can be changed to manage different
        %horizontal and vertical angular resolutions
        
        l_lat=2*xyz_distance_to_facet*tan(deg2rad(ang_resolution)/2);
        switch TLS_type
            case 1
                l_lon=l_lat;
            case 2
                l_lon=2*xyz_distance_to_facet*tan(deg2rad(ang_resolution)/2*cos(deg2rad(zenith_angle))); %june 2019: thst does not look right, may be a cosine there missing. Fev 2025: this is because as scan lines come closer to nadir they get closer together compared to directly in front of TLS because of convergence, so the angle here is the angle between the X axis of the scans and the voxel cube center, with the TLS at 45 deg inclination on tilt mount and placed about 1m off center, this angle is typically small, around 10 deg
        end
        
        %Nt(pos)=round(Aproj/(l_lat*l_lon));
        Nt(pos)=round(Aproj/(l_lat*l_lon));
        
        
        %*********************************
        %Compute d_bar, Nt, Ng, Nb, Ni
        
        
        %for each of the 6 triangles, test if voxel center is on same side as tls
        %return being processed
        
        
        %***go through TLS returns which are in memory
        for point=1:num_points
            
            marker=0;
            % max_dist=sqrt((vox_vertex(farthest_pt,1)-x_tls(pos))^2+(vox_vertex(farthest_pt,2)-y_tls(pos))^2+(vox_vertex(farthest_pt,3)-z_tls(pos))^2)
            % dist_2_pt=sqrt((x-x_tls(pos))^2+(y-y_tls(pos))^2+(z-z_tls(pos))^2)
            % if dist_2_pt > max_dist
            %     marker=1;
            %     message='point does not count towards Nb computation because it is behind the voxel of interest'
            % end
            
            delta_x=vox_vertex(farthest_pt,1)-vox_vertex(closest_pt,1);
            delta_y=vox_vertex(farthest_pt,2)-vox_vertex(closest_pt,2);
            delta_z=vox_vertex(farthest_pt,3)-vox_vertex(closest_pt,3);
            
            %check if point is behind voxel
            switch abs(delta_x)-delta_x
                case 0 %delta is positive
                    if x(pos,point) > vox_vertex(farthest_pt,1), continue; end
                otherwise
                    if x(pos,point) < vox_vertex(farthest_pt,1), continue; end
            end
            switch abs(delta_y)-delta_y
                case 0 %delta is positive
                    if y(pos,point) > vox_vertex(farthest_pt,2), continue; end
                otherwise
                    if y(pos,point) < vox_vertex(farthest_pt,2), continue; end
            end
            switch abs(delta_z)-delta_z
                case 0 %delta is positive
                    if z(pos,point) > vox_vertex(farthest_pt,3), continue; end
                otherwise
                    if z(pos,point) < vox_vertex(farthest_pt,3), continue; end
            end
            
            %check if point is within a maximal distance to the line
            %between the TLS and the voxel center
            %             vx=vox_center(1)-x_tls(pos);
            %             vy=vox_center(2)-y_tls(pos);
            %             vz=vox_center(3)-z_tls(pos);
            %             ux=x(pos,point)-x_tls(pos);
            %             uy=y(pos,point)-y_tls(pos);
            %             uz=z(pos,point)-z_tls(pos);
            %             d_P=sqrt((uy*vz-uz*vy)^2+(uz*vx-ux*vz)^2+(ux*vy-uy*vx)^2)/sqrt(vx^2+vy^2+vz^2);
            %             if d_P > vox_size, continue; end
            
            %if marker==0
            
            for i=1:6
                
                a1=vox_vertex(triangle(i),1)-x_tls(pos);
                a2=vox_vertex(triangle(i+1),1)-x_tls(pos);
                b1=vox_vertex(triangle(i),2)-y_tls(pos);
                b2=vox_vertex(triangle(i+1),2)-y_tls(pos);
                c1=vox_vertex(triangle(i),3)-z_tls(pos);
                c2=vox_vertex(triangle(i+1),3)-z_tls(pos);
                
                A=b1*c2-b2*c1;
                B=-(a1*c2-a2*c1);
                C=a1*b2-a2*b1;
                D=-A*x_tls(pos)-B*y_tls(pos)-C*z_tls(pos);
                
                dist_centre=(A*vox_center(1)+B*vox_center(2)+C*vox_center(3)+D)/sqrt(A^2+B^2+C^2);
                
                dist_pt=(A*x(pos,point)+B*y(pos,point)+C*z(pos,point)+D)/sqrt(A^2+B^2+C^2);
                
                if (dist_centre >0 && dist_pt < 0) || (dist_centre <0 && dist_pt > 0)
                    %message='point does not count towards computation because it is not between tls and voxel of interest'
                    marker=1;
                    break
                    
                end
                
            end
            %end
            
            if marker==0
                if x(pos,point) > x_min && x(pos,point) < x_max && y(pos,point) > y_min && y(pos,point) < y_max && z(pos,point) > z_min && z(pos,point) < z_max
                    if pt_type(pos,point) <2, Ni_l(pos)=Ni_l(pos)+1; end
                    %message='point counts towards Ni leaf computation'
                    if pt_type(pos,point) ==2, Ni_w(pos)=Ni_w(pos)+1; end
                    %message='point counts towards Ni wood computation'
                    if pt_type(pos,point) >2, Ni_n(pos)=Ni_n(pos)+1; end
                    %message='point counts towards Ni noise computation'
                else
                    %message='point counts towards Nb computation'
                    Nb(pos)=Nb(pos)+1;
                    
                end
            end
            
        end
        
        Ng(pos)=Nt(pos)-Nb(pos)-Ni_l(pos)-Ni_w(pos)-Ni_n(pos);
        %delta_d(pos)=0.006239*(1-exp(-10.38*(vox_size/d_bar(pos)-1)));  %
        %this is the equation that was used to produce the results for the
        %New Phytologist paper as of sept 2019. I noticed it is diferent to
        %the equation published in EMS, so I changed it to the published
        %equation and ran tests on the Morgan Monroe data and July 2 2019
        %data. The resulting omega values are almost the same, within a few
        %third decimals
        delta_d_over_delta_h(pos)=0.07162*(1-exp(-9.536*(vox_size/d_bar(pos)-1)));
        delta_d(pos)=vox_size*0.07162*(1-exp(-9.536*(vox_size/d_bar(pos)-1)));
        %                     Ni_l_star(pos)=Ni_l(pos)*sumH;
        entering_pts(pos)=Nt(pos)-Nb(pos);
        percent_explored(pos) = (entering_pts(pos)/Nt(pos))*100;
        %omega(pos)=(d_bar(pos)-sqrt(d_bar(pos)^2+4*delta_d(pos)*log(Ng(pos)/(Ng(pos)+Ni_l(pos)))))/(2*delta_d(pos)*G(pos)*LAD_v);
        omega(pos)=((d_bar(pos)/vox_size)-sqrt((d_bar(pos)/vox_size)^2+4*delta_d_over_delta_h(pos)*log(Ng(pos)/(Ng(pos)+Ni_l(pos)))))/(2*delta_d(pos)*G(pos)*LAD_v);
        fprintf(fidres, 'position: %d omega: %.3f G:%.3f d_bar: %.4f Aproj: %.3f Ni_l:%d Nt:%.0f Nb:%d Ni_w:%d Ni_n:%d Ng:%d LAD_v:%.2f percent_explored:%.0f\n',pos,omega(pos),G(pos), d_bar(pos),Aproj, Ni_l(pos),Nt(pos),Nb(pos), Ni_w(pos), Ni_n(pos), Ng(pos), LAD_v, percent_explored(pos));
        
    end
    fprintf(fidres,'Poisson correction: %.3f\n',poisson_correction);
    for pos=start_pos:end_pos, fprintf(fidres,'%.3f\n',omega(pos)*poisson_correction);end
    
    fprintf(fidres,'Average StDev:\n');
    fprintf(fidres,'%.3f %.3f\n',mean(omega(start_pos:end_pos))*poisson_correction,std(omega(start_pos:end_pos))*poisson_correction);
    
    fprintf(fidres_all,'%.3f %.3f\n',mean(omega(start_pos:end_pos))*poisson_correction,std(omega(start_pos:end_pos))*poisson_correction);
    fprintf(fidres_all_g,'%.3f %.3f\n',mean(G(start_pos:end_pos)),std(G(start_pos:end_pos)));
    fprintf(fidres_all_lad,'%.3f\n',LAD_v);
end


omega
toc
%beep
fclose all;



