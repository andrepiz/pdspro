function [img, label] = readImage(filepath, flipRows, flipCols, flag_clean)

if ~exist('flipRows','var')
    flipRows = false;
end
if ~exist('flipCols','var')
    flipCols = false;
end
if ~exist('flag_clean','var')
    flag_clean = false;
end

currentFolder = pwd;
cd(fullfile(pdspro_home,'src','python'))
mod = py.importlib.import_module('pdsreader');
mod = py.importlib.reload(mod);
cd(currentFolder)
    
if iscell(filepath)
    for ix = 1:length(filepath)
        if strcmp(filepath{ix}, '.') || strcmp(filepath{ix}, '..')
            continue
        end
        [img{ix}, label{ix}] = readImage(filepath{ix}, flipRows, flipCols);  
    end
    return
end

[pathname, filename, ext] = fileparts(filepath);

if isempty(which(filepath))
    error([char(filename), ' not found. Check the provided filepath'])
end

switch upper(ext)
    case {'.JPG','.PNG'}
        img = imread(which(filepath));
        label = imfinfo(which(filepath));
        return

    otherwise
    
end

data = mod.read(which(filepath));

label = jsondecode(string(data{2}));

switch label.IMAGE.SAMPLE_TYPE

    case {'MSB_UNSIGNED_INTEGER','LSB_UNSIGNED_INTEGER'}

        if isa(data{1}, 'py.NoneType')
            img = [];
        else
            switch upper(ext)
                case {'.IMG'}
                    img = single(data{1});
                case  {'.FIT'}
                    img = single(data{1}.astype('int32'));
                case  {'.LBL'}
                    img = single(data{1}.astype('int32'));
                otherwise
                    warning('Image format not supported')
                    img = data{1};
            end
        end

    case 'PC_REAL'

        if isa(data{1}, 'py.NoneType')
            img = [];
        else
            switch upper(ext)
                case {'.IMG'}
                    img = single(data{1});
                case  {'.FIT'}
                    img = single(data{1}.astype('float32'));
                case  {'.LBL'}
                    img = single(data{1}.astype('float32'));
                otherwise
                    warning('Image format not supported')
                    img = data{1};
            end
        end

    case 'IEEE_REAL'
        if isa(data{1}, 'py.NoneType')
            img = [];
        else
            switch upper(ext)
                case {'.IMG'}
                    img = single(data{1}.astype('float32'));
            end
        end
end


if flipRows
    img = flip(img, 1);
end
if flipCols
    img = flip(img, 2);
end
if flag_clean
    % Substitute missing with zero
    img(img < 0) = 0;
    % Substitute missing rows/cols with adjacents
    if all(img(1, 2:end-1) == 0); img(1,:) = img(2,:); end
    if all(img(end, 2:end-1) == 0); img(end,:) = img(end-1,:); end
    if all(img(2:end-1, 1) == 0); img(:, 1) = img(:, 2); end
    if all(img(2:end-1, end) == 0); img(:, end) = img(:, end-1); end
    % Substitute zeros with min value
    img(img == 0) = min(img(img>0));
end

% fprintf([char(filename), ' read\n'])

end