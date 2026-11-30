      DOUBLE PRECISION FUNCTION DHYP2(X, Y)
      DOUBLE PRECISION X, Y
      DHYP2 = X*X + Y*Y
      END
      INTEGER FUNCTION ISUM(N, A)
      INTEGER N, A(N), I
      ISUM = 0
      DO 10 I = 1, N
         ISUM = ISUM + A(I)
   10 CONTINUE
      END
      SUBROUTINE SCALE(N, A, F)
      INTEGER N, I
      DOUBLE PRECISION A(N), F
      DO 10 I = 1, N
         A(I) = A(I) * F
   10 CONTINUE
      END
      SUBROUTINE BUMP(K)
      INTEGER K
      K = K + 1
      END
      SUBROUTINE CCOPY(C, D)
      LOGICAL*1 C, D
      D = C
      END
