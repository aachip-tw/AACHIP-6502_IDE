#pragma org $0200
#pragma ram $0800

// Ex06: 16-bit Multiplication, Division & Modulo
int mul_res;
int div_res;
int mod_res;

void main(void) {
    int a, b;
    a = 123;
    b = 7;
    mul_res = a * b;
    div_res = mul_res / 10;
    mod_res = mul_res % 10;
}
