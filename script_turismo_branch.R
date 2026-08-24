# Script roteiro para a atividade 2 - aula 7 - dados de turismo




# Etapa 1: Leitura e manipulação dos dados na branch "main”
# Leitura e verificação do banco
# Atribuindo legendas dos rótulos das variáveis qualitativas

dados = read.csv("dados_turismo.csv", header = T, sep = ";")
str(dados)
summary(dados)



# Etapa 2: Análise descritiva de dados na branch "analise-descritiva”
# Tabelas e gráficos de distribuição de frequências das variáveis qualitativas
# Medidas descritivas para variáveis quantitativas

f_sexo = round(prop.table(table(dados$sexo, useNA="no")) * 100, 2)
barplot (f_sexo, main = "Distribuição de frequências dos turistas segundo sexo", xlab = "sexo",
         ylab = "%")
f_estab = round(prop.table(table(dados$estabelecimento, useNA="no")) * 100, 2)
barplot (f_estab, main = "Distribuição de frequências dos turistas segundo tipo de
         estabelecimento de estadia", xlab = "tipo de estabelecimento", ylab = "%")
f_sexo_estab = round(prop.table(table(dados$sexo, dados$estabelecimento, useNA="no"),
                                 margin = 2) * 100, 2)
barplot(f_sexo_estab, main = "Distribuição dos turistas segundo sexo por tipo de
estabelecimento", xlab = "tipo de estabelecimento", ylab = "%", beside = TRUE)






# Etapa 3: Análise inferencial na branch "analise-inferencial”
# Teste de comparação de médias das variáveis quantitativas por dois grupos de variáveis
# qualitativas



