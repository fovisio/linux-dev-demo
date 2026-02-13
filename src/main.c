#include <stdio.h>
#include "calc.h"

int main()
{
	int a = 42,b = 58;
	int sum = add(a,b);
	print_result(a,b,sum);
	
	return 0;
}

