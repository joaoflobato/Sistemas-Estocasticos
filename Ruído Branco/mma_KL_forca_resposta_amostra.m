mma_ruido_branco
%% Divergência KL


dimensoes = 1:3;
tamanhos_amostras = 10.^[1:5];
intervalo = 1;
duracao_efetiva = duracao - intervalo;
indices_intervalo = intervalo*fs;
instantes = 0:intervalo:duracao_efetiva-intervalo;
qtd_urnas = 21;

KL_forcas = zeros(5,duracao_efetiva,3);
KL_resps = zeros(5,duracao_efetiva,3);

for indice_tamanho = 1:5

    tamanho_atual = tamanhos_amostras(indice_tamanho);



for m_atual = dimensoes

indice_kl = 1;

for instante_atual = instantes
    
    if m_atual == 1
        indices1 = instante_atual*fs+1;
    else
        indices1 = (instante_atual*fs+1)*ones(1,m_atual) + [0:m_atual-1];
    end

    indices2 = indices1 + indices_intervalo-1;

    forcas1 = realizacoes_ruido_branco(1:tamanho_atual,indices1)';
    forcas2 = realizacoes_ruido_branco(1:tamanho_atual,indices2)';

    mins_forca1 = min(forcas1,[],2);
    maxs_forca1 = max(forcas1,[],2);
    
    mins_forca2 = min(forcas2,[],2);
    maxs_forca2 = max(forcas2,[],2);



    respostas1 = realizacoes_respostas(1:tamanho_atual,indices1)';
    respostas2 = realizacoes_respostas(1:tamanho_atual,indices2)';

    mins_resp1 = min(respostas1,[],2);
    maxs_resp1 = max(respostas1,[],2);
    
    mins_resp2 = min(respostas2,[],2);
    maxs_resp2 = max(respostas2,[],2);



    mins_gerais_forca = zeros(m_atual,1);
    maxs_gerais_forca = zeros(m_atual,1);

    mins_gerais_resp = zeros(m_atual,1);
    maxs_gerais_resp = zeros(m_atual,1);

    for indice_dimensao = 1:m_atual

        mins_gerais_forca(indice_dimensao) = min([mins_forca1(indice_dimensao),mins_forca2(indice_dimensao)]);
        maxs_gerais_forca(indice_dimensao) = max([maxs_forca1(indice_dimensao),maxs_forca2(indice_dimensao)]);

        mins_gerais_resp(indice_dimensao) = min([mins_resp1(indice_dimensao),mins_resp2(indice_dimensao)]);
        maxs_gerais_resp(indice_dimensao) = max([maxs_resp1(indice_dimensao),maxs_resp2(indice_dimensao)]);


    end

    
    [histograma_f1,pos_media_urnas_forcas] = gerarPDF(forcas1,qtd_urnas,mins_gerais_forca,maxs_gerais_forca,m_atual);
    [histograma_f2,~] = gerarPDF(forcas2,qtd_urnas,mins_gerais_forca,maxs_gerais_forca,m_atual);

    largura_urnas_forcas = pos_media_urnas_forcas(:,2) - pos_media_urnas_forcas(:,1);
    
    KL1_forcas = abs(divergencia_KL(histograma_f1,histograma_f2,largura_urnas_forcas));
    KL2_forcas = abs(divergencia_KL(histograma_f2,histograma_f1,largura_urnas_forcas));

    KL_forcas(indice_tamanho,indice_kl,m_atual) = min([KL1_forcas,KL2_forcas]);

    


    [histograma_x1,pos_media_urnas_resps] = gerarPDF(respostas1,qtd_urnas,mins_gerais_resp,maxs_gerais_resp,m_atual);
    [histograma_x2,~] = gerarPDF(respostas2,qtd_urnas,mins_gerais_resp,maxs_gerais_resp,m_atual);

    largura_urnas_resps = pos_media_urnas_resps(:,2) - pos_media_urnas_resps(:,1);
    
    KL1_resps = abs(divergencia_KL(histograma_x1,histograma_x2,largura_urnas_resps));
    KL2_resps = abs(divergencia_KL(histograma_x2,histograma_x1,largura_urnas_resps));

    KL_resps(indice_tamanho,indice_kl,m_atual) = min([KL1_resps,KL2_resps]);


    indice_kl = 1 + indice_kl;

end
end
end
%% Gráficos
for m_atual = dimensoes

legenda_dim = sprintf("%d",m_atual);

figure(m_atual)
colororder(minhasCores)
plot(instantes,KL_forcas(:,:,m_atual),LineWidth=3)

set(gca,'yscale','log','fontsize',15)
%ylim([0,3*max(KL_forcas)])

title(["${_{n}\textrm{\textbf{samp}}_{\mathcal{F}(t)}}$ KL-Divergences";"for $\Delta t = 1$ s and $m="+legenda_dim+"$"],FontSize=20,Interpreter="latex")
xlabel("$t_1$ [s]",FontSize=20,Interpreter="latex")
ylabel("$\hat{\textrm{KL}}_{\min}\left({_{n}\hat{p}_{\mathcal{F}(t_1)}},{_{n}\hat{p}_{\mathcal{F}(t_1+\Delta t)}}\right)$",FontSize=20,Interpreter="latex")




figure(m_atual+3)
colororder(minhasCores)
plot(instantes,KL_resps(:,:,m_atual),LineWidth=3)

set(gca,'yscale','log','fontsize',15)
%ylim([0,3*max(KL_forcas)])

title(["${_{n}\textrm{\textbf{samp}}_{\mathcal{X}(t)}}$ KL-Divergences";"for $\zeta=0.05$, $\Delta t = 1$ s and $m="+legenda_dim+"$"],FontSize=20,Interpreter="latex")
xlabel("$t_1$ [s]",FontSize=20,Interpreter="latex")
ylabel("$\hat{\textrm{KL}}_{\min}\left({_{n}\hat{p}_{\mathcal{X}(t_1)}},{_{n}\hat{p}_{\mathcal{X}(t_1+\Delta t)}}\right)$",FontSize=20,Interpreter="latex")
end