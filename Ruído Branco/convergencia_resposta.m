mma_ruido_branco
%%

tamanhos_amostra = [2:99,round(10.^linspace(2,5,102))];
instantes = [0,1,5,15,30];

medias = zeros(numel(instantes),numel(tamanhos_amostra));
desvios_pad = zeros(numel(instantes),numel(tamanhos_amostra));

for indice_amostras = 1:numel(tamanhos_amostra)
    
    tamanho_atual = tamanhos_amostra(indice_amostras);

    for indice_tempos = 1:numel(instantes);
        
        indice_vetor_tempo = indice_tempos*fs+1;

        amostra_atual = realizacoes_respostas(1:tamanho_atual,indice_vetor_tempo);
        medias(indice_tempos,indice_amostras) = mean(amostra_atual);
        desvios_pad(indice_tempos,indice_amostras) = std(amostra_atual);

    end
end

modulo_medias = abs(medias(:,2:end)-medias(:,1:end-1));
modulo_desv_pads = abs(desvios_pad(:,2:end)-desvios_pad(:,1:end-1));

%%
colororder(minhasCores)
plot(tamanhos_amostra(2:end),modulo_medias,LineWidth=3)
xticks(10.^[0:5])
yticks(10.^[-5:0])
set(gca,'xscale','log','yscale','log','fontsize',15)

title("Convergence of ${_{n}\hat{\mu}_{\mathcal{X}(t)}}$",FontSize=25,Interpreter="latex")
xlabel("Sample size $n$",FontSize=20,Interpreter="latex")
ylabel("$| _{n}\hat{\mu}_{\mathcal{X}(t)}- {_{n-k}\hat{\mu}_{\mathcal{X}(t)}}|$",FontSize=20,Interpreter="latex")
%%
figure

colororder(minhasCores)
plot(tamanhos_amostra(2:end),modulo_desv_pads,LineWidth=3)
xticks(10.^[0:5])
yticks(10.^[-5:0])
set(gca,'xscale','log','yscale','log','fontsize',15)

title("Convergence of ${_{n}\hat{\sigma}_{\mathcal{X}(t)}}$",FontSize=25,Interpreter="latex")
xlabel("Sample size $n$",FontSize=20,Interpreter="latex")
ylabel("$| _{n}\hat{\sigma}_{\mathcal{X}(t)}- {_{n-k}\hat{\sigma}_{\mathcal{X}(t)}}|$",FontSize=20,Interpreter="latex")