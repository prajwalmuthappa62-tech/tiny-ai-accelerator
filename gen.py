import random

random.seed(1)
N = 1000

with open("tests.txt", "w") as f, open("expected.txt", "w") as g:
    for _ in range(N):
        A = [[random.randint(-128, 127) for _ in range(4)] for _ in range(4)]
        B = [[random.randint(-128, 127) for _ in range(4)] for _ in range(4)]
        f.write(" ".join(str(x) for row in A for x in row) + "\n")
        f.write(" ".join(str(x) for row in B for x in row) + "\n")
        C = [[sum(A[i][k] * B[k][j] for k in range(4)) for j in range(4)]
             for i in range(4)]
        g.write(" ".join(str(x) for row in C for x in row) + "\n")
