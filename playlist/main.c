#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "PlaylistNode.h"


void PrintMenu(char playlistTitle[]) {   
	printf("%s PLAYLIST MENU\n", playlistTitle);   
	printf("a - Add song\n");   
	printf("r - Remove song\n");   
	printf("o - Output full playlist\n");   
	printf("q - Quit\n\n");
}


// Removes the trailing newline that fgets keeps
static void TrimNewline(char str[]) {
	str[strcspn(str, "\n")] = '\0';
}

PlaylistNode* ExecuteMenu(char option, char playlistTitle[], PlaylistNode* headNode) {   
	char uniqueID[50];    	
	char songName[50];
	char artistName[50];
	int songLength = 0;
	PlaylistNode* currentNode = headNode;		
	PlaylistNode* previousNode = NULL;

	switch (option) {      
		case 'a': {
			/* Add a song */  		
			printf("ADD SONG\n");
			getchar(); // consume the newline left by scanf(" %c")
			printf("Enter song's unique ID:\n");
			fgets(uniqueID, 50, stdin);
			TrimNewline(uniqueID);
			printf("Enter song's name:\n");
			fgets(songName, 50, stdin);
			TrimNewline(songName);
			printf("Enter artist's name:\n");
			fgets(artistName, 50, stdin);
			TrimNewline(artistName);
			printf("Enter song's length (in seconds):\n");
			if (scanf("%d", &songLength) != 1) {
				songLength = 0;
			}
			printf("\n");

			// Allocate the node only when adding (it used to be allocated on
			// every menu choice and leaked), and actually store the song in it
			PlaylistNode* newNode = (PlaylistNode*)malloc(sizeof(PlaylistNode));
			if (newNode == NULL) {
				fprintf(stderr, "Error: Out of memory.\n");
				return headNode;
			}
			SetPlaylistNode(newNode, uniqueID, songName, artistName, songLength);
			newNode->nextNodePtr = NULL;

			if (headNode == NULL){
				headNode = newNode;
			}else{
				// Walk to the last node and append (tail used to be NULL here)
				PlaylistNode* tail = headNode;
				while (GetNextPlaylistNode(tail) != NULL) {
					tail = GetNextPlaylistNode(tail);
				}
				tail->nextNodePtr = newNode;
			}
			break;
		}
		case 'r':         
			/* Remove a song */         
			printf("REMOVE SONG\n");
			getchar(); // consume the newline left by scanf(" %c")
			printf("Enter song's unique ID:\n");
			fgets(uniqueID, 50, stdin);
			TrimNewline(uniqueID);

			// Compare the ID text with strcmp (== compared the array addresses)
			while (currentNode != NULL && strcmp(currentNode->uniqueID, uniqueID) != 0) {
				previousNode = currentNode;
				currentNode = GetNextPlaylistNode(currentNode);
			}
			if (currentNode == NULL) {
				printf("Song with ID \"%s\" not found.\n\n", uniqueID);
				break;
			}
			if (previousNode == NULL) {
				headNode = GetNextPlaylistNode(currentNode); // removing the first song
			} else {
				previousNode->nextNodePtr = GetNextPlaylistNode(currentNode);
			}
			printf("\"%s\" removed.\n\n", currentNode->songName);
			free(currentNode);
			break;      
		case 'o':     
			/* Print all songs in the list */   
			printf("%s - OUTPUT FULL PLAYLIST\n", playlistTitle);      
			if (headNode == NULL){
				printf("Playlist is empty\n\n");
			}else{
				int track = 1;
				while (currentNode != NULL){
					printf("%d.\n", track);
					PrintPlaylistNode(currentNode);
					track++;
					currentNode = GetNextPlaylistNode(currentNode);
				}
			}
			break;   
	}
	return headNode;
}

int main(void) {   
	// Prompt user for playlist title   
	char menuOp = ' ';
	PlaylistNode* headNode = NULL;
	char playlistTitle[50] = "";
	printf("Enter playlist's title:\n");   
	fgets(playlistTitle, 50, stdin);   
	printf("\n");   
	// Eliminate end-of-line char (safe even if there is none)
	playlistTitle[strcspn(playlistTitle, "\n")] = '\0';

	// Output play list menu options   
	PrintMenu(playlistTitle);   

	while(menuOp != 'q') {      
		printf("Choose an option:\n");      
		if (scanf(" %c", &menuOp) != 1) {
			break; // end of input
		}
		if (menuOp == 'a' || menuOp == 'r' || menuOp == 'o') {         
			headNode = ExecuteMenu(menuOp, playlistTitle, headNode);         
			PrintMenu(playlistTitle);      
		}   
	}
	// Free every song before exiting
	while (headNode != NULL) {
		PlaylistNode* next = GetNextPlaylistNode(headNode);
		free(headNode);
		headNode = next;
	}
	return 0;
}   


