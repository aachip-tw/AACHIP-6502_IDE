#pragma org $0200
#pragma ram $0800

// Ex07: Bitwise Operations (&, |, ^, <<, >>)
unsigned char val_and, val_or, val_xor, val_shl, val_shr;

void main(void) {
    unsigned char a, b;
    a = 0x5A;
    b = 0x3C;
    val_and = a & b;
    val_or  = a | b;
    val_xor = a ^ b;
    val_shl = a << 1;
    val_shr = b >> 2;
}
