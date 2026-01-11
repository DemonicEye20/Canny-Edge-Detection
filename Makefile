# Compilers
NVCC = nvcc
GPP  = g++

# Flags
NVCC_FLAGS = -O3 -std=c++11
GPP_FLAGS  = -O3 -std=c++11

# Directories
SRC = src
INC = include

# Output binary
TARGET = canny

# All object files
OBJS = main.o parallel.o canny_seq.o util_seq.o

# Build target
all: $(TARGET)

$(TARGET): $(OBJS)
	$(NVCC) $(NVCC_FLAGS) -o $(TARGET) $(OBJS)

main.o: $(SRC)/main.cu $(INC)/parallel.h $(INC)/canny.h
	$(NVCC) $(NVCC_FLAGS) -I$(INC) -c $(SRC)/main.cu -o main.o

parallel.o: $(SRC)/parallel.cu $(INC)/parallel.h
	$(NVCC) $(NVCC_FLAGS) -I$(INC) -c $(SRC)/parallel.cu -o parallel.o

canny_seq.o: $(SRC)/canny.cpp $(INC)/canny.h
	$(GPP) $(GPP_FLAGS) -I$(INC) -c $(SRC)/canny.cpp -o canny_seq.o

util_seq.o: $(SRC)/util.cpp $(INC)/util.h
	$(GPP) $(GPP_FLAGS) -I$(INC) -c $(SRC)/util.cpp -o util_seq.o

clean:
	rm -f *.o $(TARGET)
