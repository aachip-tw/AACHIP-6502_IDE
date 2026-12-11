#pragma org $0200
#pragma ram $0800

// Ex02: Fibonacci Sequence (first 10 numbers)
int fib[10];

void main(void) {
    int i;
    fib[0] = 0;
    fib[1] = 1;
    for (i = 2; i < 10; i++) {
        fib[i] = fib[i - 1] + fib[i - 2];
    }
}
