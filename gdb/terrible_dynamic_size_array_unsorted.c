#include "terrible_dynamic_size_array_unsorted.h"
#include <stdlib.h>
#include <stdio.h>


void init(struct int_array* arr) {
	arr->count 		= 	0;
	arr->capacity 	= 	DEFAULT_CAPACITY;
	arr->data 		= 	(int*)malloc(sizeof(int) * arr->capacity);
}

void clear(struct int_array* arr) {
	destr(arr);
	init(arr);
}

void destr(struct int_array* arr) {
	free(arr->data);
	arr->data = NULL; // don't leave a dangling pointer behind
	arr->count = 0;
	arr->capacity = 0;
}

void print_array(struct int_array* arr) {
	for (unsigned int i = 0; i < arr->count; ++ i)
		printf("%d ", arr->data[i]);
	printf("\n");
}

int contains(struct int_array* arr, int target) {

	unsigned int i;

	for (i = 0; i < arr->count; ++i) // remove semi colon
	{
		if (arr->data[i] == target){
			return TRUE;
		}
	}
	return FALSE;
}

void resize(struct int_array* arr) {

	arr->capacity *= 2;
	int* new_data = (int*)malloc(sizeof(int) * arr->capacity);
	for (unsigned int i = 0; i < arr->count; ++i)
	{
		new_data[i] = arr->data[i];
	}

	free(arr->data);
	arr->data = new_data;
}

void add(struct int_array* arr,  int payload) {

	if ((arr->count == arr->capacity))

		resize(arr);

	//add - 1 to fix leading column of 0's
	arr->data[(++ arr->count )- 1] = payload;
}
int remove_elem(struct int_array* arr,  int target) {

	unsigned int i = 0;

	if ((arr->count == 0))// make it ==

		return FALSE;

	while (i < arr->count && arr->data[i] != target)  i++;


	if (i == arr->count) //remove semi colon

		return FALSE;

	// Move the LAST element into the hole. The last element is at count - 1;
	// data[count] is one past the end of the array.
	arr->data[i] = arr->data[arr->count - 1];

	arr->count--;
	
	return TRUE;
}
