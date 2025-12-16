pdspro_install()

%% Read browse image

filename = 'data/images/pds3/browse/FC21A0032652_15013202220F1L.JPG';
filepath = fullfile(pdspro_home, filename);

[img, label] = readImage(filepath);

figure()
imagesc(img)

%% Read raw image

filename = 'data/images/pds3/data/FC21A0032652_15013202220F1L.IMG';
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
