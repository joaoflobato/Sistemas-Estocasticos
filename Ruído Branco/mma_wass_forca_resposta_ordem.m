mma_ruido_branco
%% Distancias de Wasserstein


dimensoes = 1:3;
intervalo = 1;
duracao_efetiva = duracao - intervalo;
indices_intervalo = intervalo*fs;
instantes = 0:intervalo:duracao_efetiva-intervalo;


ordens = 1:5;
W_forca = zeros(5,duracao_efetiva,3);
W_resp = zeros(5,duracao_efetiva,3);

for indice_ordem = 1:5

for m = dimensoes

indice_wass = 1;

for instante_atual = instantes
    
    if m == 1
        indices1 = instante_atual*fs+1;
    else
        indices1 = (instante_atual*fs+1)*ones(1,m) + [0:m-1];
    end

    indices2 = indices1 + indices_intervalo-1;

    forcas1 = realizacoes_ruido_branco(:,indices1);
    forcas2 = realizacoes_ruido_branco(:,indices2);

    respostas1 = realizacoes_respostas(:,indices1);
    respostas2 = realizacoes_respostas(:,indices2);

     W_forca(indice_ordem,indice_wass,m) = wasserstein_distance_nd(forcas1',forcas2',indice_ordem);
     W_resp(indice_ordem,indice_wass,m) = wasserstein_distance_nd(respostas1',respostas2',indice_ordem);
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
ylim([10^-4,10])

title(["$_{n_r}\textrm{\textbf{samp}}_{\mathcal{F}(t)}$ Wasserstein Distances";"for $\Delta t = 1$ s and $m="+legenda_dim+"$"],FontSize=20,Interpreter="latex")
xlabel("$t_1$ [s]",FontSize=20,Interpreter="latex")
ylabel("$\hat{\mathrm{W}}_{q,m}\left({_{n_r}\textrm{\textbf{samp}}_{\mathcal{F}(t)}},{_{n_r}\textrm{\textbf{samp}}_{\mathcal{F}(t+ \Delta t)}}\right)$",FontSize=20,Interpreter="latex")

end

%% Gráficos resposta

for m = dimensoes

legenda_dim = sprintf("%d",m);

figure

colororder(minhasCores)
plot(instantes,W_resp(:,:,m),LineWidth=3)

set(gca,'yscale','log','fontsize',15)

title(["$_{n_r}\textrm{\textbf{samp}}_{\mathcal{X}(t)}$ Wasserstein Distances";"for $\Delta t = 1$ s, $\zeta=0.05$ and $m="+legenda_dim+"$"],FontSize=20,Interpreter="latex")
xlabel("$t_1$ [s]",FontSize=20,Interpreter="latex")
ylabel("$\hat{\mathrm{W}}_{q,m}\left({_{n_r}\textrm{\textbf{samp}}_{\mathcal{X}(t)}},{_{n_r}\textrm{\textbf{samp}}_{\mathcal{X}(t+ \Delta t)}}\right)$",FontSize=20,Interpreter="latex")

end