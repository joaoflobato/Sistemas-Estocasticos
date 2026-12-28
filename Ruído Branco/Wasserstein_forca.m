mma_ruido_branco
%% Distancias de Wasserstein


dimensoes = 1:3;
ordem = 2;
intervalo = 1;
duracao_efetiva = duracao - intervalo;
indices_intervalo = intervalo*fs;
instantes = 0:intervalo:duracao_efetiva-intervalo;



W_forca = zeros(3,duracao_efetiva);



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


     W_forca(m,indice_wass) = wasserstein_distance_nd(forcas1',forcas2',ordem);
     indice_wass = 1 + indice_wass;

end
end



figure

colororder(minhasCores)
vies = repmat([1;2;3],1,duracao_efetiva)/10^4;
plot(instantes,W_forca+vies,LineWidth=3)

set(gca,'fontsize',15)
ylim([0,1/100])

title(["$_{n}\textrm{\textbf{samp}}_{\mathcal{F}(t)}$ Wasserstein Distances";"for $\Delta t = 1$ s"],FontSize=20,Interpreter="latex")
xlabel("$t_1$ [s]",FontSize=20,Interpreter="latex")
ylabel("$\hat{\mathrm{W}}_{2,m}\left({_{n}\textrm{\textbf{samp}}_{\mathcal{F}(t)}},{_{n}\textrm{\textbf{samp}}_{\mathcal{F}(t+ \Delta t)}}\right)$",FontSize=20,Interpreter="latex")
