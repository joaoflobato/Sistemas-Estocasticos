addpath("../Configurações Sistemas/","../Funções/")
configuracoes_cores
%% Simulações


n_r = 10^5;
repeticoes = 10^6/n_r;
m = 1;
media = 0;



quantidades_urnas = [2:99,round(10.^[2:0.25:4])];


vetor_dp = [0.1,0.5,1,2,10];
vetor_urnas_otimas = zeros(1,numel(vetor_dp));


rng('default')      %Garante reprodutibilidade
hold on
for indice_dp = 1:numel(vetor_dp)

colecao_mses = zeros(repeticoes,numel(quantidades_urnas));
desvio_pad = vetor_dp(indice_dp);
pdf_normal = @(x) exp(-(x-media).^2/(2*desvio_pad^2))/(desvio_pad*sqrt(2*pi));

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
[~,vetor_urnas_otimas(indice_dp)] = min(media_mses);

colororder(minhasCores)
loglog(quantidades_urnas,media_mses,LineWidth=3)
end
%% Gráficos



set(gca,'xscale','log','yscale','log','fontsize',15)

title(["Mean Squared Error (MSE)";"X Number of Bins $n_b$"],Interpreter="latex",FontSize=20)
xticks(10.^[0:5])
xlabel("$n_b$",Interpreter="latex",FontSize=20)
ylabel("MSE",Interpreter="latex",FontSize=20)

legend(["$\sigma="+vetor_dp+"$"],Interpreter="latex",NumColumns=3,FontSize=15)
%% Outro gráfico
figure

plot(vetor_dp,vetor_urnas_otimas,LineWidth=3,Color=meuVermelho)



set(gca,'fontsize',15)

title(["Optimal Number of Bins $n_b^{\ast}$";"X Distribution Standard Deviation $\sigma$"],Interpreter="latex",FontSize=20)
xlabel("$\sigma$",Interpreter="latex",FontSize=20)
ylabel("$n_b^{\ast}$",Interpreter="latex",FontSize=20)