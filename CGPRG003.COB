       IDENTIFICATION DIVISION.
      *=======================*
       PROGRAM-ID.  CGPRG003.
       AUTHOR.    THIAGO ALVES E GUSTAVO GUILHERME.
       DATE-WRITTEN.  23/09/2025.
       INSTALLATION.  FATEC SAO CAETANO.
       DATE-COMPILED. 23/09/2025.
       SECURITY.      NIVEL BASICO
      *--------------------------------------------------------------*
       ENVIRONMENT DIVISION.
      *====================*
       CONFIGURATION SECTION.
      *---------------------*
       SPECIAL-NAMES.
           DECIMAL-POINT IS COMMA
           CURRENCY SIGN IS "R$ " WITH PICTURE SYMBOL "$"
           .
       INPUT-OUTPUT SECTION.
      *---------------------*
       FILE-CONTROL.
      *==> LOCAL PARA O SELECT DOS ARQUVOS

       DATA DIVISION.
      *=============*
       FILE SECTION.
      *------------*
      *==> LOCAL PARA A FD (DESCRICAO DOS ARQUIVOS)

       WORKING-STORAGE SECTION.
      *-----------------------*

      *-----> AREA AUXILIAR
       77  WS-FIM                 PIC X(01) VALUE "N".
       77  WS-CTEXIB              PIC 9(02).
       77  AS-N1                  PIC 9999V99.
       77  AS-N2                  PIC 9999V99.
       77  AS-MED                 PIC 9999V9999.
       77  WS-HIFFENS             PIC X(80) VALUE ALL "-".
       77  WS-N1                  PIC 99V99.
       77  WS-N2                  PIC 99V99.
       77  WS-MED                 PIC 99V9999.
      *-----> DADOS DE SAIDA VIA SYSOUT
       01  WS-REG-SYSOUT.
           05 FILLER              PIC X(02).
           05 WS-ALUNO            PIC A(30).
           05 WS-RA               PIC X(13).
           05 FILLER              PIC X(02).
           05 WS-NOTA1            PIC Z9,99.
           05 FILLER              PIC X(02).
           05 WS-NOTA2            PIC Z9,99.
           05 FILLER              PIC X(02).
           05 WS-MEDIA            PIC Z9,99.

       01  WS-CAB.
           05 FILLER              PIC X(04)  VALUE "NOME".
           05 FILLER              PIC X(26)  VALUE SPACE.
           05 FILLER              PIC X(02)  VALUE "RA".
           05 FILLER              PIC X(13)  VALUE SPACE.
           05 FILLER              PIC X(05)  VALUE "NOTA1".
           05 FILLER              PIC X(02)  VALUE SPACE.
           05 FILLER              PIC X(05)  VALUE "NOTA2".
           05 FILLER              PIC X(02)  VALUE SPACE.
           05 FILLER              PIC X(05)  VALUE "MEDIA".

       PROCEDURE DIVISION.
      *==================*
      *--------------------------------------------------------------*
      *    PROCESSO PRINCIPAL                                        *
      *--------------------------------------------------------------*

           PERFORM 010-INICIAR
           PERFORM 030-PROCESSAR UNTIL WS-FIM = 'S'
           PERFORM 050-TERMINAR
           STOP RUN
           .
      *--------------------------------------------------------------*
      *    PROCEDIMENTOS INICIAIS                                    *
      *--------------------------------------------------------------*
       010-INICIAR.
           DISPLAY "** PROGRAMA 3  **"

           MOVE  ZEROS  TO  WS-CTEXIB
           .
      *--------------------------------------------------------------*
      *    PROCESSAR DADOS RECEBIDOS DA SYSIN                        *
      *--------------------------------------------------------------*
       030-PROCESSAR.
           DISPLAY '** THIAGO E GUSTAVO**'
           DISPLAY WS-CAB
           DISPLAY WS-HIFFENS
           MOVE 'ZE GABARITO'      TO   WS-ALUNO
           MOVE '1680482322025'    TO   WS-RA
           MOVE  7,25              TO   WS-N1
           MOVE  9,00              TO   WS-N2
           COMPUTE WS-MED =  (WS-N1 * 2) + (WS-N2 * 3) / 5
           MOVE  WS-N1             TO  WS-NOTA1
           MOVE  WS-N2             TO  WS-NOTA2
           MOVE  WS-MED            TO  WS-MEDIA
           DISPLAY WS-REG-SYSOUT
           ADD   1               TO   WS-CTEXIB

           IF WS-MED >= 6
              DISPLAY "STATUS: APROVADO"
           ELSE
              DISPLAY "STATUS: REPROVADO"
           END-IF.

           MOVE 'S'              TO   WS-FIM
           .
           DISPLAY WS-HIFFENS.
      *--------------------------------------------------------------*
      *    PROCEDIMENTOS FINAIS                                      *
      *--------------------------------------------------------------*
       050-TERMINAR.

           DISPLAY '** FIM DA EXECUCAO**'

           DISPLAY "REGISTROS EXIBIDOS = " WS-CTEXIB
           DISPLAY "TERMINO NORMAL DO PROGRAMA CGPRG003"
           .
      *---------------> FIM DO PROGRAMA CGPRG003<------------------*
