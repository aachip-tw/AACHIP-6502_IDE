#pragma org $0200
#pragma ram $0800

// Ex01: Basic Loop & Sum (1 + 2 + ... + 10 = 55)
int sum;

void main(void) {
    int i;
    sum = 0;
    for (i = 1; i <= 10; i++) {
        sum = sum + i;
    }
}
