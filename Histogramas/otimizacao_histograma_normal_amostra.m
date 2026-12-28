addpath("../Configurações Sistemas/","../Funções/")
configuracoes_cores

%% Simulações


m = 1;
media = 0;
desvio_pad = 1;

pdf_normal = @(x) exp(-(x-media).^2/(2*desvio_pad^2))/(desvio_pad*sqrt(2*pi));

quantidades_urnas = [1:99,round(10.^[2:0.5:5])];
vetor_tamanhos = 10.^[1:5];
vetor_urnas_otimas = zeros(1,numel(vetor_tamanhos));


rng('default')      %Garante reprodutibilidade
hold on
for indice_tamanho = 1:numel(vetor_tamanhos)

n_r = vetor_tamanhos(indice_tamanho);
repeticoes = 10^6/n_r;
 
colecao_mses = zeros(repeticoes,numel(quantidades_urnas));


for indice_rep = 1:repeticoes

amostra = media+desvio_pad*randn(m,n_r);
mins_amostra = min(amostra,[],2);
maxs_amostra = max(amostra,[],2);
valores_mse = zeros(1,numel(quantidades_urnas));

for indice_urnas = 1:numel(quantidades_urnas)

n_urnas_atual = quantidades_urnas(indice_urnas);
[alturas_norm,pos_med_meio] = gerarPDF(amostra,n_urnas_atual,mins_amostra,maxs_amostra,m);
alturas_exatas = pdf_normal(pos_med_meio);

mse_hist_pdf = mean((alturas_norm-alturas_exatas).^2);
valores_mse(indice_urnas) = mse_hist_pdf;

end

colecao_mses(indice_rep,:) = valores_mse;

end

media_mses = mean(colecao_mses);
[~,vetor_urnas_otimas(indice_tamanho)] = min(media_mses);

%% Gráficos
colororder(minhasCores)
vies = min(media_mses)*media/2;
loglog(quantidades_urnas,media_mses+vies,LineWidth=3)
end


set(gca,'xscale','log','yscale','log','fontsize',15)

title(["Mean Squared Error (MSE)";"X Number of Bins $n_b$"],Interpreter="latex",FontSize=20)
xticks(10.^[0:5])
xlabel("$n_b$",Interpreter="latex",FontSize=20)
ylabel("MSE",Interpreter="latex",FontSize=20)

legend(["$n_r=10^{"+[1:5]+"}$"],Interpreter="latex",NumColumns=3,FontSize=15)
%% Outro gráfico
figure

semilogx(vetor_tamanhos,vetor_urnas_otimas,LineWidth=3,Color=meuVermelho)



set(gca,'fontsize',15)

title(["Optimal Number of Bins $n_b^{\ast}$";"X Sample Size $n_r$"],Interpreter="latex",FontSize=20)
xlabel("$n_r$",Interpreter="latex",FontSize=20)
ylabel("$n_b^{\ast}$",Interpreter="latex",FontSize=20)