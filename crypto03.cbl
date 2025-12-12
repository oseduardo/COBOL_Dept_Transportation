        PROGRAM-ID. crypto03.
      * what crypto issue(s) could happen in this program? how to fix'em?
        DATA DIVISION.
        WORKING-STORAGE SECTION.
        77 HASH-ALGO PIC X(8) VALUE 'MD5     '.
        77 HASH-MODE PIC X(8) VALUE 'ONLY    '.
        01 RULE-ARRAY-S PIC X(16).
      * ...rest of arguments for CSNBOWH
      
        PROCEDURE DIVISION.
        MAIN.
        STRING HASH-ALGO HASH-MODE INTO RULE-ARRAY-S.
      * CSNBOWH: generate one-way hash on text specified in TEXT-S   
      * See https://www-01.ibm.com/support/knowledgecenter/linuxonibm/com.ibm.linux.z.wskc.doc/wskc_r_owh.html      
        CALL 'CSNBOWH'
        USING RETURN-CODE-S REASON-CODE-S
              EXIT-DATA-LENGTH-S EXIT-DATA-S
              RULE-ARRAY-COUNT-S RULE-ARRAY-S
              TEXT-LENTGH-S TEXT-S
              CHAIN-VECTOR-LEN-S CHAIN-VECTOR-S
              HASH-LEN-S HASH-S.