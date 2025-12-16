%% PDSPRO INSTALLATION %%

% MATLAB environment
clear
close all

if ispc
    
    op_sys = 'Windows';

    user_path = userpath;

elseif ismac
    
    op_sys = 'MacOS';

    user_path = userpath;

elseif isunix

    op_sys = 'Linux/UNIX';

    user_path = userpath; 
    if isempty(user_path)
        userpath(fullfile('/home',getenv('USER')))
        user_path = userpath;
    end

else

    error('Unknown operating system. PDSPRO can not be installed :(');

end

if isfile("pdspro_install.m")
    % SAVE INSTALL TO PATH
    if isfile(fullfile(user_path,"pdspro_install.m"))
        delete(fullfile(user_path,"pdspro_install.m"))
    end
    copyfile("pdspro_install.m",user_path)
    % SAVE PATH TREE
    writelines(["function pdspro_home_path = pdspro_home()",join(["pdspro_home_path = '",pwd,"';"],''),"end"],'pdspro_home.m')
    if isfile(fullfile(user_path,"pdspro_home.m"))
        delete(fullfile(user_path,"pdspro_home.m"))
    end
    movefile('pdspro_home.m',user_path)
end

% Path
addpath(genpath(pdspro_home()))
if ~isfile(fullfile(pdspro_home(), "pdspro_install.m"))
    error('The registered pdspro path is wrong. Please run again pdspro_install() from PDSPRO main directory')
end

% Remove debug folder from path if it exists
debug_path = fullfile(pdspro_home(), 'debug');
if isfolder(debug_path)
    rmpath(genpath(debug_path))
end

% Python
pdspro_python_home = fullfile(pdspro_home, 'src', 'python');
if strcmp(pyenv().Status, 'NotLoaded')
    try
        pyenv('Version',fullfile(pdspro_python_home, '.venv', 'Scripts','python.exe'),'ExecutionMode','OutOfProcess');
    catch
        try
            pyenv('Version',fullfile(pdspro_python_home, 'venv', 'Scripts','python.exe'),'ExecutionMode','OutOfProcess');
        catch
            error('Check if you installed the Python virtual environment in src/python and restart MATLAB');
        end
    end
end

% DISPLAY
fprintf(['*** PDSPRO installed in ', op_sys, '. Have fun! ***\n'])