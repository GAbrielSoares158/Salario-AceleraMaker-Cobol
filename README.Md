# 💼 Projeto 3 — Cálculo de Salário Final

> Projeto desenvolvido no AceleraMaker COBOL.
> Programa COBOL que calcula o salário final de um funcionário com base no salário base e no tempo de empresa, utilizando parágrafos organizados e `PERFORM` para estruturar a lógica de negócio.

---

## 👨‍💻 Autor

**Gabriel Soares**  
AceleraMaker COBOL

---

## 📐 Regras de Negócio

O bônus é calculado com base no tempo de empresa do funcionário:

| Tempo de Empresa | Percentual de Bônus |
|------------------|---------------------|
| Até 1 ano        | 5%                  |
| De 2 a 5 anos    | 10%                 |
| Acima de 5 anos  | 15%                 |

---

## 🏗️ Estrutura do Programa

O programa é dividido em parágrafos independentes, chamados via `PERFORM`:

```
MAIN-PROCEDURE
├── MOSTRA-MENU          → Exibe o menu principal
├── RECEBE-ESCOLHA       → Lê a opção do usuário
└── TRATA-ESCOLHA
    ├── COLETA-DADOS     → Coleta nome, salário e tempo de empresa
    ├── VERIFICA-DADOS   → Valida os dados informados
    ├── CALCULA-ADICIONAL → Aplica a regra de bônus
    ├── CALCULA-TOTAL    → Soma salário base + bônus
    └── MOSTRA-RELATORIO → Exibe o resultado formatado
```

---

## 🗂️ Arquivos

```
projeto3-cobol/
├── salario.cbl    → Código-fonte COBOL
├── salario.jcl    → JCL para submissão no TK4-
└── README.md      → Documentação do projeto
```

---

## ▶️ Como Executar

### Pré-requisito

Ter o **TK4-** (emulador de mainframe IBM S/360) instalado e em execução.

> TK4- é uma versão pré-configurada do Hercules com MVS 3.8j, utilizada no AceleraMaker COBOL.

### Submeter o JCL

Compile e execute o programa submetendo um job JCL no TK4-:

```jcl
//SALARIO  JOB (COBOL),'GABRIEL SOARES',CLASS=A,MSGCLASS=A
//COBUCG   EXEC COBUCG
//COB.SYSIN DD *
< código-fonte COBOL aqui >
/*
//GO.SYSOUT DD SYSOUT=*
//
```

---

## 🖥️ Exemplo de Uso

```
---------------------------
      MENU PRINCIPAL
---------------------------
1 - CALCULAR SALARIO
2 - SAIR
---------------------------
ESCOLHA UMA OPCAO: 1

---------------------------
  SALARIO FINAL - CALCULO
---------------------------

INFORME O NOME DO FUNCIONARIO: Gabriel
INFORME O SALARIO BASE: 1621
INFORME O TEMPO DE EMPRESA (ANOS): 7

---------------------------
      RESULTADO FINAL
---------------------------
FUNCIONARIO  : MILENA
SALARIO BASE : R$    1.621,00
BONUS        : R$     243,15
SALARIO FINAL: R$    1.864,15
---------------------------
```

> **Explicação:** Salário de R$ 1.621,00 com 7 anos de empresa → bônus de 15% = R$ 243,15 → total de R$  1.864,15.

---

## ✅ Validações Implementadas

- Salário base deve ser maior que zero
- Tempo de empresa não pode ser negativo
- Opção do menu deve ser 1 ou 2

---

## 📚 Conceitos COBOL Aplicados

| Conceito | Descrição |
|----------|-----------|
| 4 divisões | `IDENTIFICATION`, `ENVIRONMENT`, `DATA`, `PROCEDURE` |
| `PIC` | Declaração e tipagem de variáveis |
| `PERFORM` | Chamada e reutilização de parágrafos |
| `PERFORM UNTIL` | Loop do menu principal |
| `ACCEPT` / `DISPLAY` | Entrada e saída de dados |
| `IF / ELSE` | Lógica condicional das regras de negócio |
| `COMPUTE` | Cálculos aritméticos |
| `PIC Z(7).99` | Formatação numérica na exibição |
| Validação de dados | Verificação de entradas inválidas |

---

## 📝 Código-Fonte

```cobol
IDENTIFICATION DIVISION.
PROGRAM-ID. FOLHA-PAGAMENTO.
AUTHOR. GABRIEL SOARES.

ENVIRONMENT DIVISION.

DATA DIVISION.
WORKING-STORAGE SECTION.
01 WS-FUNC-NOME       PIC X(30).
01 WS-SAL-BRUTO       PIC 9(7)V99.
01 WS-ANOS-CASA       PIC 9(2).
01 WS-ADICIONAL       PIC 9(7)V99.
01 WS-SAL-LIQUIDO     PIC 9(7)V99.
01 WS-VALOR-FORMATADO PIC Z(7).99.
01 WS-ESCOLHA         PIC 9(1).
01 WS-FLAG-ERRO       PIC 9(1).

PROCEDURE DIVISION.
MAIN-PROCEDURE.
    PERFORM UNTIL WS-ESCOLHA = 2
         PERFORM MOSTRA-MENU
         PERFORM RECEBE-ESCOLHA
         PERFORM TRATA-ESCOLHA
    END-PERFORM
    STOP RUN.

MOSTRA-MENU.
    DISPLAY "---------------------------".
    DISPLAY " MENU PRINCIPAL ".
    DISPLAY "---------------------------".
    DISPLAY "1 - CALCULAR SALARIO ".
    DISPLAY "2 - SAIR".
    DISPLAY "---------------------------".

RECEBE-ESCOLHA.
    DISPLAY "ESCOLHA UMA OPCAO: ".
    ACCEPT WS-ESCOLHA.

TRATA-ESCOLHA.
    IF WS-ESCOLHA = 1
        PERFORM COLETA-DADOS
        PERFORM VERIFICA-DADOS
        PERFORM CALCULA-ADICIONAL
        PERFORM CALCULA-TOTAL
        PERFORM MOSTRA-RELATORIO
    ELSE
       IF WS-ESCOLHA = 2
           DISPLAY" "
           DISPLAY "ENCERRANDO O PROGRAMA..."
           DISPLAY "ATE LOGO,  " WS-FUNC-NOME "!"
       ELSE
           DISPLAY "OPCAO INVALIDA! DIGITE 1 OU 2."
       END-IF
    END-IF.

COLETA-DADOS.
    DISPLAY "---------------------------".
    DISPLAY " SALARIO FINAL - CALCULO  ".
    DISPLAY "---------------------------".
    DISPLAY " ".
    DISPLAY "INFORME O NOME DO FUNCIONARIO: ".
    ACCEPT WS-FUNC-NOME.
    DISPLAY "INFORME O SALARIO BASE: ".
    ACCEPT WS-SAL-BRUTO.
    DISPLAY "INFORME O TEMPO DE EMPRESA (ANOS): ".
    ACCEPT WS-ANOS-CASA.

VERIFICA-DADOS.
    IF WS-SAL-BRUTO <= 0
         DISPLAY "ERRO: SALARIO DEVE SER MAIOR QUE ZERO!"
         STOP RUN
    END-IF.
    IF WS-ANOS-CASA < 0
        DISPLAY "ERRO: AJUSTE O TEMPO, NAO PODE SER NEGATIVO."
        STOP RUN
    END-IF.

CALCULA-ADICIONAL.
    IF WS-ANOS-CASA <= 1
        COMPUTE WS-ADICIONAL = WS-SAL-BRUTO * 0.05
    ELSE
        IF WS-ANOS-CASA <= 5
            COMPUTE WS-ADICIONAL = WS-SAL-BRUTO * 0.10
        ELSE
            COMPUTE WS-ADICIONAL = WS-SAL-BRUTO * 0.15
        END-IF
    END-IF.

CALCULA-TOTAL.
    COMPUTE WS-SAL-LIQUIDO = WS-SAL-BRUTO + WS-ADICIONAL.

MOSTRA-RELATORIO.
    DISPLAY " ".
    DISPLAY "---------------------------".
    DISPLAY "      RESULTADO FINAL      ".
    DISPLAY "---------------------------".
    DISPLAY "FUNCIONARIO  : " WS-FUNC-NOME.
    MOVE WS-SAL-BRUTO TO WS-VALOR-FORMATADO.
    DISPLAY "SALARIO BASE : R$ " WS-VALOR-FORMATADO.
    MOVE WS-ADICIONAL TO WS-VALOR-FORMATADO.
    DISPLAY "BONUS        : R$ " WS-VALOR-FORMATADO.
    MOVE WS-SAL-LIQUIDO TO WS-VALOR-FORMATADO.
    DISPLAY "SALARIO FINAL: R$ " WS-VALOR-FORMATADO.
    DISPLAY "---------------------------".
```

---

*Projeto desenvolvido para a AceleraMaker COBOL*
