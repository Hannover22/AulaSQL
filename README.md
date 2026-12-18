# 🗄️ AulaSQL

Repositório dedicado ao aprendizado e à prática de **SQL Server e T-SQL**, reunindo exercícios, consultas e implementações de banco de dados desenvolvidas durante as aulas de banco de dados.

## 📋 Sobre o projeto

O AulaSQL reúne atividades práticas que exploram conceitos de bancos de dados relacionais, desde a criação e manipulação de tabelas até a implementação de regras de negócio diretamente no banco de dados.

O repositório conta com dois projetos principais:

- **Sistema Acadêmico:** gerenciamento de alunos, matrículas, disciplinas, notas e situações acadêmicas.
- **Sistema de Biblioteca:** gerenciamento de usuários, livros, autores e empréstimos, incluindo regras de devolução e controle de atrasos.

## 🛠️ Tecnologias utilizadas

- **Microsoft SQL Server** – Sistema gerenciador de banco de dados.
- **T-SQL** – Linguagem utilizada para criação, consulta e manipulação dos dados.
- **SQL Server Management Studio (SSMS)** – Ambiente utilizado para executar e administrar os scripts.

## 📁 Estrutura do repositório

| Arquivo | Descrição |
|---|---|
| `AlunoQuery.sql` | Script de criação e manipulação de um banco de dados acadêmico. |
| `Biblioteca5by5.sql` | Script de criação e implementação de um sistema de gerenciamento de biblioteca. |

## 🎓 Projeto acadêmico

O arquivo `AlunoQuery.sql` contém a estrutura de um sistema acadêmico, contemplando:

- Cadastro de alunos e telefones.
- Gerenciamento de matrículas.
- Cadastro de disciplinas.
- Matrícula de alunos em disciplinas.
- Armazenamento de notas e faltas.
- Cálculo automático de médias.
- Atualização da situação acadêmica dos alunos.
- Encerramento de semestre por meio de procedures.

### Conceitos SQL aplicados

- Criação de tabelas e relacionamentos.
- Chaves primárias e estrangeiras.
- Constraints.
- Consultas com `JOIN`.
- Stored Procedures.
- Triggers.
- Cursores.

## 📚 Projeto Biblioteca 5by5

O arquivo `Biblioteca5by5.sql` implementa um banco de dados para gerenciamento de uma biblioteca.

O sistema contempla:

- Cadastro de usuários.
- Cadastro de telefones.
- Cadastro de livros e autores.
- Relacionamento entre livros e autores.
- Controle de quantidade de exemplares.
- Registro e gerenciamento de empréstimos.
- Controle de datas previstas e efetivas de devolução.
- Identificação de empréstimos atrasados.
- Controle da situação dos usuários.

### Regras de negócio implementadas

O projeto utiliza procedures e triggers para automatizar operações e garantir o cumprimento das regras de empréstimo.

Entre elas:

- **GERA_EMPRESTIMO:** realiza o registro de um novo empréstimo.
- **EMPRESTA_LIVRO:** atualiza a quantidade disponível, define a data prevista de devolução e atualiza a situação do usuário.
- **ATUALIZA_STATUS:** verifica empréstimos atrasados e atualiza a situação do usuário.
- **DEVOLVE_LIVRO:** registra a devolução, restaura a quantidade de exemplares e atualiza a situação do usuário conforme seus outros empréstimos.

O prazo de devolução utilizado no sistema é de 7 dias.

## 🚀 Como executar os scripts

1. Instale o Microsoft SQL Server.
2. Instale o SQL Server Management Studio (SSMS).
3. Clone o repositório:

   ```bash
   git clone https://github.com/Hannover22/AulaSQL.git
   ```

4. Abra o SSMS e conecte-se à sua instância do SQL Server.
5. Abra o arquivo SQL desejado.
6. Execute o script utilizando o botão **Executar** ou a tecla `F5`.

> **Atenção:** os scripts criam bancos de dados e objetos diretamente no SQL Server. Recomenda-se executá-los em um ambiente de testes.

## 🎯 Objetivos de aprendizado

- Desenvolver conhecimentos em SQL Server e T-SQL.
- Compreender a modelagem de bancos de dados relacionais.
- Trabalhar com relacionamentos e integridade referencial.
- Desenvolver consultas utilizando múltiplas tabelas.
- Criar Stored Procedures para automatizar operações.
- Implementar Triggers para aplicar regras de negócio.
- Trabalhar com funções, variáveis e estruturas de controle.
- Desenvolver soluções utilizando lógica diretamente no banco de dados.

## 👨‍💻 Autor

Desenvolvido por [Hannover22](https://github.com/Hannover22).

----

*Repositório desenvolvido para fins educacionais, reunindo atividades práticas e projetos de aprendizado em banco de dados.*
