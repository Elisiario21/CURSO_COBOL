******************************************************************
      * IDENTIFICATION DIVISION
      ******************************************************************
       IDENTIFICATION DIVISION.
       PROGRAM-ID. OLACOBOL.
       AUTHOR. Gemini.

      ******************************************************************
      * DATA DIVISION
      ******************************************************************
       DATA DIVISION.
       WORKING-STORAGE SECTION.
      *-- Variaveis de entrada para a formula
       01 WS-VARIAVEIS-ENTRADA.
           05 WS-M           PIC 9(09)V99 VALUE 15000.00. *> Montante Final
           05 WS-C           PIC 9(09)V99 VALUE 10000.00. *> Capital Inicial
           05 WS-N           PIC 9(03)    VALUE 12.       *> Numero de Periodos (meses)

      *-- Variavel para armazenar o resultado (taxa de juros 'i')
       01 WS-I               PIC S9(1)V9(8) VALUE ZERO. *> S para sinal, 8 casas decimais

      *-- Variavel para formatar a saida em percentual
       01 WS-I-DISPLAY       PIC Z(3).99.

      ******************************************************************
      * PROCEDURE DIVISION
      ******************************************************************
       PROCEDURE DIVISION.
       INICIO-PROGRAMA.

           DISPLAY "============================================="
           DISPLAY "  CALCULO DE TAXA DE JUROS COMPOSTOS (i) "
           DISPLAY "============================================="
           DISPLAY "Montante (M)....: " WS-M
           DISPLAY "Capital (C)......: " WS-C
           DISPLAY "Periodos (n).....: " WS-N
           DISPLAY "---------------------------------------------".

      *-- Formula: i = (M / C) ** (1 / n) - 1
      *-- O simbolo ** em COBOL representa a exponenciacao (^).
           COMPUTE WS-I = (WS-M / WS-C) ** (1 / WS-N) - 1.

      *-- Exibindo o resultado
           DISPLAY "Taxa (i) calculada (decimal): " WS-I.

      *-- Para exibir como percentual
           COMPUTE WS-I-DISPLAY = WS-I * 100.
           DISPLAY "Taxa (i) calculada (percentual): " WS-I-DISPLAY "%".

           DISPLAY "============================================="
           STOP RUN.
