      * dynamic SQL here
        IDENTIFICATION DIVISION.
          PROGRAM-ID. sql01.
        DATA DIVISION.
        WORKING-STORAGE SECTION.
          01 sex PIC X(60).
            88 male VALUE 'M'.
            88 female VALUE 'F'.
          01 sql-where-1 PIC X(64) VALUE "SEX = 'M'".
          01 sql-where-2 PIC X(64) VALUE "SEX = 'F'".
        
          01 sql PIC X(128) VALUE "SELECT SUM(SALARY) FROM T".
          EXEC SQL DECLARE DT CURSOR FOR SEL  END-EXEC.
          EXEC SQL DECLARE SEL STATEMENT      END-EXEC.
        
        PROCEDURE DIVISION.
          00-MAIN.
            EXEC SQL WHENEVER SQLERROR GOTO 00-ERROR END-EXEC.
            PERFORM 00-input.
            PERFORM 00-query.
            PERFORM 00-results.
            GOBACK.
        
         00-input.
      *     user input   
            ACCEPT sex.
      *     whitelist check. Is it well-done?      
            EVALUATE TRUE
              WHEN male
                STRING sql " WHERE " sql-where-1 DELIMITED BY SIZE 
                INTO sql
              WHEN female
                STRING sql " WHERE " sql-where-2 DELIMITED BY SIZE 
                INTO sql
              WHEN OTHERS
                STRING sql " WHERE SEX = '" sex "'" DELIMITED BY SIZE 
                INTO sql
            END-EVALUATE.
        
         00-query.
      *    dynamic sql    
           EXEC SQL PREPARE SEL FROM :sql INTO :SQLDA END-EXEC.
           EXEC SQL OPEN DT  END-EXEC.
           EXEC SQL FETCH DT USING DESCRIPTOR :SQLDA END-EXEC.
           IF SQLCODE = NOT-FOUND 
             PERFORM 00-no-items
           ELSE
             PERFORM 00-fetch UNTIL SQLCODE IS NOT EQUAL TO ZERO
           END-IF.  
        
           EXEC SQL CLOSE DT END-EXEC.
        
         00-fetch.
      *    ...
         00-no-items.
      *    ...            
        
         00-error.
           DISPLAY "ERROR!"
           GOBACK.
           
