###############################################################################
# Makefile for project 
###############################################################################

## General options
PROJECT = 
MCU = PIC18F4550
COMPILER = "CCS for PIC"
TARGET = Debug
CLOCK = 20000000
SHELL = C:\Windows\system32\cmd.exe

## Tools general options
CCFLAGS=-J +DF +ES -P -Z +O8 +CC +EXPORT +FH
LDFLAGS=-J +DF +ES -P -Z +O8 +CC +FH

## Processing Tools
CC=ccsc.exe
LD=ccsc.exe
#  C:/Users/RBA/Desktop/modulo hora para pic 2/Debug/Debug.cof: TOOL=LD
#  Post: "C:/Program Files (x86)/Labcenter Electronics/VSM Studio for Proteus 7/BIN\mv" -f "Debug.esym" "Debug/Debug.esym"
#  Post: "C:/Program Files (x86)/Labcenter Electronics/VSM Studio for Proteus 7/BIN\mv" -f "Debug.sym" "Debug/Debug.sym"
#  Post: "C:/Program Files (x86)/Labcenter Electronics/VSM Studio for Proteus 7/BIN\mv" -f "Debug.lst" "Debug/Debug.lst"
#  Post: "C:/Program Files (x86)/Labcenter Electronics/VSM Studio for Proteus 7/BIN\mv" -f "Debug.cof" "Debug/Debug.cof"
#     Debug/HORA_DATA.o: TOOL=CC
#     Post: "C:/Program Files (x86)/Labcenter Electronics/VSM Studio for Proteus 7/BIN\mv" -f "./HORA_DATA.esym" "Debug/HORA_DATA.esym"
#     Post: "C:/Program Files (x86)/Labcenter Electronics/VSM Studio for Proteus 7/BIN\mv" -f "./HORA_DATA.osym" "Debug/HORA_DATA.osym"
#     Post: "C:/Program Files (x86)/Labcenter Electronics/VSM Studio for Proteus 7/BIN\mv" -f "./HORA_DATA.o" "./HORA_DATA.o2"
#     Post: "C:/Program Files (x86)/Labcenter Electronics/VSM Studio for Proteus 7/BIN\mv" -f "./HORA_DATA.o2" "Debug/HORA_DATA.o"
#        C:/Users/RBA/Desktop/modulo hora para pic 2/HORA_DATA.c

# Build tree:
all:	Debug

Debug:	Debug/Debug.cof

Debug/Debug.cof:	Debug/HORA_DATA.o 
	$(LD) $(LDFLAGS)  LINK="Debug.cof=Debug\HORA_DATA.o"
	"C:/Program Files (x86)/Labcenter Electronics/VSM Studio for Proteus 7/BIN\mv" -f "Debug.esym" "Debug/Debug.esym"
	"C:/Program Files (x86)/Labcenter Electronics/VSM Studio for Proteus 7/BIN\mv" -f "Debug.sym" "Debug/Debug.sym"
	"C:/Program Files (x86)/Labcenter Electronics/VSM Studio for Proteus 7/BIN\mv" -f "Debug.lst" "Debug/Debug.lst"
	"C:/Program Files (x86)/Labcenter Electronics/VSM Studio for Proteus 7/BIN\mv" -f "Debug.cof" "Debug/Debug.cof"

Debug/HORA_DATA.o:	HORA_D~1.C 
	$(CC) $(CCFLAGS)  "HORA_DATA.c"
	"C:/Program Files (x86)/Labcenter Electronics/VSM Studio for Proteus 7/BIN\mv" -f "./HORA_DATA.esym" "Debug/HORA_DATA.esym"
	"C:/Program Files (x86)/Labcenter Electronics/VSM Studio for Proteus 7/BIN\mv" -f "./HORA_DATA.osym" "Debug/HORA_DATA.osym"
	"C:/Program Files (x86)/Labcenter Electronics/VSM Studio for Proteus 7/BIN\mv" -f "./HORA_DATA.o" "./HORA_DATA.o2"
	"C:/Program Files (x86)/Labcenter Electronics/VSM Studio for Proteus 7/BIN\mv" -f "./HORA_DATA.o2" "Debug/HORA_DATA.o"

# tidy - delete all temporary files which are not involved in the target generation
tidy:
	rm -rf Debug/Debug.esym
	rm -rf Debug/Debug.sym
	rm -rf Debug/Debug.lst
	rm -rf Debug.err
	rm -rf Debug/HORA_DATA.esym
	rm -rf Debug/HORA_DATA.osym
	rm -rf ./HORA_DATA.err

# cleanup - delete all generated files
clean:	tidy
	rm -rf Debug/Debug.cof
	rm -rf Debug/HORA_DATA.o
