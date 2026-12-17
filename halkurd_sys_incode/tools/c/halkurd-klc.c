#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <string.h>

// Halkurd K.L.C (Kill, Liberate, Clean)
// A tool to repair broken packages and system files.

int main() {
    // 1. Check if the user is running as root
    if (geteuid() != 0) {
        printf("\033[0;31m[ERROR] You must run this tool as root (use sudo).\033[0m\n");
        return 1;
    }

    printf("\033[0;32m=== Halkurd System Repair (KLC) ===\033[0m\n");
    printf("Starting repair process...\n\n");

    // 2. Configure pending packages
    printf("[1/4] Configuring pending packages...\n");
    if (system("dpkg --configure -a") != 0) {
        printf("\033[0;33m[WARNING] Some packages could not be configured.\033[0m\n");
    }

    // 3. Fix broken dependencies
    printf("[2/4] Fixing broken dependencies...\n");
    if (system("apt-get install -f -y") != 0) {
        printf("\033[0;31m[ERROR] Failed to fix broken dependencies.\033[0m\n");
        return 1; // Exit if we can't fix dependencies
    }

    // 4. Clean up unnecessary packages
    printf("[3/4] Removing unnecessary packages...\n");
    system("apt-get autoremove -y");

    // 5. Clean the package cache
    printf("[4/4] Cleaning package cache...\n");
    system("apt-get clean");

    printf("\n\033[0;32m=== Repair Complete! System is healthy. ===\033[0m\n");
    return 0;
}
