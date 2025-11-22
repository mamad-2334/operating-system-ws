/* driver.c
   Calls assembler functions for worksheet tasks.
   Build with: gcc -m32 -c driver.c -o driver.o
*/

#include <stdio.h>
#include <stdlib.h>

/* declarations of assembler functions */
extern int asm_main(void);           /* task1 */
extern int asm_main2(void);          /* task1.2 */

extern int sum_array(void);          /* returns sum 1..100 */
extern int range_sum(int a, int b);  /* returns sum a..b or -1 on invalid */

extern void repeat_name(const char *name, int count); /* prints name count times */

int main(void) {
    int ret;

    /* Task 1: simple asm_main */
    ret = asm_main();
    printf("asm_main returned: %d\n", ret);

    /* Task 1.2: second exercise */
    ret = asm_main2();
    printf("asm_main2 returned: %d\n", ret);

    /* Task 2: sum array 1..100 using assembler */
    ret = sum_array();
    printf("sum_array() returned: %d (expected 5050)\n", ret);

    /* Task 2: range sum */
    int low, high;
    printf("Enter lower bound (1..100): ");
    if (scanf("%d", &low) != 1) { fprintf(stderr,"Invalid input\n"); return 1; }
    printf("Enter upper bound (1..100): ");
    if (scanf("%d", &high) != 1) { fprintf(stderr,"Invalid input\n"); return 1; }
    int r = range_sum(low, high);
    if (r < 0) {
        printf("Invalid range [%d .. %d]\n", low, high);
    } else {
        printf("Sum of range %d..%d is %d\n", low, high, r);
    }

    /* Task 2: repeat name using assembler */
    char namebuf[128];
    int times;
    printf("Enter your name: ");
    scanf("%127s", namebuf);
    printf("How many times to print (51..99)? ");
    if (scanf("%d", &times) != 1) { fprintf(stderr,"Invalid input\n"); return 1; }
    if (times <= 50 || times >= 100) {
        printf("Error: number must be >50 and <100\n");
    } else {
        repeat_name(namebuf, times);
    }

    return 0;
}

