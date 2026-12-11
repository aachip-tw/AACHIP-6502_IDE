#pragma org $0200
#pragma ram $0800

// Ex05: 2D Matrix Fill & Diagonal Sum
int mat[3][3];
int diag_sum;

void main(void) {
    int r, c;
    diag_sum = 0;
    for (r = 0; r < 3; r++) {
        for (c = 0; c < 3; c++) {
            mat[r][c] = r * 10 + c + 1;
        }
        diag_sum = diag_sum + mat[r][r];
    }
}
