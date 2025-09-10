/*
 * Filename: main.c
 *
 * Purpose: Test driver for our calculator 
 *          in Assignment 4 Question 3
 * 
 * Name: Mishika Bhandari
 * Date: 20 June 2025
 *
 */

#include <stdlib.h>  // atoi()
#include <stdio.h>   // printf()

int lessThan(int x, int y);  // updated
int plus(int x, int y);
int minus(int x, int y);
int mul(int x, int y);


int main(int argc, char *argv[]) {
  int x = 0;
  int y = 0;
  int result = 0;

  if (argc == 3) {
    x = atoi(argv[1]);
    y = atoi(argv[2]);

    result = lessThan(x, y); // updated
      printf("%d < %d -> %d\n", x, y, result); // updated

    result = plus(x, y);
    printf("%d + %d = %d\n", x, y, result);

    result = minus(x, y);
    printf("%d - %d = %d\n", x, y, result);

    result = mul(x, y);
     printf("%d * %d = %d\n", x, y, result);

  } else {
      printf("Must supply 2 integers arguments.\n");
      return 1;
  }

  return 0;
}
