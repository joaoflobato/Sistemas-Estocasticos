mma_ruido_branco
%% Distancias de Wasserstein


dimensoes = 1:3;
ordem = 2;
intervalo = 1;
duracao_efetiva = duracao - intervalo;
indices_intervalo = intervalo*fs;
instantes = 0:intervalo:duracao_efetiva-intervalo;


tamanhos_amostra = 10.^[1:5];
W_forca = zeros(5,duracao_efetiva,3);
W_resp = zeros(5,duracao_efetiva,3);

for indice_tamanhos_amostra = 1:5
    
nr_atual = tamanhos_amostra(indice_tamanhos_amostra);

for m = dimensoes

indice_wass = 1;

for instante_atual = instantes
    
    if m == 1
        indices1 = instante_atual*fs+1;
    else
        indices1 = (instante_atual*fs+1)*ones(1,m) + [0:m-1];
    end

    indices2 = indices1 + indices_intervalo-1;

    forcas1 = realizacoes_ruido_branco(1:nr_atual,indices1);
    forcas2 = realizacoes_ruido_branco(1:nr_atual,indices2);

    respostas1 = realizacoes_respostas(1:nr_atual,indices1);
    respostas2 = realizacoes_respostas(1:nr_atual,indices2);

     W_forca(indice_tamanhos_amostra,indice_wass,m) = wasserstein_distance_nd(forcas1',forcas2',ordem);
     W_resp(indice_tamanhos_amostra,indice_wass,m) = wasserstein_distance_nd(respostas1',respostas2',ordem);
     indice_wass = 1 + indice_wass;

end
end
end

%% Gráficos força
for m = dimensoes

legenda_dim = sprintf("%d",m);

figure

colororder(minhasCores)
plot(instantes,W_forca(:,:,m),LineWidth=3)

set(gca,'yscale','log','fontsize',15)
ylim([10^-3,1])

title(["$_{n}\textrm{\textbf{samp}}_{\mathcal{F}(t)}$ Wasserstein Distances";"for $\Delta t = 1$ s and $m="+legenda_dim+"$"],FontSize=20,Interpreter="latex")
xlabel("$t_1$ [s]",FontSize=20,Interpreter="latex")
ylabel("$\hat{\mathrm{W}}_{2,m}\left({_{n}\textrm{\textbf{samp}}_{\mathcal{F}(t)}},{_{n}\textrm{\textbf{samp}}_{\mathcal{F}(t+ \Delta t)}}\right)$",FontSize=20,Interpreter="latex")

end

%% Gráficos resposta

for m = dimensoes

legenda_dim = sprintf("%d",m);

figure

colororder(minhasCores)
plot(instantes,W_resp(:,:,m),LineWidth=3)

set(gca,'yscale','log','fontsize',15)
%ylim([10^-3,1])

title(["$_{n}\textrm{\textbf{samp}}_{\mathcal{X}(t)}$ Wasserstein Distances";"for $\Delta t = 1$ s, $\zeta=0.05$ and $m="+legenda_dim+"$"],FontSize=20,Interpreter="latex")
xlabel("$t_1$ [s]",FontSize=20,Interpreter="latex")
ylabel("$\hat{\mathrm{W}}_{2,m}\left({_{n}\textrm{\textbf{samp}}_{\mathcal{X}(t)}},{_{n}\textrm{\textbf{samp}}_{\mathcal{X}(t+ \Delta t)}}\right)$",FontSize=20,Interpreter="latex")

end