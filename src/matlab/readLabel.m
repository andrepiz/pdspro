function [img, label] = readLabel(filepath)

currentFolder = pwd;
cd(fullfile(pdspro_home,'src','python'))
mod = py.importlib.import_module('pdsreader');
mod = py.importlib.reload(mod);
cd(currentFolder)

data = mod.read(filepath);

img = single(data{1});
label = jsondecode(string(data{2}));

end