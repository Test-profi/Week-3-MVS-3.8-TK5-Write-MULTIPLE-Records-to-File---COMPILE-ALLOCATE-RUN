      * THIS COBOL PROGRAM WRITES MULIPLE RECORDS TO A FILE
       IDENTIFICATION DIVISION. 
       PROGRAM-ID. 'PROGRAM2'.
       ENVIRONMENT DIVISION. 
       CONFIGURATION SECTION. 
       SOURCE-COMPUTER. IBM-360.
       OBJECT-COMPUTER. IBM-360.
       SPECIAL-NAMES. 
           CONSOLE IS CNSL.
       INPUT-OUTPUT SECTION. 
       FILE-CONTROL.
           SELECT OUTFIL ASSIGN TO UT-S-DD1.
       DATA DIVISION. 
       FILE SECTION. 
       FD  OUTFIL
           BLOCK CONTAINS 88 RECORDS
           RECORD CONTAINS 88 CHARACTERS
           DATA RECORD IS RECORD-AREA.
       01  RECORD-AREA.
           03 RECORD-ID        PIC X(02).
           03 ACCOUNT-NUM      PIC 9(10).
           03 FIRST-NAME       PIC X(25).
           03 LAST-NAME        PIC X(25).
           03 ACCT-BALANCE     PIC S9(15)V99.
           03 PACKED-BAL       PIC S9(15)V99 COMP-3.
       WORKING-STORAGE SECTION. 
       77  RECORD-COUNT        PIC 9(2) VALUE 0.
       77  LOOP-COUNTER        PIC 9(2) VALUE 0.
       PROCEDURE DIVISION.
      ******************************************************
      * THE MAIN PARAGRAPH PERFORMS ALL OTHERS AND IS THE  *
      * START OF THE PROGRAM LOGIC.                        *
      ******************************************************
       0000-MAIN.
           PERFORM 0100-INITIALIZE
              THRU 0100-INITIALIZE-END.
           PERFORM 0200-PROCESS
              THRU 0200-PROCESS-END.
           PERFORM 9999-CLOSE-OUT
              THRU 9999-CLOSE-OUT-END.
           DISPLAY 'RECORD WRITTEN : ' RECORD-COUNT.
           STOP RUN.
       0100-INITIALIZE.
           OPEN OUTPUT OUTFIL.
       0100-INITIALIZE-END.
       0200-PROCESS.
           MOVE 1 TO LOOP-COUNTER.
           PERFORM 0300-WRITE-RECORD.
           PERFORM 0300-WRITE-RECORD.
           PERFORM 0300-WRITE-RECORD.
           PERFORM 0300-WRITE-RECORD.
           PERFORM 0300-WRITE-RECORD.
       0200-PROCESS-END.
           EXIT.
       0300-WRITE-RECORD.
           MOVE 'AA' TO RECORD-ID.
           MOVE LOOP-COUNTER TO ACCOUNT-NUM.
           IF LOOP-COUNTER = 1
              MOVE 'JOE' TO FIRST-NAME
              MOVE 'JOHNSON' TO LAST-NAME
              MOVE +100.99 TO ACCT-BALANCE, PACKED-BAL
           ELSE IF LOOP-COUNTER = 2
              MOVE 'JANE' TO FIRST-NAME
              MOVE 'SMITH' TO LAST-NAME
              MOVE +250.50 TO ACCT-BALANCE, PACKED-BAL
           ELSE IF LOOP-COUNTER = 3
              MOVE 'JOHN' TO FIRST-NAME
              MOVE 'WILLIAMS' TO LAST-NAME
              MOVE +500.00 TO ACCT-BALANCE, PACKED-BAL
           ELSE IF LOOP-COUNTER = 4
              MOVE 'MARY' TO FIRST-NAME
              MOVE 'BROWN' TO LAST-NAME
              MOVE +1000.99 TO ACCT-BALANCE, PACKED-BAL
           ELSE IF LOOP-COUNTER = 5
              MOVE 'ROBERT' TO FIRST-NAME
              MOVE 'JONES' TO LAST-NAME
              MOVE +750.75 TO ACCT-BALANCE, PACKED-BAL.
           WRITE RECORD-AREA.
           ADD 1 TO RECORD-COUNT.
           ADD 1 TO LOOP-COUNTER.
       9999-CLOSE-OUT.
           CLOSE OUTFIL.
       9999-CLOSE-OUT-END.
