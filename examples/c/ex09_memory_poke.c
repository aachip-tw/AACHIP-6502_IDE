#pragma org $0200
#pragma ram $0800

// Ex09: Direct Memory-Mapped I/O / RAM Poke ($1000-$1003)
#define PORT_A *((unsigned char *)0x1000)
#define PORT_B *((unsigned char *)0x1001)
#define PORT_C *((unsigned char *)0x1002)
#define PORT_D *((unsigned char *)0x1003)

void main(void) {
    unsigned char v;
    v = 0x55;
    PORT_A = v;
    PORT_B = v ^ 0xFF;
    PORT_C = PORT_A + 1;
    PORT_D = PORT_B + 1;
}
