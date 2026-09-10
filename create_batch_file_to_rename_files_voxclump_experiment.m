fileres=strcat('F:\testing voxclump processing\batch_rename.bat');
fidres=fopen(fileres,'w');

for i=1:4
    if i<10
fprintf(fidres, 'rename ScanPos00%d* ScanPos00%d.txt\n',i,i);
    elseif i<100
        fprintf(fidres, 'rename ScanPos0%d* ScanPos0%d.txt\n',i,i);
    else
        fprintf(fidres, 'rename ScanPos%d* ScanPos%d.txt\n',i,i);
    end
end
fclose all;