clc
clear all
close all

%% Cores

meuVerde = [0,150,57]/255;
meuVermelho = [195, 40, 30]/255;
meuPreto = [7, 3, 8]/255;
meuAzul = [51, 51, 179]/255;
meuRoxo = [150,30,119]/255;
meuLaranja = [223,115,6]/255;
meuAmarelo = [255,215,0]/255;


minhasCores = [meuVermelho;meuPreto;meuAzul;meuVerde;meuRoxo;meuLaranja];
%% Mapa cores

%valores_r = linspace(meuPreto(1),meuVermelho(1));
%valores_g = linspace(meuPreto(2),meuVermelho(2));
%valores_b = linspace(meuPreto(3),meuVermelho(3));

valores_r = zeros(1,300);
valores_g = zeros(1,300);
valores_b = zeros(1,300);


valores_r(1:50) = linspace(meuPreto(1),meuRoxo(1),50);
valores_g(1:50) = linspace(meuPreto(2),meuRoxo(2),50);
valores_b(1:50) = linspace(meuPreto(3),meuRoxo(3),50);


valores_r(50:100) = linspace(meuRoxo(1),meuAzul(1),51);
valores_g(50:100) = linspace(meuRoxo(2),meuAzul(2),51);
valores_b(50:100) = linspace(meuRoxo(3),meuAzul(3),51);


valores_r(100:150) = linspace(meuAzul(1),meuVerde(1),51);
valores_g(100:150) = linspace(meuAzul(2),meuVerde(2),51);
valores_b(100:150) = linspace(meuAzul(3),meuVerde(3),51);


valores_r(150:200) = linspace(meuVerde(1),meuAmarelo(1),51);
valores_g(150:200) = linspace(meuVerde(2),meuAmarelo(2),51);
valores_b(150:200) = linspace(meuVerde(3),meuAmarelo(3),51);

valores_r(200:250) = linspace(meuAmarelo(1),meuLaranja(1),51);
valores_g(200:250) = linspace(meuAmarelo(1),meuLaranja(2),51);
valores_b(200:250) = linspace(meuAmarelo(1),meuLaranja(3),51);

valores_r(250:300) = linspace(meuLaranja(1),meuVermelho(1),51);
valores_g(250:300) = linspace(meuLaranja(2),meuVermelho(2),51);
valores_b(250:300) = linspace(meuLaranja(3),meuVermelho(3),51);

meu_mapa_cores = [valores_r',valores_g',valores_b'];
