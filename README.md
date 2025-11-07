# Predição AUC do Raltegravir a partir de 3 amostras 
Abordagem baseada em aprendizado de máquina para prever a AUC do RAL a partir de apenas três pontos de amostragem: 0,5h (C0.5), 2h (C2) e 4h (C4) pós-dose. 
Para tal quatro algoritmos (SVM, Random Forest, GLMNet e XGBoost) utilizando dados simulados por Monte Carlo, baseados em modelos de farmacocinética populacional foram treinados e validados com dados de perfis simulados e de pacientes reais. 
Para ampliar a aplicabilidade clínica do modelo, desenvolvemos um aplicativo interativo em Shiny. 
