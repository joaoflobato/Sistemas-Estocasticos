mma_ruido_branco

indices = [0,1,10,26]*fs+1;
indices_dif_t1t2 = [1,2,3,4]*fs;
qtd_urnas = 21;
%% Histogramas da resposta

for indice_vetor_indices = 1:numel(indices)
    

    indice_1 = indices(indice_vetor_indices);
    indice_2 = indice_1 + round(indices_dif_t1t2(indice_vetor_indices));

    
    tempos_atuais = sprintf("(t_1,t_2)=(%.2f,%.2f)",tempo(indice_1),tempo(indice_2));
    respostas_deste_instante = realizacoes_respostas(:,[indice_1,indice_2]);
    
    figure
    histogram2(respostas_deste_instante(:,1),respostas_deste_instante(:,2),Normalization="pdf",FaceColor=meuVermelho,EdgeColor=meuPreto,NumBins=qtd_urnas*[1,1])

    xlim([-1.1,1.1])
    ylim([-1.1,1.1])

    set(gca,'fontsize',15)
    title(["Response Joint Distribution";"at $"+ tempos_atuais+"$ s"],FontSize=20,Interpreter="latex")
    xlabel("${_{n_r}\textrm{\textbf{samp}}_{\mathcal{X}(t_1)}}$ [m]",FontSize=20,Interpreter="latex")
    ylabel("${_{n_r}\textrm{\textbf{samp}}_{\mathcal{X}(t_2)}}$ [m]",FontSize=20,Interpreter="latex")
    zlabel("${_{n_r}\hat{p}_{[\mathcal{X}(t_1),\mathcal{X}(t_2)]}}$",FontSize=20,Interpreter="latex")

end