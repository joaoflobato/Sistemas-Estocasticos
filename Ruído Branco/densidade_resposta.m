addpath("../Configurações Sistemas/","../Funções/")
mma_configuracoes
%% Ruído


potencia = 1; % Potência do ruído (variância)


rng('default')      %Garante reprodutibilidade

realizacoes_ruido_branco = sqrt(potencia) * randn(qtd_realizacoes, n_amostras);
%vetor_amort = [0.01,0.2,1,5,10];
vetor_amort = [10];
matriz_respostas = zeros(qtd_realizacoes,numel(tempo),numel(vetor_amort));

for indice_amort = 1:numel(vetor_amort)

fator_amort = vetor_amort(indice_amort);

for realizacao_atual = 1:qtd_realizacoes
    
    ruido_branco = realizacoes_ruido_branco(realizacao_atual,:);
    matriz_respostas(realizacao_atual,:,indice_amort) = resposta_mma(tempo,ruido_branco,massa,fator_amort,freq_natural);

end
end
%% Correlação

matriz_espectros = zeros(numel(vetor_amort),5*fs+1);

for indice_amort = 1:numel(vetor_amort)

realizacoes_respostas = matriz_respostas(:,n_amostras-6*fs:n_amostras-fs,indice_amort);
correlacao_resposta = 1/qtd_realizacoes*(realizacoes_respostas'*realizacoes_respostas);
correlacao_resposta_diag = diag(flip(correlacao_resposta,2));

matriz_espectros(indice_amort,:) = abs(fftshift(fft(correlacao_resposta_diag)))/numel(correlacao_resposta_diag);

end

%% Densidade espectral

