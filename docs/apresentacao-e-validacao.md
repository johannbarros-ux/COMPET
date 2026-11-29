# Documentação do COMPET

> Documento de apoio para organização do projeto, preparação da apresentação e registro das validações técnicas.

**Projeto:** COMPET — Um futuro bom para todos os seres  
**Instituição:** IFPB — Campus Campina Grande  
**Disciplina:** Desenvolvimento de Aplicações Web I  
**Integrantes:** Johann, Samara e Kaiky  
**Professor:** Danilo  
**Repositório:** https://github.com/johannbarros-ux/COMPET  
**Última atualização:** [preencher]

---

## 1. Apresentação do projeto

### 1.1 O que é o COMPET?

O COMPET é um projeto acadêmico de desenvolvimento web que busca incentivar a adoção responsável e a doação de animais. A proposta é aproximar pessoas interessadas em adotar, responsáveis que desejam divulgar animais e pessoas que querem apoiar a causa animal.

O site reúne informações sobre o projeto, páginas relacionadas à adoção e à doação, formulários e recursos de interação. Além de apresentar animais, a plataforma procura conscientizar os visitantes sobre as responsabilidades envolvidas em uma adoção, como oferecer alimentação, cuidados veterinários, segurança e atenção.

### 1.2 Problema e proposta

A adoção responsável depende de informação, conscientização e comunicação. O COMPET propõe utilizar uma plataforma web para organizar essas informações e facilitar o acesso dos visitantes a conteúdos e funcionalidades relacionadas à causa animal.

### 1.3 Objetivo geral

Desenvolver uma interface web acessível e responsiva que incentive a adoção responsável, divulgue informações sobre o cuidado animal e apresente formas de participação na causa.

### 1.4 Público-alvo

- Pessoas interessadas em adotar animais;
- Pessoas que desejam divulgar animais para adoção;
- Pessoas interessadas em apoiar iniciativas relacionadas à causa animal.

---

## 2. Estrutura e páginas do site

As páginas atualmente organizadas no projeto incluem:

| Página | Finalidade |
|---|---|
| Início | Apresentar o COMPET e direcionar o visitante às principais áreas do site. |
| Sobre o projeto | Explicar a proposta e os objetivos do COMPET. |
| Adoção | Apresentar a área de consulta e interação com animais disponíveis. |
| Doação | Apresentar informações relacionadas à doação. |
| Cadastro de animais | Permitir o preenchimento de informações para divulgação de um animal. |
| Cadastro | Reunir o formulário de cadastro de usuário. |
| Contato | Disponibilizar informações e meios de contato. |
| Apoie a causa | Apresentar formas de apoiar a iniciativa. |

> Antes da apresentação, confira se todas as páginas estão acessíveis pelos links do site e se suas funcionalidades estão funcionando corretamente.

---

## 3. Tecnologias e recursos utilizados

### 3.1 HTML5

Utilizado para estruturar o conteúdo das páginas, incluindo títulos, textos, imagens, links, navegação, seções e formulários.

### 3.2 CSS3

Utilizado para definir a aparência do site, como cores, tipografia, espaçamentos, dimensões, bordas e organização dos elementos.

Recursos presentes no projeto incluem:

- Box Model;
- Flexbox;
- CSS Grid;
- Variáveis CSS;
- Unidades relativas;
- Media queries;
- Pseudo-classes e pseudo-elementos;
- Estados visuais de foco.

### 3.3 JavaScript

Utilizado para adicionar interatividade e manipular elementos da página (DOM). Entre os recursos implementados no front-end estão:

- Pesquisa e filtragem de animais;
- Favoritos;
- Validação de formulários;
- Criação e exibição dinâmica de informações de animais;
- Armazenamento de informações no navegador por meio de \`localStorage\`.

### 3.4 Bootstrap

**Situação atual:** [preencher após a implementação e os testes].

O manifesto da atividade prevê o uso do Bootstrap em uma parte relevante do projeto. Quando integrado, registre aqui quais componentes foram utilizados e em quais páginas, por exemplo: sistema de grid, cards, botões, formulários ou navbar.

- Página em que foi utilizado: [preencher]
- Componentes utilizados: [preencher]
- Como contribuiu para o projeto: [preencher]

> Não marque o Bootstrap como utilizado enquanto ele não estiver efetivamente integrado ao código.

---

## 4. Funcionalidades do COMPET

Registre aqui o funcionamento real de cada recurso e atualize a lista conforme o projeto evoluir.

| Funcionalidade | Descrição | Situação |
|---|---|---|
| Navegação entre páginas | Links permitem acessar as diferentes áreas do site. | Implementada |
| Pesquisa e filtros | Permitem localizar ou filtrar animais na página de adoção. | Implementada no front-end |
| Favoritos | Permitem marcar animais como favoritos. | Implementada no front-end |
| Formulários | Recebem informações preenchidas pelos visitantes. | Implementados |
| Validação | Verifica informações dos formulários no navegador. | Implementada no front-end |
| Cadastro dinâmico de animais | Permite criar e exibir informações de animais na interface. | Implementada no front-end |
| Armazenamento local | Utiliza \`localStorage\` para manter dados no navegador. | Implementado |

### 4.1 Observação sobre o armazenamento

Atualmente, o armazenamento com \`localStorage\` ocorre no próprio navegador. Isso significa que os dados não são enviados automaticamente para um servidor e não ficam sincronizados entre diferentes dispositivos ou usuários.

A criação de um back-end, de uma API e a integração com MySQL fazem parte do planejamento futuro do projeto. Não devem ser apresentadas como funcionalidades já concluídas.

---

## 5. Responsividade

O projeto utiliza recursos de CSS para adaptar a apresentação das páginas a diferentes tamanhos de tela.

**Recursos utilizados:**
- Flexbox;
- CSS Grid;
- Media queries;
- Unidades relativas.

### Registro dos testes

| Dispositivo / largura | Resultado | Observações |
|---|---|---|
| Computador | [Aprovado / Ajustes necessários] | [preencher] |
| Tablet | [Aprovado / Ajustes necessários] | [preencher] |
| Celular | [Aprovado / Ajustes necessários] | [preencher] |

---

## 6. Acessibilidade

Registre os recursos de acessibilidade presentes e os testes realizados.

| Recurso | Onde aparece / como funciona | Verificado? |
|---|---|---|
| Textos alternativos em imagens (\`alt\`) | Descrevem imagens para pessoas que utilizam leitores de tela. | [ ] |
| Associação entre rótulos e campos (\`label\`) | Ajuda a identificar a finalidade dos campos dos formulários. | [ ] |
| Link para pular ao conteúdo principal | Permite que a navegação por teclado ignore partes repetitivas da página. | [ ] |
| Indicação visual de foco | Ajuda a identificar o elemento selecionado durante a navegação por teclado. | [ ] |
| Uso de elementos semânticos | Organiza o conteúdo com elementos como \`header\`, \`nav\`, \`main\` e \`footer\`. | [ ] |

### Testes adicionais

- [ ] Navegar pelas páginas utilizando somente o teclado.
- [ ] Verificar se os links e botões apresentam foco visível.
- [ ] Conferir se as imagens relevantes possuem textos alternativos adequados.
- [ ] Conferir se os campos dos formulários possuem rótulos associados.
- [ ] Verificar contraste e legibilidade dos textos.

---

## 7. Validação do HTML

Use o validador oficial do W3C:

**Validador:** https://validator.w3.org/

Valide os arquivos HTML do projeto. Se possível, faça a validação de cada página separadamente.

### 7.1 Registro das validações

| Arquivo HTML | Data | Erros | Avisos | Resultado |
|---|---|---:|---:|---|
| \`index.html\` | [data] | [nº] | [nº] | [Pendente] |
| \`paginas/sobre o projeto.html\` | [data] | [nº] | [nº] | [Pendente] |
| \`paginas/adocao.html\` | [data] | [nº] | [nº] | [Pendente] |
| \`paginas/doacao.html\` | [data] | [nº] | [nº] | [Pendente] |
| \`paginas/cadastro animal.html\` | [data] | [nº] | [nº] | [Pendente] |
| \`paginas/cadastro.html\` | [data] | [nº] | [nº] | [Pendente] |
| \`paginas/contato.html\` | [data] | [nº] | [nº] | [Pendente] |
| \`paginas/fundo.html\` | [data] | [nº] | [nº] | [Pendente] |

### 7.2 Problemas encontrados e correções

Para cada problema encontrado, registre:

- **Arquivo:** [nome do arquivo]
- **Mensagem do validador:** [copiar a mensagem]
- **Causa identificada:** [explicar]
- **Correção realizada:** [explicar]
- **Situação:** [Pendente / Corrigido]

### 7.3 Evidências

Adicione nesta seção os links ou imagens dos resultados da validação.

- Evidência da validação HTML: [adicionar]
- Observações: [preencher]

---

## 8. Validação do CSS

Use o validador oficial do W3C:

**Validador:** https://jigsaw.w3.org/css-validator/

Valide as folhas de estilo utilizadas pelo projeto.

### 8.1 Registro das validações

| Arquivo CSS | Data | Erros | Avisos | Resultado |
|---|---|---:|---:|---|
| \`css/style.css\` | [data] | [nº] | [nº] | [Pendente] |
| \`css/home.css\` | [data] | [nº] | [nº] | [Pendente] |
| Demais arquivos CSS | [data] | [nº] | [nº] | [Pendente] |

### 8.2 Problemas encontrados e correções

- **Arquivo:** [nome do arquivo]
- **Mensagem do validador:** [copiar a mensagem]
- **Causa identificada:** [explicar]
- **Correção realizada:** [explicar]
- **Situação:** [Pendente / Corrigido]

### 8.3 Evidências

- Evidência da validação CSS: [adicionar]
- Observações: [preencher]

---

## 9. Organização dos arquivos

A organização atual do repositório está dividida em diretórios com finalidades específicas:

| Diretório / arquivo | Finalidade |
|---|---|
| \`index.html\` | Página inicial. |
| \`css/\` | Folhas de estilo do projeto. |
| \`js/\` | Scripts JavaScript. |
| \`paginas/\` | Demais páginas HTML. |
| \`imagens/\` | Imagens utilizadas no site. |
| \`backend/\` | Planejamento futuro da API. |
| \`database/\` | Documentação e planejamento do banco de dados. |
| \`docs/\` | Documentação técnica e acadêmica do projeto. |

---

## 10. Roteiro de apresentação

Use este roteiro como base para explicar o projeto com suas próprias palavras.

### 10.1 Apresentação inicial

"Nosso projeto se chama COMPET e é uma plataforma web voltada à adoção responsável e à conscientização sobre o cuidado com os animais. A ideia é aproximar pessoas interessadas em adotar, pessoas que desejam divulgar animais e quem quer apoiar a causa animal."

### 10.2 Objetivo

"O objetivo é facilitar o acesso a informações sobre adoção e cuidado animal, reunindo diferentes páginas e funcionalidades em um único site."

### 10.3 Desenvolvimento

"Para desenvolver o projeto, utilizamos HTML5 na estruturação das páginas, CSS3 na parte visual e JavaScript para implementar interações. Também trabalhamos com recursos de responsividade e acessibilidade para melhorar a experiência de navegação."

### 10.4 Demonstração

Durante a demonstração, mostre:

1. A página inicial e a proposta visual;
2. A navegação entre as páginas;
3. A área de adoção e os recursos de pesquisa ou filtro;
4. Os formulários;
5. As interações implementadas com JavaScript;
6. A adaptação do site a diferentes tamanhos de tela.

### 10.5 Encerramento

"O COMPET ainda pode evoluir. Entre as possibilidades futuras estão a criação de um back-end e a integração com um banco de dados, para permitir o armazenamento centralizado e a sincronização das informações. Nesta etapa, o foco está na estrutura, no visual e nas funcionalidades do front-end."

> Ajuste o roteiro ao estado real do projeto no dia da apresentação. Não demonstre recursos que ainda não estejam funcionando.

---

## 11. Próximas etapas

Use esta lista para acompanhar o que falta concluir.

- [ ] Revisar todas as páginas e seus links.
- [ ] Conferir o funcionamento dos formulários.
- [ ] Testar pesquisa, filtros e favoritos.
- [ ] Testar a responsividade em computador, tablet e celular.
- [ ] Realizar testes de acessibilidade.
- [ ] Integrar o Bootstrap em uma parte relevante do projeto, conforme o manifesto.
- [ ] Validar todas as páginas HTML no W3C.
- [ ] Validar todas as folhas CSS no W3C.
- [ ] Corrigir os erros encontrados e registrar os resultados.
- [ ] Adicionar capturas de tela do projeto e das validações.
- [ ] Revisar o roteiro de apresentação.

---

## 12. Histórico de alterações deste documento

| Data | Alteração | Responsável |
|---|---|---|
| [data] | Criação da documentação inicial. | [nome] |
| [data] | [descrever atualização] | [nome] |
