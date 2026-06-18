# \# 🏥 Análise de Dados Hospitalares

# 

# Projeto de análise exploratória de dados hospitalares utilizando \*\*PostgreSQL\*\*, com foco em indicadores operacionais e clínicos para apoio à tomada de decisão.

# 

# \---

# 

# \## 📋 Sobre o Projeto

# 

# Este projeto analisa registros de \*\*1.000 pacientes\*\* de um hospital, respondendo perguntas de negócio relevantes para gestores e equipes de saúde, como:

# 

# \- Quais condições médicas geram maior custo?

# \- Quais doenças têm maior taxa de readmissão?

# \- Qual o tempo médio de internação por condição?

# \- Quais procedimentos geram maior satisfação nos pacientes?

# 

# \---

# 

# \## 🗂️ Fonte dos Dados

# 

# \- \*\*Dataset:\*\* Hospital Patient Records Dataset

# \- \*\*Fonte:\*\* \[Kaggle](https://www.kaggle.com)

# \- \*\*Volume:\*\* 1.000 registros de pacientes

# \- \*\*Formato:\*\* CSV

# 

# \### Colunas disponíveis

# 

# | Coluna | Descrição |

# |---|---|

# | patient\_id | Identificador do paciente |

# | age | Idade do paciente |

# | gender | Sexo (Male/Female) |

# | condition | Condição médica / diagnóstico |

# | procedure | Procedimento realizado |

# | cost | Custo do atendimento (USD) |

# | length\_of\_stay | Tempo de internação (dias) |

# | readmission | Houve readmissão? (Yes/No) |

# | outcome | Desfecho (Recovered/Stable) |

# | satisfaction | Satisfação do paciente (1 a 5) |

# 

# \---

# 

# \## 🛠️ Ferramentas Utilizadas

# 

# \- \*\*PostgreSQL\*\* — banco de dados relacional

# \- \*\*DBeaver\*\* — interface para execução das consultas SQL

# \- \*\*Git/GitHub\*\* — versionamento e publicação do projeto

# 

# \---

# 

# \## 📊 Análises Realizadas

# 

# \### 1. Total de pacientes por condição médica

# Identificação das condições com maior volume de atendimentos.

# 

# \### 2. Custo médio por condição

# Cancer lidera com custo médio de \*\*$25.000\*\*, enquanto Allergic Reaction tem o menor custo com \*\*$100\*\*.

# 

# \### 3. Taxa de readmissão por condição

# \- \*\*Heart Attack:\*\* 100% de readmissão — todos os pacientes retornaram

# \- \*\*Heart Disease:\*\* 98,5% de readmissão

# \- \*\*Hypertension, Diabetes e outros:\*\* 0% de readmissão

# 

# \### 4. Tempo médio de internação

# \- \*\*Cancer:\*\* maior média com 42,7 dias (máximo de 76 dias)

# \- \*\*Allergic Reaction:\*\* menor média com 34,2 dias (mínimo de 1 dia)

# 

# \### 5. Satisfação média por procedimento

# \- \*\*X-Ray and Splint\*\* e \*\*Epinephrine Injection:\*\* satisfação máxima (5,0)

# \- \*\*CT Scan and Medication\*\* e \*\*Cardiac Catheterization:\*\* menor satisfação (2,0)

# \- Padrão identificado: procedimentos simples geram maior satisfação

# 

# \### 6. Distribuição de desfechos por condição

# Análise da proporção de pacientes recuperados versus estáveis por condição médica.

# 

# \### 7. Painel resumo executivo

# Visão 360° consolidando todas as métricas por condição em uma única consulta.

# 

# \---

# 

# \## 💡 Principais Insights

# 

# \- Doenças oncológicas concentram os maiores custos e tempos de internação

# \- Condições cardíacas têm as maiores taxas de readmissão, sinalizando necessidade de acompanhamento pós-alta

# \- Existe correlação negativa entre complexidade do procedimento e satisfação do paciente

# \- A distribuição de pacientes é equilibrada entre as 15 condições (\~65-67 por condição)

# 

# \---

# 

# \## 📁 Arquivos do Repositório

# 

# ```

# projeto-analise-hospitalar/

# │

# ├── analise\_hospitalar.sql     # Script completo com as 7 consultas comentadas

# ├── hospital\_data\_analysis.csv # Base de dados utilizada

# └── README.md                  # Documentação do projeto

# ```

# 

# \---

# 

# \## 🚀 Como Reproduzir o Projeto

# 

# 1\. Instale o \[PostgreSQL](https://www.postgresql.org/download/)

# 2\. Instale o \[DBeaver](https://dbeaver.io/download/)

# 3\. Crie um banco de dados chamado `hospital\_analytics`

# 4\. Execute o script `analise\_hospitalar.sql` no DBeaver

# 5\. Importe o arquivo CSV para a tabela `pacientes`

# 6\. Execute as consultas e explore os resultados

# 

# \---

# 

# \## 👨‍💻 Autor

# 

# Andrew Oliveira Venancio

# \- LinkedIn: https://www.linkedin.com/in/andrew-venancio/

# \- GitHub: https://github.com/andrewvenan

