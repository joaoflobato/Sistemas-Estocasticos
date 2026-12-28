addpath("../Configurações Sistemas/","../Funções/")
configuracoes_cores
%% Simulações


qtd_distros = 4;
maximos_amostras = zeros(qtd_distros,5);

tamanhos_amostra = 10.^[1:5];

rng('default')      %Garante reprodutibilidade
for indice_tamanho = 1:5

tamanho_atual = tamanhos_amostra(indice_tamanho);
repeticoes = 10^6/tamanho_atual;
vetor_maximos_abs = zeros(qtd_distros,repeticoes);


for indice_repeticao = 1:repeticoes
    
    amostra_uniforme = rand(1,tamanho_atual);
    amostra_normal = randn(1,tamanho_atual);
    amostra_exp = -log(1-amostra_uniforme);
    amostra_cauchy = tan(pi*(amostra_uniforme-1/2));
    amostra_pareto = 1 ./ (1 - amostra_uniforme);

    vetor_maximos_abs(:,indice_repeticao) = [max(amostra_exp);max(abs(amostra_normal));max(amostra_pareto);max(abs(amostra_cauchy))];

end


maximos_amostras(:,indice_tamanho) = mean(vetor_maximos_abs,2);

end
%% Gráficos

colororder(minhasCores)
plot(tamanhos_amostra,maximos_amostras,LineWidth=3)
set(gca,'xscale','log','yscale','log','fontsize',15)

title("Expected absolute maxima",FontSize=20,Interpreter="latex")
xlabel("$n_r$",FontSize=20,Interpreter="latex")
ylabel("$\max|{_{n_r}\textrm{\textbf{samp}}}|$",FontSize=20,Interpreter="latex")

