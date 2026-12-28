mma_ruido_branco

indices = [1,51,251,501,1001,n_amostras-fs];
qtd_urnas = 21;
%% Histogramas da resposta

for indice_atual = indices

    figure
    
    tempo_atual = sprintf("%.0f",tempo(indice_atual));
    respostas_deste_instante = realizacoes_respostas(:,indice_atual);

    histogram(respostas_deste_instante,FaceColor=meuVermelho,EdgeColor=meuPreto,NumBins=qtd_urnas,Normalization="pdf")
    
    xlim([-1.1,1.1])
    set(gca,'fontsize',15)

    title("${_{n_r}\textrm{\textbf{samp}}_{\mathcal{X}(t)}}$ distribution at $t="+ tempo_atual+"$ s",FontSize=20,Interpreter="latex")
    xlabel("${_{n_r}\textrm{\textbf{samp}}_{\mathcal{X}(t)}}$ [m]",FontSize=20,Interpreter="latex")
    ylabel("${_{n_r}\hat{p}_{\mathcal{X}(t)}}$",FontSize=20,Interpreter="latex")
end
