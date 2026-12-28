mma_ruido_branco
%% Correlação


realizacoes_ruido_branco = realizacoes_ruido_branco(:,n_amostras-6*fs:n_amostras-fs);

correlacao_forcamentos = 1/qtd_realizacoes*(realizacoes_ruido_branco'*realizacoes_ruido_branco);
correlacao_forcamentos_diag = diag(flip(correlacao_forcamentos,2));

%% Densidade espectral

varredura_freq = linspace(-pi*fs,pi*fs,numel(correlacao_forcamentos_diag));
espectro = abs(fftshift(fft(correlacao_forcamentos_diag)))/numel(correlacao_forcamentos_diag);

plot(varredura_freq,espectro,Color=meuVermelho,LineWidth=3)
%stem(varredura_freq,espectro,"filled",Color=meuVermelho)
set(gca,'fontsize',15)

xlim([-1.1*pi*fs,1.1*pi*fs])
ylim([0,1.5*max(espectro)])
xticks(-50*pi:25*pi:50*pi)
xticklabels(["-50\pi","-25\pi","0","25\pi","50\pi"])

title(["${_{n_r}\textrm{\textbf{samp}}_{\mathcal{F}}}$ spectral density";"for $t \in [25,30]$ s"],FontSize=20,Interpreter="latex")
xlabel("$\nu$ [rad/s]",FontSize=20,Interpreter="latex")
ylabel("$\hat{\mathcal{F}}_{\textrm{s.d.}}$",FontSize=20,Interpreter="latex")