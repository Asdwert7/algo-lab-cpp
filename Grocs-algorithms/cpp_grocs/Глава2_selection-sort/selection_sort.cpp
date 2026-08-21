#include <cstddef>
#include <iostream>
#include <climits>
#include <algorithm>

using namespace std;

void my_pop_front (int*& array, int& n)
{
	if (n == 0)
	{
		cerr << "В массиве нет элементов!! Удалять нечего!!"<<endl;
		return;
	}
	else if (n == 1)
	{
		delete[] array;
		array = nullptr;
		n = 0;
		return;
	}
		else 
	{
		int* newarray = new int[n-1];
		for (int i = 0;i<n-1;++i)
		{
			newarray[i] = array[i+1];// короче запомни если и двигаешь влево то всегда через i+1 
						 // а куда конкретно зависит от удаления и добавления
						 // newarray[i+1] = array[i]; добавление в начало
		}
		delete[] array;
		array = newarray;
		n--;
	}
}


void my_selection_sort(int* array, int size)
{
	int* newarray = new int[size];
	int smallindx = array[0], smallval = INT_MAX;
	for (int i = 0; i < size;++i)
	{
		if (array[i] < smallval)
		{
			smallindx = i;
			smallval = array[i];
		}
	}
}



