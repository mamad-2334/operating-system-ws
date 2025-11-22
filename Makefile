CC = gcc
NASM = nasm
CFLAGS = -m32 -Wall -g
NASMFLAGS = -f elf32

all: task1

task1: task1.o task1_2.o sum_array.o range_sum.o repeat_name.o driver.o
	$(CC) -m32 -Wall -g driver.o task1.o task1_2.o sum_array.o range_sum.o repeat_name.o -o task1

task1.o: src/task1.asm
	$(NASM) $(NASMFLAGS) src/task1.asm -o task1.o

task1_2.o: src/task1_2.asm
	$(NASM) $(NASMFLAGS) src/task1_2.asm -o task1_2.o

sum_array.o: src/task2_array.asm
	$(NASM) $(NASMFLAGS) src/task2_array.asm -o sum_array.o

range_sum.o: src/task2_range.asm
	$(NASM) $(NASMFLAGS) src/task2_range.asm -o range_sum.o

repeat_name.o: src/task2_name.asm
	$(NASM) $(NASMFLAGS) src/task2_name.asm -o repeat_name.o

driver.o: src/driver.c
	$(CC) $(CFLAGS) -c src/driver.c -o driver.o

clean:
	rm -f *.o task1

