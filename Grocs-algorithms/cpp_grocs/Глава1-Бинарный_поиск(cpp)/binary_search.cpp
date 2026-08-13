#include <iostream>
#include <iterator>
using namespace std;

int binary_search(int item, int sorted_array [])
{
	int low = 0, high = sizeof(sorted_array) - 1, mid = 0, guess = 0;
	while(low <= high)
	{
		mid = (low + high)/2;
		guess = (sorted_array[mid]);
		if (guess == item)
		{
			return mid;
		}
		else if (guess > item)
		{
			high = mid -1;
		}
		else 
		{
			low = mid + 1;
		}
	}

	return 0;
}
