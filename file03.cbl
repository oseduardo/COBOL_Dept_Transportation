        IDENTIFICATION DIVISION.
        PROGRAM-ID. TESTPROG.
        
        ENVIRONMENT DIVISION.
        
        DATA DIVISION.
        WORKING-STORAGE SECTION.
        01 W-CONSTANTS.
          05 W-CONSTANTS-FILE PIC X(5) VALUE 'FNAME'.
          
        01 PATHNAME.
          05 DIRNAME PIC X(20) VALUE 'BASEPATH.'.
          05 FILENAME PIC X(10).
          05 FNAME-LEN PIC 9(4).
          
        01 W-RECORD.
          05 A PIC X(16).
          05 B PIC 9(4).
          05 C PIC X(64). 

        PROCEDURE DIVISION.
        INIT SECTION.
        
        EXEC CICS
          WEB READ FORMFIELD(W-CONSTANTS-FILE)
          VALUE(FILENAME) VALUELENGTH(FNAME-LEN)
        END-EXEC.

        CALL NORMALIZE USING PATHNAME.
        
        EXEC CICS
          READ FILE(PATHNAME)
          INTO(W-RECOR)
          RIDFLD(ACCTNO)
          UPDATE
        END-EXEC.