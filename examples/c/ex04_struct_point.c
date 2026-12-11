#pragma org $0200
#pragma ram $0800

// Ex04: Struct & Array of Structs
struct Vec2 {
    int x;
    int y;
};

struct Vec2 pts[4];
int sum_x;
int sum_y;

void main(void) {
    int i;
    sum_x = 0;
    sum_y = 0;
    for (i = 0; i < 4; i++) {
        pts[i].x = (i + 1) * 10;
        pts[i].y = (i + 1) * 5;
        sum_x = sum_x + pts[i].x;
        sum_y = sum_y + pts[i].y;
    }
}
