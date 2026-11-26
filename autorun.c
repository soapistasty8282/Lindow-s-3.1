
#include <stdio.h>
#include <stdlib.h>

int main(void)
{
    printf("================================\n");
    printf("       Lindows 3.1 Startup\n");
    printf("================================\n\n");

    printf("[1/2] Loading bootmgr.img...\n");
    printf("[2/2] Starting bootmgr.bin...\n\n");

    if (system("BOOTMGR\\bootmgr.bin") != 0)
    {
        printf("\nERROR: Could not start bootmgr.bin!\n");
        printf("Check that the file exists.\n");
        return 1;
    }

    return 0;
}
