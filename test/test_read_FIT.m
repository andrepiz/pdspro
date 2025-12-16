pdspro_install()

%% Read LROC HAPKE raw data

filename = 'data/albedo/moon/lroc_hapke/WAC_HAPKEPARAMMAP_321NM.IMG';
filepath = fullfile(pdspro_home, filename);

[img, lab, keys] = read_IMG(filepath);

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