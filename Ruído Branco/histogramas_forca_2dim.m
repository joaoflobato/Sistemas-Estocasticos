mma_ruido_branco

indices = [0,1,10,29.98]*fs+1;
indices_dif_t1t2 = [0.02,0.02,0.02,0.02]*fs;
qtd_urnas = 21;
%% Histogramas do forçamento

for indice_vetor_indices = 1:numel(indices)
    

    indice_1 = indices(indice_vetor_indices);
    indice_2 = indice_1 + round(indices_dif_t1t2(indice_vetor_indices));
    
    
    tempos_atuais = sprintf("(t_1,t_2)=(%.2f,%.2f)",tempo(indice_1),tempo(indice_2));
    forcas_deste_instante = realizacoes_ruido_branco(:,[indice_1,indice_2]);

    figure
    histogram2(forcas_deste_instante(:,1),forcas_deste_instante(:,2),Normalization="pdf",FaceColor=meuVermelho,EdgeColor=meuPreto,NumBins=qtd_urnas*[1,1])

    set(gca,'fontsize',15)
    title(["Force joint distribution";"at $"+ tempos_atuais+"$ s"],FontSize=20,Interpreter="latex")
    xlabel("${_{n_r}\textrm{\textbf{samp}}_{\mathcal{F}(t_1)}}$ [N]",FontSize=20,Interpreter="latex")
    ylabel("${_{n_r}\textrm{\textbf{samp}}_{\mathcal{F}(t_2)}}$ [N]",FontSize=20,Interpreter="latex")
    zlabel("${_{n_r}\hat{p}_{[\mathcal{F}(t_1),\mathcal{F}(t_2)]}}$",FontSize=20,Interpreter="latex")
end