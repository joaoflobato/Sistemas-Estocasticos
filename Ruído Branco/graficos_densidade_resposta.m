addpath("../Configurações Sistemas/","../Funções/")
mma_configuracoes

matriz_espectros = load("Arquivo espectros resp.txt");
varredura_freq = linspace(-pi*fs,pi*fs,size(matriz_espectros,2));
%% Gráfico 1
colororder(minhasCores)
plot(varredura_freq,matriz_espectros,LineWidth=3)
set(gca,'yscale','log','fontsize',15)

xlim([-15,15])
ylim([10^-9,10^-1])
yticks(10.^[-8:2:2])

title(["${_{n_r}\textrm{\textbf{samp}}_{\mathcal{X}}}$ spectral density";"for $t \in [25,30]$ s"],FontSize=20,Interpreter="latex")
xlabel("$\nu$ [rad/s]",FontSize=20,Interpreter="latex")
ylabel("$\hat{\mathcal{X}}_{\textrm{s.d.}}$",FontSize=20,Interpreter="latex")
%% Gráfico 2
vetor_zetas = [0.01,0.2,1,5,10];
frequencias_maximas = zeros(1,size(matriz_espectros,1));

for indice_zeta = 1:size(matriz_espectros,1)

    espectro_atual = matriz_espectros(indice_zeta,:);
    [frequencia_pico,indice_maximo] = max(espectro_atual);
    frequencias_maximas(indice_zeta) = abs(frequencia_pico);

end
figure
colororder(minhasCores)
plot(vetor_zetas,frequencias_maximas,LineWidth=3)
set(gca,'xscale','log','yscale','log','fontsize',15)

%xlim([-15,15])
%ylim([10^-9,10^-1])
%yticks(10.^[-8:2:2])

title(["Peak angular frequencies"],FontSize=20,Interpreter="latex")
xlabel("$\zeta$",FontSize=20,Interpreter="latex")
ylabel("$\nu^{\ast}$ [rad/s]",FontSize=20,Interpreter="latex")
