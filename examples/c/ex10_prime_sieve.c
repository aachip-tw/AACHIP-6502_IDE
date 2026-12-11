#pragma org $0200
#pragma ram $0800

// Ex10: Prime Number Finder (stores primes up to 30)
int primes[12];
int prime_count;

int is_prime(int n) {
    int d;
    if (n < 2) return 0;
    for (d = 2; d * d <= n; d++) {
        if ((n % d) == 0) return 0;
    }
    return 1;
}

void main(void) {
    int n;
    prime_count = 0;
    for (n = 2; n <= 30; n++) {
        if (is_prime(n)) {
            primes[prime_count] = n;
            prime_count++;
        }
    }
}
