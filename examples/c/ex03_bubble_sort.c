#pragma org $0800
#pragma ram $0200

// Ex03: Bubble Sort on 8-element array
int arr[8];

void main(void) {
    int i, j, tmp;
    arr[0] = 42; arr[1] = 7;  arr[2] = 19; arr[3] = 3;
    arr[4] = 88; arr[5] = 25; arr[6] = 61; arr[7] = 1;

    for (i = 0; i < 7; i++) {
        for (j = 0; j < 7 - i; j++) {
            if (arr[j] > arr[j + 1]) {
                tmp = arr[j];
                arr[j] = arr[j + 1];
                arr[j + 1] = tmp;
            }
        }
    }
}
