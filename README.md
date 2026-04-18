# Biblioteca Pessoal

Uma aplicação web para gerenciamento de uma biblioteca pessoal, permitindo adicionar, listar e visualizar detalhes de obras (livros, revistas, etc.).

## Tecnologias Utilizadas

### Frontend
- **React** (v19.2.4) - Biblioteca JavaScript para interfaces de usuário
- **Vite** - Ferramenta de build e desenvolvimento rápido
- **React Router DOM** - Roteamento para aplicações React
- **ESLint** - Linting para código JavaScript/React

### Backend
- **Spring Boot** (v3.5.12) - Framework Java para aplicações web
- **Spring Data JPA** - Persistência de dados
- **MySQL** - Banco de dados relacional
- **Maven** - Gerenciamento de dependências e build

## Estrutura do Projeto

```
biblioteca-pessoal/
├── public/                 # Arquivos estáticos do frontend
├── src/                    # Código fonte do frontend
│   ├── components/         # Componentes React
│   │   ├── Dashboard.jsx
│   │   ├── FormObra.jsx
│   │   ├── ListaObras.jsx
│   ├── context/            # Context API do React
│   │   └── ObraContext.jsx
│   ├── pages/              # Páginas da aplicação
│   │   ├── Home.jsx
│   │   └── DetalheObra.jsx
│   └── assets/             # Recursos estáticos
├── backend/                # Código fonte do backend
│   ├── src/main/java/com/projeto/backend/
│   │   ├── BackendApplication.java
│   │   ├── controller/ObraController.java
│   │   └── model/Obra.java
│   └── src/main/resources/
│       ├── application.properties
│       └── application-dev.properties
├── banco/                  # Scripts do banco de dados
│   └── DDL.sql
└── package.json            # Dependências do frontend
```

## Pré-requisitos

- **Node.js** (versão 18 ou superior)
- **Java** (JDK 17)
- **Maven** (para build do backend)
- **MySQL** (banco de dados)

## Configuração e Execução

### 1. Configurar o Banco de Dados

1. Instale e configure o MySQL
2. Execute o script `banco/DDL.sql` para criar as tabelas necessárias
3. Configure as credenciais do banco no arquivo `backend/src/main/resources/application.properties`

### 2. Executar o Backend

1. Navegue até a pasta `backend`:
   ```bash
   cd backend
   ```

2. Execute a aplicação Spring Boot:
   ```bash
   ./mvnw spring-boot:run
   ```
   Ou no Windows:
   ```cmd
   mvnw.cmd spring-boot:run
   ```

O backend estará disponível em `http://localhost:8080`

### 3. Executar o Frontend

1. Na raiz do projeto, instale as dependências:
   ```bash
   npm install
   ```

2. Execute o servidor de desenvolvimento:
   ```bash
   npm run dev
   ```

O frontend estará disponível em `http://localhost:5173`

## Scripts Disponíveis

### Frontend
- `npm run dev` - Inicia o servidor de desenvolvimento
- `npm run build` - Gera build de produção
- `npm run preview` - Visualiza o build de produção
- `npm run lint` - Executa o linter

### Backend
- `./mvnw spring-boot:run` - Executa a aplicação Spring Boot
- `./mvnw test` - Executa os testes
- `./mvnw clean package` - Gera o JAR executável

## Funcionalidades

- **Dashboard**: Visão geral da biblioteca
- **Adicionar Obra**: Formulário para cadastrar novas obras
- **Listar Obras**: Visualizar todas as obras cadastradas
- **Detalhes da Obra**: Informações completas sobre uma obra específica

## Desenvolvimento

Para contribuir com o projeto:

1. Faça um fork do repositório
2. Crie uma branch para sua feature (`git checkout -b feature/nova-feature`)
3. Commit suas mudanças (`git commit -am 'Adiciona nova feature'`)
4. Push para a branch (`git push origin feature/nova-feature`)
5. Abra um Pull Request

## Licença

Este projeto está sob a licença MIT.
