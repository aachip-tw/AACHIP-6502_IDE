#pragma org $0200
#pragma ram $0800

// Ex08: Functions, Parameters & Return Values
int result;

int max2(int a, int b) {
    if (a > b) return a;
    return b;
}

int clamp(int v, int lo, int hi) {
    if (v < lo) return lo;
    if (v > hi) return hi;
    return v;
}

void main(void) {
    int m;
    m = max2(25, 42);
    result = clamp(m + 70, 0, 100);
}
