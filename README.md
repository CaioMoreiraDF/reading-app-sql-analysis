# Análise SQL de um Aplicativo de Leitura

> **EN:** SQL-only analysis of a reading-app PostgreSQL database (books, authors, publishers, ratings, reviews): data-quality checks, table relationships and five business queries (JOINs, subqueries, aggregations, HAVING) to support a new product's value proposition.

## Desafio

Com a pandemia, as pessoas passaram a ler mais e surgiram startups com aplicativos para leitores. O objetivo foi explorar o banco de dados de um desses serviços por meio de **consultas SQL** e extrair informações que sustentem a **proposta de valor de um novo produto**: o que há no catálogo, como os usuários avaliam e comentam os livros e quais autores, editoras e perfis de usuário se destacam.

**Perguntas respondidas**
1. Quantos livros foram publicados após 1º de janeiro de 2000?
2. Quantas resenhas e qual nota média cada livro recebeu?
3. Qual editora publicou mais livros com mais de 50 páginas?
4. Qual autor tem a nota média mais alta, considerando livros com pelo menos 50 avaliações?
5. Qual é o número médio de resenhas entre os usuários que avaliaram mais de 50 livros?

## Dados

Banco PostgreSQL com cinco tabelas, fornecido pelo bootcamp de Análise de Dados da TripleTen.

| Tabela | Registros | Observação |
|:---|:---|:---|
| `books` | 1.000 | tabela central, ligada às demais por `book_id` |
| `authors` | 636 | 260 registros reúnem mais de um nome (parcerias) |
| `publishers` | 340 | há nomes parecidos com identificadores diferentes |
| `ratings` | 6.456 | ~6,5 avaliações por livro |
| `reviews` | 2.793 | 994 livros com resenha (6 sem) |

## Ações

- **Exploração de cada tabela** só com SQL: tipos, nulos, valores únicos, duplicados, intervalos e valores extremos.
- **Relações entre as tabelas:** cardinalidade (um para muitos), chaves órfãs e usuários (`username`) sem tabela própria.
- **Cinco consultas** com `JOIN`, subconsultas, `GROUP BY`, `HAVING`, `UNION ALL`, `COALESCE` e funções de agregação. O Pandas só executa e exibe os resultados.
- **Conclusão a cada resultado**, com as ressalvas de qualidade de dados.

## Resultados

- **81,9%** do catálogo (819 livros) foi publicado após 01/01/2000.
- Cada livro tem entre **0 e 7 resenhas** e nota média entre **1,5 e 5,0**; apenas 6 livros não têm resenha.
- A **Penguin Books** lidera em livros com mais de 50 páginas (**42**), seguida da Vintage (31).
- O autor mais bem avaliado é **J.K. Rowling/Mary GrandPré** (nota média **4,29**, 310 avaliações de 4 livros).
- Os **6 usuários** que avaliaram mais de 50 livros escrevem em média **24,33 resenhas**, acima da média geral (~17,5), em um grupo pequeno que pede cautela.

## Ferramentas

SQL (PostgreSQL), Python (Pandas, SQLAlchemy), Jupyter Notebook.

## Estrutura

- `notebooks/analise_sql_app_leitura.ipynb`: exploração, consultas, resultados e conclusões (com as saídas salvas).
- `sql/consultas_tarefas.sql`: as consultas das cinco tarefas, em um único arquivo.

## Observação sobre reprodução

O banco de dados é acessado pela plataforma do bootcamp e as credenciais não fazem parte deste repositório. Por isso, o notebook traz os resultados já executados, e as consultas ficam disponíveis em `sql/consultas_tarefas.sql`. Para rodar o notebook com outro banco PostgreSQL de mesmo esquema, defina as variáveis de ambiente `DB_USER`, `DB_PASSWORD`, `DB_HOST` e `DB_NAME`.

**Autor:** Caio Moreira · [LinkedIn](https://linkedin.com/in/caio-moreira-freitas)
