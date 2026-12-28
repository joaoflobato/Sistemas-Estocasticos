addpath("../Configurações Sistemas/","../Funções/")
mma_configuracoes
%% Ruído


potencia = 1; % Potência do ruído (variância)


rng('default')      %Garante reprodutibilidade

realizacoes_ruido_branco = sqrt(potencia) * randn(qtd_realizacoes, n_amostras);
%% Divergências KL


dimensoes = 1:3;
qtd_urnas = 21;
intervalo = 1;
duracao_efetiva = duracao - intervalo;
indices_intervalo = intervalo*fs;
instantes = 0:intervalo:duracao_efetiva-intervalo;

vetor_amort = [0.01,0.2,1,5,10];
KL = zeros(numel(vetor_amort),duracao_efetiva,numel(dimensoes));



for indice_amort = 1:numel(vetor_amort)

fator_amort = vetor_amort(indice_amort);
realizacoes_respostas = zeros(qtd_realizacoes,n_amostras);
for realizacao_atual = 1:qtd_realizacoes
    
    ruido_branco = realizacoes_ruido_branco(realizacao_atual,:);
    realizacoes_respostas(realizacao_atual,:) = resposta_mma(tempo,ruido_branco,massa,fator_amort,freq_natural);

end

    
    
    indice_kl = 1;


    for instante_atual = instantes
    
    for m_atual = dimensoes
    indices1 = (instante_atual*fs+1)*ones(1,m_atual) + [0:m_atual-1];
    indices2 = indices1 + indices_intervalo-1;

    respostas1 = realizacoes_respostas(:,indices1)';
    respostas2 = realizacoes_respostas(:,indices2)';


    mins_resp1 = min(respostas1,[],2);
    maxs_resp1 = max(respostas1,[],2);
    
    mins_resp2 = min(respostas2,[],2);
    maxs_resp2 = max(respostas2,[],2);

    mins_gerais = zeros(m_atual,1);
    maxs_gerais = zeros(m_atual,1);

    for indice_dimensao = 1:m_atual
        mins_gerais(indice_dimensao) = min([mins_resp1(indice_dimensao),mins_resp2(indice_dimensao)]);
        maxs_gerais(indice_dimensao) = max([maxs_resp1(indice_dimensao),maxs_resp2(indice_dimensao)]);
    end
    
    [histograma_x1,pos_media_urnas] = gerarPDF(respostas1,qtd_urnas,mins_gerais,maxs_gerais,m_atual);
    [histograma_x2,~] = gerarPDF(respostas2,qtd_urnas,mins_gerais,maxs_gerais,m_atual);

    largura_urnas = pos_media_urnas(:,2) - pos_media_urnas(:,1);

    KL1 = abs(divergencia_KL(histograma_x1,histograma_x2,largura_urnas));
    KL2 = abs(divergencia_KL(histograma_x2,histograma_x1,largura_urnas));

    KL(indice_amort,indice_kl,m_atual) = min([KL1,KL2]);
    end
    indice_kl = 1 + indice_kl;

    end


end


for m_atual = dimensoes

legenda_dim = sprintf("%d",m_atual);

figure
colororder(minhasCores)
semilogy(instantes,KL(:,:,m_atual),LineWidth=3)

set(gca,'yscale','log','fontsize',15)
ylim([0,1.5*max(KL(numel(vetor_amort),:))])

title(["${_{n_r}\textrm{\textbf{samp}}_{\mathcal{X}(t)}}$ KL-Divergence";"for $\Delta t = 1$ s and $m="+legenda_dim+"$"],FontSize=20,Interpreter="latex")
xlabel("$t_1$ [s]",FontSize=20,Interpreter="latex")
ylabel("$\hat{\textrm{KL}}_{\min}\left({_{n_r}\hat{p}_{\mathcal{X}(t_1)}},{_{n_r}\hat{p}_{\mathcal{X}(t_1+\Delta t)}}\right)$",FontSize=20,Interpreter="latex")


end