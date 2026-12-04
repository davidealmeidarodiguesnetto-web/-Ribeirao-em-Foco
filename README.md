<div align="center">

# 📊 Ribeirão em Foco

### Dashboard desktop com indicadores de Ribeirão Preto (SP)

Um aplicativo em **Python + CustomTkinter** para explorar os números do município: população, economia, educação, saúde e muito mais, com dados rastreáveis, mapa offline e tema claro/escuro.

[![Python](https://img.shields.io/badge/Python-3.10+-3776AB?style=for-the-badge&logo=python&logoColor=white)](https://www.python.org)
[![CustomTkinter](https://img.shields.io/badge/CustomTkinter-5.2.2-2B2B2B?style=for-the-badge&logo=python&logoColor=white)](https://customtkinter.tomschimansky.com)
[![SQL Server](https://img.shields.io/badge/SQL_Server-Login-CC2927?style=for-the-badge)](https://learn.microsoft.com/sql/database-engine/configure-windows/sql-server-express-localdb)
[![IBGE](https://img.shields.io/badge/Dados-IBGE-0A7D3E?style=for-the-badge)](https://www.ibge.gov.br)

<img src="docs/interface_escura.png" alt="Dashboard Ribeirão em Foco no tema escuro" width="780">

</div>

---

## 📖 Sobre o projeto

O **Ribeirão em Foco** é um observatório da cidade em versão desktop. Ele reúne os indicadores do município de **Ribeirão Preto (código IBGE 3543402)** em telas organizadas por tema, cada número com **ano de referência, fonte, definição e limites de interpretação**.

A ideia é simples: transformar dados públicos espalhados em um painel claro, sem inventar números. Onde não existe uma base validada, o app diz isso, em vez de preencher com valores fictícios.

> ℹ️ É um painel **independente**, feito como projeto de estudo. Não é um produto oficial da Prefeitura.

---

## ✨ Funcionalidades

### 📈 Painel de indicadores
- **13 telas:** visão geral, território, população, educação, saúde, economia, mobilidade, ambiente, água e energia, infraestrutura, segurança, explorador de dados e fontes e método.
- **61 indicadores cadastrados**, sendo **55 com valores** e **262 observações** históricas. Os demais abrem a fonte oficial, sem número inventado.
- **Ficha de cada indicador:** valor completo, unidade, série histórica, definição, fonte, data de consulta e limites de interpretação.
- **Gráficos nativos** com valor exato ao passar o mouse.
- **Mapa offline** do limite municipal (IBGE), com zoom, arraste e restauração.
- **Busca** que ignora acentos (`Ctrl + K`), filtros por tema e disponibilidade, e tabela ordenável.
- **Tema claro e escuro.**

### 📤 Exportação e atualização
- Exporta a seleção atual ou o histórico de um indicador em **CSV** (separador `;`, vírgula decimal, UTF-8 com BOM para abrir direto no Excel).
- Exporta a base inteira em **JSON**.
- **Atualização opcional pelo IBGE** em segundo plano, com timeout, validação da cidade, cache local e preservação dos valores antigos se a consulta falhar.

### 🔐 Acesso e contas
- **Tela de login** que valida o usuário no **SQL Server** antes de abrir o painel.
- **Cadastro de usuários** com nível de acesso.
- **Recuperação de senha por e-mail**, com código de 6 dígitos enviado por SMTP (configurado por variáveis de ambiente, sem credenciais no código).
- **Identidade visual configurável** (nome, cores e logo) pelo arquivo `rp_dashboard/config/personalizacoes.json`.

---

## 🖼️ Telas

<div align="center">
<table>
<tr>
<td align="center"><b>Tema escuro</b><br><img src="docs/interface_escura.png" width="420"></td>
<td align="center"><b>Tema claro</b><br><img src="docs/interface_clara.png" width="420"></td>
</tr>
</table>
</div>

---

## 🛠️ Tecnologias

| Área | Tecnologias |
|------|-------------|
| Linguagem e interface | Python, CustomTkinter, Tkinter, Pillow |
| Dados | JSON, CSV, GeoJSON, API de indicadores do IBGE |
| Banco de dados | SQL Server (`pyodbc`) para usuários e recuperação de senha |
| E-mail | `smtplib` (SMTP configurável) |
| Qualidade | Testes automatizados com `unittest` |

---

## 📂 Estrutura do projeto

```
ribeirao_em_foco/
├── main.py                  # Ponto de entrada: login e abertura do painel
├── requirements.txt
├── iniciar_windows.bat      # Cria a .venv, instala dependências e abre o app
├── iniciar_linux_mac.sh
├── data/
│   ├── municipio.json       # Base local de indicadores e textos
│   ├── indicadores.csv      # Catálogo tabular, com fontes
│   └── limite_municipal.geojson
├── rp_dashboard/
│   ├── app.py               # Telas, navegação e ações do painel
│   ├── data.py              # Validação, consulta ao IBGE, cache e exportação
│   ├── widgets.py           # Gráficos e mapa
│   ├── login.py             # Tela de login
│   ├── Cadastro.py          # Cadastro de usuários
│   ├── recupera.py          # Recuperação de senha por e-mail
│   ├── bd/conexao.py        # Conexão com o SQL Server
│   ├── componentes/         # Sidebar, configurações e verificações
│   └── config/              # Configuração e personalização visual
├── tests/test_data.py       # Testes automatizados
└── docs/                    # Catálogo de dados, notas técnicas e capturas de tela
```

---

## ⚙️ Como instalar e executar

### Pré-requisitos
- **Python 3.10+** com **Tcl/Tk** (no Windows, marque "Add Python to PATH")
- **SQL Server** (por exemplo, SQL Server Express) e o **Microsoft ODBC Driver 17 for SQL Server**
- Uma sessão gráfica (o app abre uma janela)

### Passo a passo (Windows)

```powershell
# 1. Clone o repositório
git clone https://github.com/davidealmeidarodiguesnetto-web/Ribeirao-em-Foco.git
cd Ribeirao-em-Foco

# 2. Crie o ambiente virtual e instale as dependências (inclui o pyodbc)
py -3 -m venv .venv
.venv\Scripts\python.exe -m pip install -r requirements.txt

# 3. Execute
.venv\Scripts\python.exe main.py
```

Ou dê dois cliques em `iniciar_windows.bat`, que cria o ambiente virtual e instala as dependências do `requirements.txt` na primeira execução.

### Linux e macOS
```bash
bash iniciar_linux_mac.sh
```

### 🗄️ Configurando o banco de dados
O login e o cadastro usam uma tabela `USUARIOS` no SQL Server. A conexão fica em `rp_dashboard/bd/conexao.py`:

```python
self.servidor = r"SEU-PC\SQLEXPRESS"   # altere para a sua instância
self.banco = "SEU-BANCO"               # altere para o seu banco
```

A autenticação é pelo Windows (`Trusted_Connection`). O código usa as colunas `ID`, `NOME`, `SOBRENOME`, `CPF`, `CNPJ`, `FUNCAO`, `NIVEL`, `EMAIL`, `SENHA` e `RECUPERA`.

`[PREENCHER: adicione aqui o script SQL (CREATE TABLE) da tabela USUARIOS]`

### ✉️ Recuperação de senha (opcional)
Defina as variáveis de ambiente do seu provedor de e-mail antes de abrir o app:

```powershell
setx ERP_SMTP_HOST "smtp.seuprovedor.com"
setx ERP_SMTP_PORTA "587"
setx ERP_SMTP_USUARIO "seu-email@exemplo.com"
setx ERP_SMTP_SENHA "sua-senha-de-app"
```

> ⚠️ Nunca coloque senhas ou credenciais direto no código nem envie arquivos `.env` para o GitHub.

---

## 🩺 Erros frequentes

| Erro na tela | Causa | Como resolver |
|--------------|-------|---------------|
| `ModuleNotFoundError: No module named 'pyodbc'` | O pacote que conecta ao SQL Server não está instalado no ambiente do projeto | Na pasta do projeto, rode `.venv\Scripts\python.exe -m pip install pyodbc` (ou `-m pip install -r requirements.txt`) e abra o app de novo |
| `ModuleNotFoundError: No module named 'customtkinter'` | As dependências não foram instaladas no mesmo Python que abre o app | Rode `.venv\Scripts\python.exe -m pip install -r requirements.txt` |
| `No module named 'tkinter'` | O Python foi instalado sem o Tcl/Tk | Rode o instalador do Python, escolha **Modify** e marque **tcl/tk and IDLE** |
| `Data source name not found and no default driver specified` | O **ODBC Driver 17 for SQL Server** não está instalado | Baixe e instale o driver no site da Microsoft e abra o app de novo |
| `Could not open a connection to SQL Server` / `login timeout` | O nome do servidor em `bd/conexao.py` não é o do seu computador, ou o SQL Server está parado | Confira o nome da instância no SSMS, ajuste `self.servidor` e verifique se o serviço do SQL Server está em execução |
| `Cannot open database ... requested by the login` | O banco configurado em `self.banco` não existe | Crie o banco no SSMS ou altere o nome em `bd/conexao.py` |
| `Invalid object name 'USUARIOS'` | A tabela de usuários ainda não foi criada no banco | Crie a tabela `USUARIOS` (veja a seção do banco de dados acima) |
| `SMTP não configurado` | As variáveis de e-mail da recuperação de senha não foram definidas | Defina `ERP_SMTP_HOST`, `ERP_SMTP_USUARIO` e `ERP_SMTP_SENHA` e reabra o app |
| Aviso "Logo não encontrada" | O arquivo `img/logo.png` não está na pasta | Coloque o seu logo em `img/logo.png` ou ajuste o caminho em `personalizacoes.json` |
| exeplo: se o caminho da sua pasta do projeto for "C:\Users\Meu Computador\Downloads\Proj-Ribeiraoemfoco\PROJ-FINAL (1)\PROJ-FINAL\Ribeirao_Em_Foco_CustomTkinter\ribeirao_em_foco" |
| use então o comando ( cd "C:\Users\Meu Computador\Downloads\Proj-Ribeiraoemfoco\PROJ-FINAL (1)\PROJ-FINAL\Ribeirao_Em_Foco_CustomTkinter\ribeirao_em_foco" ) |
| e em seguida use ( .venv\Scripts\python.exe -m pip install pyodbc ) que isso provavelmente vai consertar |

> 💡 Depois de instalar qualquer pacote ou mudar variáveis de ambiente, **feche e abra o app de novo** (e o terminal, no caso do `setx`).

---

## 🧪 Testes

```bash
python -m unittest discover -s tests -v
```

São **10 testes** que cobrem consistência dos dados, conversão de valores monetários, busca, exportação CSV, histórico, gravação do cache e falhas da API.

---

## 📚 Documentação

- [`docs/CATALOGO_DE_DADOS.md`](docs/CATALOGO_DE_DADOS.md): indicadores, definições, limitações e fontes
- [`docs/NOTAS_TECNICAS.md`](docs/NOTAS_TECNICAS.md): arquitetura, atualização pelo IBGE e como adicionar indicadores

---

## ⚠️ Limitações conhecidas

- A base cobre **estatísticas do município**, não bairros, ruas ou equipamentos individuais.
- O mapa mostra só o limite municipal simplificado, sem finalidade cadastral.
- Itens como segurança pública e consumo de energia aparecem como **sem base numérica validada**, em vez de números inventados.
- O sistema de contas é **didático**: não use em produção sem reforçar a segurança (veja o roadmap).

---

## 🗺️ Roadmap

- [ ] Guardar senhas com hash seguro (PBKDF2 ou bcrypt) em vez de texto simples
- [ ] Script SQL de criação do banco incluído no repositório
- [x] Incluir `pyodbc` no `requirements.txt`
- [ ] Indicadores por bairro, com base geográfica validada
- [ ] Empacotar em um instalador `.exe`
- [ ] `[PREENCHER: outras ideias]`

---

## 👨‍💻 Autor

**Davi Netto**
[![LinkedIn](https://img.shields.io/badge/LinkedIn-0A66C2?style=flat-square)](https://www.linkedin.com/in/davi-de-almeida-rodigues-netto-9a9968323/)
[![GitHub](https://img.shields.io/badge/GitHub-181717?style=flat-square&logo=github&logoColor=white)](https://github.com/davidealmeidarodiguesnetto-web)
