CC = gcc
CFLAGS = -Wall
 #phony: all clean
SRC = main.c add.c#src/
DEBUG = -g
debug: CFLAGS += $(DEBUG)
debug: app
RELEASE = -O2
release: CFLAGS += $(RELEASE)
release: app
#OBJ =  main.o add.o - 소스파일 분리 전 모습
OBJ = $(SRC:.c=.o)#문자열 치환
OBJ = $(SRC:.c=.d) #소스파일 분리 후 모습
#echo $(OBJ) - 디버깅
 .PHONY: all clean
app: $(OBJ)
	$(CC) $(CFLAGS) $^ -o  $@
#all
$.o: %.c %.h
	$(CC) $(CFLAGS) $< -c -o $@
#main.o: main.c add.h
#$(CC) $(CFLAGS)  main.c -c 
#-o main.o
#add.o: add.c add.h
#$(CC) $(CFLAGS)  add.c -c 
#현재 디렉토리의 모든 오브젝트 파일 main.o add.o

clean:
	rm -rf app *.o
 #.o라서 오브젝트 파일이 지워짐
hellotest: abc def
	#echo $@
	#echo $^
	echo $<
#defendency list

abc:
	echo abc
def:
	echo def
# 이거 시험에 나온다함
