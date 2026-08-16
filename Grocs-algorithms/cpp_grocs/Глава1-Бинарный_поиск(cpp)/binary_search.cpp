#include <iostream>
#include <vector>
// Напишу тут только функцию сории, потом хочу сделать отдельно 

using namespace std;

int my_binary_search(vector<int> vec, int n, int item)
{
	int low = 0, hight = n - 1 , mid = 0; 
	while (low <= hight)
	{
		mid = (low+hight)/2;
		if (item < vec[mid]) // "МНОГО"
		{
			hight = mid - 1;
		}
		else if(item > vec[mid]) // "МАЛО"
		{
			low = mid + 1;
		}
		else 
			return mid;
	}

	return -1;
}

int main()
{
	int n, item;cin >> n>>item;
	vector<int> vec(n);
	
	for (int &x : vec) cin >> x;
	//for(int i = 0; i < n;++i) cin >> vec[i];
	
	int rez = -1;  rez = my_binary_search(vec,n,item);
	if (rez>=0)
		cout <<"Вот по этому индексу найдено число: "<< rez << endl;
	else 
		cout << "К сожалению такого элемента в массиве нет"<< endl;
	return 0;
}
