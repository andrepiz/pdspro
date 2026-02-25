pdspro_install()

%% Read browse image

filename = 'data\images\pds3\dawn\fc\DWNCAFC2_1A\BROWSE\20141226_APPROACH\20150415_OPNAV_007\FC21A0034489_15105065218F1G.JPG';
filepath = fullfile(pdspro_home, filename);

[img, label] = readImage(filepath);

figure()
imagesc(img)

%% Read raw image

% IMG
filename = 'data\images\pds3\dawn\fc\DWNCAFC2_1A\DATA\IMG\20141226_APPROACH\20150415_OPNAV_007\FC21A0034489_15105065218F1G.IMG';
filepath = fullfile(pdspro_home, filename);

[img, label] = readImage(filepath);

figure()
imagesc(img)

% FITS
filename = 'data\images\pds3\dawn\fc\DWNCAFC2_1A\DATA\FITS\20141226_APPROACH\20150415_OPNAV_007\FC21A0034489_15105065218F1G.FIT';
filepath = fullfile(pdspro_home, filename);

[img, label] = readImage(filepath);

figure()
imagesc(img)

%% Read map

filename = 'data/maps/WAC_HAPKEPARAMMAP_321NM.IMG';
filepath = fullfile(pdspro_home, filename);

[img, label] = readImage(filepath);

w = squeeze(img(1,:,:));
b = squeeze(img(2,:,:));
c = squeeze(img(3,:,:));
bc0 = squeeze(img(4,:,:));
hc = squeeze(img(5,:,:));
bs0 = squeeze(img(6,:,:));
hs = squeeze(img(7,:,:));
theta = squeeze(img(8,:,:));
phi = squeeze(img(9,:,:));

figure()
imagesc(w)