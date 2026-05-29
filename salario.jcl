//SALARIO  JOB (COBOL),'GABRIEL SOARES',CLASS=A,MSGCLASS=A
//COBUCG   EXEC COBUCG
//COB.SYSIN DD *
       IDENTIFICATION DIVISION.
       PROGRAM-ID. FOLHA-PAGAMENTO.
       AUTHOR. GABRIEL.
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
/*
//GO.SYSOUT DD SYSOUT=*
//