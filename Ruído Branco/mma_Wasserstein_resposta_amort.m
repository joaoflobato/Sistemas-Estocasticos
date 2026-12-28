addpath("../Configurações Sistemas/","../Funções/")
mma_configuracoes
%% Ruído


potencia = 1; % Potência do ruído (variância)


rng('default')      %Garante reprodutibilidade

realizacoes_ruido_branco = sqrt(potencia) * randn(qtd_realizacoes, n_amostras);
%% Distancias de Wasserstein


dimensoes = 1:3;
ordem = 2;
intervalo = 1;
duracao_efetiva = duracao - intervalo;
indices_intervalo = intervalo*fs;
instantes = 0:intervalo:duracao_efetiva-intervalo;
vetor_amort = [0.01,0.2,1,5,10];


W = zeros(numel(vetor_amort),duracao_efetiva,numel(dimensoes));



for indice_amort = 1:numel(vetor_amort)

fator_amort = vetor_amort(indice_amort);
realizacoes_respostas = zeros(qtd_realizacoes,n_amostras);
    for realizacao_atual = 1:qtd_realizacoes
    
    ruido_branco = realizacoes_ruido_branco(realizacao_atual,:);
    realizacoes_respostas(realizacao_atual,:) = resposta_mma(tempo,ruido_branco,massa,fator_amort,freq_natural);

    end


indice_wass = 1;

 for instante_atual = instantes
    
    
    for m = dimensoes
    
    
    indices1 = (instante_atual*fs+1)*ones(1,m) + [0:m-1];
    indices2 = indices1 + indices_intervalo-1;

    respostas1 = realizacoes_respostas(:,indices1);
    respostas2 = realizacoes_respostas(:,indices2);

     W(indice_amort,indice_wass,m) = wasserstein_distance_nd(respostas1',respostas2',ordem);

    end

    indice_wass = 1 + indice_wass;
end
end


for m = dimensoes

legenda_dim = sprintf("%d",m);
figure
colororder(minhasCores)

semilogy(instantes,W(:,:,m),LineWidth=3)

set(gca,'fontsize',15)

ylim([0.75*min(W(numel(vetor_amort),:)),1.5*max(W(1,:))])
yticks(10.^[-5:-2])


title(["$_{n_r}\textrm{\textbf{samp}}_{\mathcal{X}(t)}$ Wasserstein Distances";"for $\Delta t = 1$ s and $m="+legenda_dim+"$"],FontSize=20,Interpreter="latex")
xlabel("$t_1$ [s]",FontSize=20,Interpreter="latex")
ylabel("$\hat{\mathrm{W}}_{2,m}\left({_{n_r}\textrm{\textbf{samp}}_{\mathcal{X}(t)}},{_{n_r}\textrm{\textbf{samp}}_{\mathcal{X}(t+ \Delta t)}}\right)$",FontSize=20,Interpreter="latex")

end