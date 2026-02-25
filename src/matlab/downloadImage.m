function downloadImage(baseUrl, numFiles, savePath, cygwinWget, fileExtFilter)
% downloadImage(baseUrl, numFiles, savePath, cygwinWget, fileExtFilter)
%   Downloads selected files + matching LBL for FITS. numFiles indexes filtered list.
if nargin < 4, cygwinWget = []; end
if nargin < 5, fileExtFilter = {'FITS','fit','fits'}; end
if ~isfolder(savePath), mkdir(savePath); end
origDir = pwd; cd(savePath);

indexUrl = [baseUrl '?C=M;O=A'];
try
    html = webread(indexUrl);
catch ME
    if contains(ME.message, '429'), error('Rate limited; use wget.'); end
    rethrow(ME);
end

tokens = regexp(html, '<a href="([^<>"\s]+\.[A-Z]+)">', 'tokens');
allFiles = string([tokens{:}]');

% Filter main files
fileList = string.empty;
for i = 1:numel(allFiles)
    fileLower = lower(allFiles(i));
    for j = 1:numel(fileExtFilter)
        if endsWith(fileLower, lower(fileExtFilter{j}))
            fileList(end+1) = allFiles(i); %#ok<AGROW>
            break;
        end
    end
end

% Select main files
if ~isfinite(numFiles)
    downloadIdx = 1:numel(fileList);
elseif isscalar(numFiles) && numFiles > 0
    downloadIdx = 1:min(numFiles, numel(fileList));
elseif isvector(numFiles) && all(numFiles > 0 & numFiles <= numel(fileList))
    downloadIdx = numFiles;  % Vector OK, no sort
else
    error('numFiles invalid: scalar>0, vector 1..%d, or Inf', numel(fileList));
end
mainFiles = fileList(downloadIdx);

fprintf('Downloading %d main files + LBL (indexes %s): %s\n', ...
    numel(mainFiles), mat2str(downloadIdx), strjoin(mainFiles(1:min(5,end)), ', '));

% Download main + LBLs
for i = 1:numel(mainFiles)
    % Main file
    fullUrl = [baseUrl mainFiles{i}];
    downloadFile(fullUrl, mainFiles{i}, cygwinWget);
    
    % Try matching LBL
    [~, baseName, ~] = fileparts(mainFiles{i});
    lblName = [baseName '.LBL'];
    lblUrl = [baseUrl lblName];
    if downloadFile(lblUrl, lblName, cygwinWget, true)  % Silent check
        fprintf('Downloaded LBL: %s\n', lblName);
    end
end
cd(origDir);

function success = downloadFile(fullUrl, localFile, cygwinWget, silent)
if nargin < 4, silent = false; end
success = false;
if ~isempty(cygwinWget) && isfile(cygwinWget)
    wgetCmd = sprintf('"%s" --wait=2 --limit-rate=50k -nv "%s"', cygwinWget, fullUrl);
    if system(wgetCmd) == 0
        success = true;
        if ~silent, fprintf('Downloaded: %s\n', localFile); end
    elseif ~silent, warning('wget failed: %s', fullUrl); end
else
    try
        websave(localFile, fullUrl);
        success = true;
        if ~silent, fprintf('Downloaded: %s\n', localFile); end
    catch
        if ~silent, warning('websave failed: %s', fullUrl); end
    end
end
end
end
