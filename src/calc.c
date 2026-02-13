#include <stdio.h>
#include "calc.h"

int add(int a,int b)
{
	return a+b;
}

void print_result(int x,int y, int sum)
{
	printf("%d+%d=%d\n",x,y,sum);
}

