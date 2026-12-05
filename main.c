#include <stdlib.h>
#include <libgen.h>
#include <stdio.h>
#include <dirent.h>
#include <sys/stat.h>
#include <stdint.h>
#include <string.h>
#include <limits.h>

/*=====================================================================
 *
 * Start of a system to filter out all of the JPEG, WebP, and PNG files
 * from a file system structure in my ConfFiles/Themes directory so I 
 * can create a visual menu to select theme.
 *
 * ==================================================================*/

typedef struct {
	char **paths;
	size_t count;
	size_t capacity;
} PathList;

void initPaths(PathList *list) {
	list->paths = NULL;
	list->count = 0;
	list->capacity = 0;
}

int add_path(PathList *list, const char *path) {
	if (list->count == list->capacity) {
		size_t new_cap = (list->capacity == 0) ? 8: list->capacity *2;
		char **temp = realloc(list->paths, new_cap * sizeof(char*));
		if (!temp) return 0;
		list->paths = temp;
		list->capacity = new_cap;
	}

	list->paths[list->count] = malloc(strlen(path) + 1);
	if (!list->paths[list->count]) return 0;

	strcpy(list->paths[list->count], path);
	list->count++;
	return 1;
}

void free_paths(PathList *list) {
	for (size_t i = 0; i < list->count; i++) {
		free(list->paths[i]);
	}
	free(list->paths);
	list->paths = NULL;
	list->count = 0;
	list->capacity = 0;
}

DIR *OpenDirectory(const char *path) {
	DIR *tmp_folder = opendir(path);
	if(tmp_folder == NULL) {
		perror("Unable to open directory");
	}
	return tmp_folder;
}

int readBytes(char *tmp_path,int size, PathList *files) {
	FILE *f = fopen(tmp_path, "rb");
	unsigned char buffer[12];
	if (!f) { 
		perror("Unable to open file");
		return 0;
	}
	fread(buffer, 1, 12, f);
	fclose(f);
	//JPEG
	if (buffer[0] == 0xff
	&& buffer[1] == 0xD8
	&& buffer[2] == 0xFF) {
		return add_path(files, tmp_path);
	}
	//webp
	if (buffer[0] == 0x52
	&& buffer[1] == 0x49
	&& buffer[2] == 0x46
	&& buffer[3] == 0x46
	&& buffer[8] == 0x57
	&& buffer[9] == 0x45
	&& buffer[10] == 0x42
	&& buffer[11] == 0x50) {
		return add_path(files, tmp_path);
	}
	//PNG
	if (buffer[0] == 0x89
	&& buffer[1] == 0x50
	&& buffer[2] == 0x4E
	&& buffer[3] == 0x47
	&& buffer[4] == 0x0D
	&& buffer[5] == 0x0A
	&& buffer[6] == 0x1A
	&& buffer[7] == 0x0A) {
		return add_path(files, tmp_path);
	}


	return 0;
}

int initTerm() {
	printf("\x1B[?1049h;\x1B[H");
	return 0;
}

int deInitTerm() {
	printf("\x1B[?1049l");
	return 0;
}

int main () {
	
	int selection;
	DIR *folder;
	const char *dir_path = "/home/nmjohnso/ConfFiles/Themes";
	char full_path[PATH_MAX]; 
	char command[1080];
	struct dirent*entry;
	struct stat filestat;
	PathList files;
	initPaths(&files);
	
	folder = OpenDirectory(dir_path);

	if(folder == NULL) {
		perror("Unable to open directory");
		return EXIT_FAILURE;
	}

	while((entry=readdir(folder))) {
		snprintf(full_path, sizeof(full_path), "%s/%s", dir_path, entry->d_name);
		//Read the directory Entries
		if (stat(full_path,&filestat) == 0) {
			if (S_ISDIR(filestat.st_mode)) {
				DIR *childFolder = OpenDirectory(full_path);	
				if (childFolder != NULL) {
					char tmp_path[PATH_MAX];
					struct dirent*childEntry;
					struct stat tmp_filestat;
					while((childEntry=readdir(childFolder))){
						snprintf(tmp_path, sizeof(tmp_path), "%s/%s",full_path,childEntry->d_name); 
						if (stat(tmp_path,&tmp_filestat) == 0) {
							if (S_ISREG(tmp_filestat.st_mode)) {
								readBytes(tmp_path, sizeof(tmp_path), &files);
							}
						}
					}

				closedir(childFolder);
				}
			}
		}
	}

	initTerm();

	printf("The following themes are installed: \n");

	for (size_t i=0; i < files.count; i++){
		printf("\x1B[4C");
		printf("%i: %s\n",i+1, basename(files.paths[i]));
		printf("\x1B[4D");
	}
	
	printf("Please select the number of the Theme you are looking for: ");
	scanf("%d", &selection);

	char temp[1080];
	snprintf(temp, sizeof(temp), "%s", files.paths[selection - 1]);
	snprintf(command, sizeof(command),"%s/Start.sh", dirname(temp));

	system(command);
	deInitTerm();
	closedir(folder);
	free_paths(&files);
	
	return EXIT_SUCCESS;
}
