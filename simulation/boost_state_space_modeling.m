clear all
close all
clc

%% Definicao dos elementos do conversor

Vin = 50;
fs = 50e3; % frequencia de chaveamento
D = 0.5;
D_ = (1-D);

L1 = 2200e-6;
C1 = 220e-6;
L2 = 2200e-6;
C2 = 220e-6;
R = 3.3333;

%% Matrizes do modelo por Espaco de Estados

K = [L1 0 0 0;
     0 L2 0 0;
     0 0 C1 0;
     0 0 0 C2];

U = Vin;

% Etapa 1 --> SW2 = off
Aon = [0 0 0 0;
       0 0 1 -1;
       0 -1 0 0;
       0 1 0 -1/R];

Bon = [1; 0; 0; 0];
Con = [0 0 0 1];
Eon = 0;

% Etapa 2 --> SW2 = on
Aoff = [0 0 -1 0;
        0 0 1 -1;
        1 -1 0 0;
        0 1 0 -1/R];

Boff = [1; 0; 0; 0];
Coff = Con;
Eoff = Eon;

%% Definicao das Matrizes Medias

A = D*Aon + D_*Aoff;
B = D*Bon + D_*Boff;
C = D*Con + D_*Coff;
E = D*Eon + D_*Eoff;

%% Calculo dos Valores Medios

X = -inv(A)*B*U
Y = (-C*inv(A)*B + E)*U

%% Forma Padrao de Representacao em Espaco de Estados

Ap = inv(K)*A;

% Ap = d*Aon + (1-d)*Aoff, considerando d = dmed + delta_d
% Ap = (d + delta_d)*Aon + [1 - (d + delta_d)]*Aoff
% Termo de perturbacao: delta_d*(Aon - Aoff)

Bp = [inv(K)*B inv(K)*((Aon - Aoff)*X + (Bon - Boff)*U)];
Cp = C;
Ep = [E ((Con - Coff)*X + (Eon - Eoff)*U)];

sys = ss(Ap, Bp, Cp, Ep)

%% Conversao para funcao de transferencia

% Gvd: relacao entre tensao de saida e variacao da razao ciclica
[num, den] = ss2tf(Ap, Bp, Cp, Ep, 2);
Gvd = tf(num, den)

% Gvu: relacao entre tensao de saida e variacao da tensao de entrada
[num2, den2] = ss2tf(Ap, Bp, Cp, Ep, 1);
Gvu = tf(num2, den2)

%% Analises

figure
rlocus(Gvd)
title('Lugar das raizes de Gvd')
grid on

figure
rlocus(Gvu)
title('Lugar das raizes de Gvu')
grid on

figure
bode(Gvd)
grid on
title('Bode de Gvd')

figure
bode(Gvu)
grid on
title('Bode de Gvu')

figure
step(Gvd)
grid on
title('Step de Gvd')

figure
step(Gvu)
grid on
title('Step de Gvu')
