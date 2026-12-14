       IDENTIFICATION DIVISION.
       PROGRAM-ID. MM.
      * BYTE magazine October 1982. Jerry Pournelle. Matrix multiply.
      * COMP-2 uses double precision. Expected result: 465880
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 MA.
          02 MA-ROW OCCURS 20 TIMES.
             03 A COMP-2 OCCURS 20 TIMES.
       01 MB.
          02 MB-ROW OCCURS 20 TIMES.
             03 B COMP-2 OCCURS 20 TIMES.
       01 MC.
          02 MC-ROW OCCURS 20 TIMES.
             03 C COMP-2 OCCURS 20 TIMES.
       01 I PIC 9(4) COMP-5.
       01 J PIC 9(4) COMP-5.
       01 K PIC 9(4) COMP-5.
       01 T PIC 9(4) COMP-5.
       01 SUMM COMP-2.
       01 SUMM-OUT PIC Z(8)9.
       PROCEDURE DIVISION.
       MAIN.
           MOVE 0 TO SUMM.
           PERFORM FILL-A-ROW VARYING I FROM 1 BY 1 UNTIL I > 20.
           PERFORM FILL-B-ROW VARYING I FROM 1 BY 1 UNTIL I > 20.
           PERFORM FILL-C-ROW VARYING I FROM 1 BY 1 UNTIL I > 20.
           PERFORM MULTIPLY-ROW VARYING I FROM 1 BY 1 UNTIL I > 20.
           PERFORM SUM-ROW VARYING I FROM 1 BY 1 UNTIL I > 20.
           MOVE SUMM TO SUMM-OUT.
           DISPLAY 'summ is : ' SUMM-OUT.
           STOP RUN.
       FILL-A-ROW.
           PERFORM FILL-A VARYING J FROM 1 BY 1 UNTIL J > 20.
       FILL-A.
           ADD I J GIVING A(I, J).
       FILL-B-ROW.
           PERFORM FILL-B VARYING J FROM 1 BY 1 UNTIL J > 20.
       FILL-B.
           ADD I J GIVING T.
           DIVIDE J INTO T.
           MOVE T TO B(I, J).
       FILL-C-ROW.
           PERFORM FILL-C VARYING J FROM 1 BY 1 UNTIL J > 20.
       FILL-C.
           MOVE 0 TO C(I, J).
       MULTIPLY-ROW.
           PERFORM MULTIPLY-COL VARYING J FROM 1 BY 1 UNTIL J > 20.
       MULTIPLY-COL.
           PERFORM MULTIPLY-STEP VARYING K FROM 1 BY 1 UNTIL K > 20.
       MULTIPLY-STEP.
           COMPUTE C(I, J) = C(I, J) + A(I, K) * B(K, J).
       SUM-ROW.
           PERFORM SUM-STEP VARYING J FROM 1 BY 1 UNTIL J > 20.
       SUM-STEP.
           ADD C(I, J) TO SUMM.
