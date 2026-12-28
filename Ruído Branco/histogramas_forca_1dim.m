mma_ruido_branco

indices = [1,51,251,501,1001,n_amostras-fs];
qtd_urnas = 21;
%% Histogramas do forçamento

for indice_atual = indices

    figure
    
    tempo_atual = sprintf("%.0f",tempo(indice_atual));
    forcas_deste_instante = realizacoes_ruido_branco(:,indice_atual);

    histogram(forcas_deste_instante,FaceColor=meuVermelho,EdgeColor=meuPreto,NumBins=qtd_urnas,Normalization="pdf")

    set(gca,'fontsize',15)
    title("${_{n_r}\textrm{\textbf{samp}}_{\mathcal{F}(t)}}$ distribution at $t="+ tempo_atual+"$ s",FontSize=20,Interpreter="latex")
    xlabel("${_{n_r}\textrm{\textbf{samp}}_{\mathcal{F}(t)}}$ [N]",FontSize=20,Interpreter="latex")
    ylabel("${_{n_r}\hat{p}_{\mathcal{F}(t)}}$",FontSize=20,Interpreter="latex")
end