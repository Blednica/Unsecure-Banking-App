       IDENTIFICATION DIVISION.
       PROGRAM-ID. BANKSYS.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 USER-NAME     PIC A(10).
       01 BALANCE       PIC 9(5) VALUE 1000.
       01 INPUT-AMOUNT  PIC 9(5).
       01 CHOICE        PIC 9.

       PROCEDURE DIVISION.
       MAIN-LOGIC.

           DISPLAY "ENTER USER NAME: ".
           ACCEPT USER-NAME.

           DISPLAY "WELCOME " USER-NAME.

           DISPLAY "1 = CHECK BALANCE".
           DISPLAY "2 = DEPOSIT".
           DISPLAY "3 = WITHDRAW".

           ACCEPT CHOICE.

           IF CHOICE = 1
               DISPLAY "BALANCE: " BALANCE
           ELSE
               IF CHOICE = 2
                   DISPLAY "ENTER AMOUNT: "
                   ACCEPT INPUT-AMOUNT
                   ADD INPUT-AMOUNT TO BALANCE
                   DISPLAY "NEW BALANCE: " BALANCE
               ELSE
                   IF CHOICE = 3
                       DISPLAY "ENTER AMOUNT: "
                       ACCEPT INPUT-AMOUNT
                       SUBTRACT INPUT-AMOUNT FROM BALANCE
                       DISPLAY "NEW BALANCE: " BALANCE
                   ELSE
                       DISPLAY "INVALID OPTION"
                   END-IF
               END-IF
           END-IF.

           STOP RUN.
