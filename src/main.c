#include <stdio.h>
#include "calc.h"

int main()
{
	int a = 42,b = 0;
	int sum = add(a,b);
	print_result(a,b,sum);
	
	int c[3]={1,2,3};
	printf("c[3]=%d\n",c[3]);
	return 0;
}

