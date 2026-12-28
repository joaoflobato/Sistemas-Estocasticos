addpath("../Configurações Sistemas/","../Funções/")
mma_configuracoes
%% Ruído


potencia = 1; % Potência do ruído (variância)


rng('default')      %Garante reprodutibilidade

realizacoes_ruido_branco = sqrt(potencia) * randn(qtd_realizacoes, n_amostras);
%% Respostas

vetor_amort = [0.01,0.2,1,5,10];
realizacoes_respostas = zeros(qtd_realizacoes,duracao*fs+1,numel(vetor_amort));
medias_amostrais = zeros(numel(vetor_amort),duracao*fs+1);
dp_amostrais = zeros(numel(vetor_amort),duracao*fs+1);

for indice_amort = 1:numel(vetor_amort)

fator_amort = vetor_amort(indice_amort);
realizacoes_respostas = zeros(qtd_realizacoes,duracao*fs+1);

    for indice_realizacao_atual = 1:qtd_realizacoes
        
        ruido_branco = realizacoes_ruido_branco(indice_realizacao_atual,:);
        realizacoes_respostas(indice_realizacao_atual,:) = resposta_mma(tempo,ruido_branco,massa,fator_amort,freq_natural);


    end

    for indice_tempo = 1:duracao*fs+1
        
        realizacoes_tempo_atual = realizacoes_respostas(:,indice_tempo);
        medias_amostrais(indice_amort,indice_tempo) = mean(realizacoes_tempo_atual);
        dp_amostrais(indice_amort,indice_tempo) = std(realizacoes_tempo_atual);


    end

end
%%
colororder(minhasCores)
plot(tempo,medias_amostrais,LineWidth=3)
xlim([0,30])

set(gca,'fontsize',15)

title(["Evolution of sample means"],FontSize=20,Interpreter="latex")
xlabel("$t$ [s]",FontSize=20,Interpreter="latex")
ylabel("${_{n_r}\hat{\mu}_{\mathcal{X}(t)}}$",FontSize=20,Interpreter="latex")



figure
colororder(minhasCores)
plot(tempo,dp_amostrais,LineWidth=3)
xlim([0,30])

set(gca,'yscale','log','fontsize',15)

title(["Evolution of sample standard deviations"],FontSize=20,Interpreter="latex")
xlabel("$t$ [s]",FontSize=20,Interpreter="latex")
ylabel("${_{n_r}\hat{\sigma}_{\mathcal{X}(t)}}$",FontSize=20,Interpreter="latex")
