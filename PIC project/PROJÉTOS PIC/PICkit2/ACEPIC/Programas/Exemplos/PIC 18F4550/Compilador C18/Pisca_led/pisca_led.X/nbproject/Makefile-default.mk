#
# Generated Makefile - do not edit!
#
# Edit the Makefile in the project folder instead (../Makefile). Each target
# has a -pre and a -post target defined where you can add customized code.
#
# This makefile implements configuration specific macros and targets.


# Include project Makefile
include Makefile

# Environment
MKDIR=mkdir -p
RM=rm -f 
CP=cp 
# Macros
CND_CONF=default

ifeq ($(TYPE_IMAGE), DEBUG_RUN)
IMAGE_TYPE=debug
FINAL_IMAGE=dist/${CND_CONF}/${IMAGE_TYPE}/pisca_led.X.${IMAGE_TYPE}.cof
else
IMAGE_TYPE=production
FINAL_IMAGE=dist/${CND_CONF}/${IMAGE_TYPE}/pisca_led.X.${IMAGE_TYPE}.cof
endif
# Object Directory
OBJECTDIR=build/${CND_CONF}/${IMAGE_TYPE}
# Distribution Directory
DISTDIR=dist/${CND_CONF}/${IMAGE_TYPE}

# Object Files
OBJECTFILES=${OBJECTDIR}/pisca_led.o


CFLAGS=
ASFLAGS=
LDLIBSOPTIONS=

OS_ORIGINAL="MINGW32_NT-6.1"
OS_CURRENT="$(shell uname -s)"
############# Tool locations ##########################################
# If you copy a project from one host to another, the path where the  #
# compiler is installed may be different.                             #
# If you open this project with MPLAB X in the new host, this         #
# makefile will be regenerated and the paths will be corrected.       #
#######################################################################
MP_CC=C:\\MCC18\\bin\\mcc18.exe
MP_AS=C:\\MCC18\\bin\\..\\mpasm\\MPASMWIN.exe
MP_LD=C:\\MCC18\\bin\\mplink.exe
MP_AR=C:\\MCC18\\bin\\mplib.exe
MP_CC_DIR=C:\\MCC18\\bin
MP_AS_DIR=C:\\MCC18\\bin\\..\\mpasm
MP_LD_DIR=C:\\MCC18\\bin
MP_AR_DIR=C:\\MCC18\\bin
# This makefile will use a C preprocessor to generate dependency files
MP_CPP=C:/Program\ Files\ \(x86\)/Microchip/MPLAB\ X\ IDE/mplab_ide/mplab_ide/modules/../../bin/mplab-cpp
.build-conf: ${BUILD_SUBPROJECTS}
	${MAKE}  -f nbproject/Makefile-default.mk dist/${CND_CONF}/${IMAGE_TYPE}/pisca_led.X.${IMAGE_TYPE}.cof

# ------------------------------------------------------------------------------------
# Rules for buildStep: createRevGrep
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
__revgrep__:   nbproject/Makefile-${CND_CONF}.mk
	@echo 'grep -q $$@' > __revgrep__
	@echo 'if [ "$$?" -ne "0" ]; then' >> __revgrep__
	@echo '  exit 0' >> __revgrep__
	@echo 'else' >> __revgrep__
	@echo '  exit 1' >> __revgrep__
	@echo 'fi' >> __revgrep__
	@chmod +x __revgrep__
else
__revgrep__:   nbproject/Makefile-${CND_CONF}.mk
	@echo 'grep -q $$@' > __revgrep__
	@echo 'if [ "$$?" -ne "0" ]; then' >> __revgrep__
	@echo '  exit 0' >> __revgrep__
	@echo 'else' >> __revgrep__
	@echo '  exit 1' >> __revgrep__
	@echo 'fi' >> __revgrep__
	@chmod +x __revgrep__
endif

# ------------------------------------------------------------------------------------
# Rules for buildStep: assemble
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
else
endif

# ------------------------------------------------------------------------------------
# Rules for buildStep: compile
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
${OBJECTDIR}/pisca_led.o: pisca_led.c  nbproject/Makefile-${CND_CONF}.mk
	${RM} ${OBJECTDIR}/pisca_led.o.d 
	${MKDIR} ${OBJECTDIR} 
	${MP_CC}  -D__DEBUG -D__MPLAB_DEBUGGER_ICD2=1 -p18F4550 -I"." -ou- -ot- -ob- -op- -or- -od- -opa- -I ${MP_CC_DIR}\\..\\h  -fo ${OBJECTDIR}/pisca_led.o pisca_led.c 
	${MP_CPP}  -MMD ${OBJECTDIR}/pisca_led.o.temp pisca_led.c __temp_cpp_output__ -D __18F4550 -D __18CXX -I F:\\ACEPIC\\CDS\ Kits\ ACEPIC\\CD\ ACEPIC\ PRO\ V2.0\\Programas\\Exemplos\\PIC\ 18F4550\\Compilador\ C18\\Pisca_led\\pisca_led.X -I C:\\MCC18\\bin/../h  -D__18F4550
	printf "%s/" ${OBJECTDIR} > ${OBJECTDIR}/pisca_led.o.d
ifneq (,$(findstring MINGW32,$(OS_CURRENT)))
	cat ${OBJECTDIR}/pisca_led.o.temp | sed -e 's/\\\ /__SPACES__/g' -e's/\\$$/__EOL__/g' -e 's/\\/\\\\/g' -e 's/__SPACES__/\\\ /g' -e 's/__EOL__/\\/g' >> ${OBJECTDIR}/pisca_led.o.d
else
	cat ${OBJECTDIR}/pisca_led.o.temp >> ${OBJECTDIR}/pisca_led.o.d
endif
	${RM} __temp_cpp_output__
else
${OBJECTDIR}/pisca_led.o: pisca_led.c  nbproject/Makefile-${CND_CONF}.mk
	${RM} ${OBJECTDIR}/pisca_led.o.d 
	${MKDIR} ${OBJECTDIR} 
	${MP_CC}  -p18F4550 -I"." -ou- -ot- -ob- -op- -or- -od- -opa- -I ${MP_CC_DIR}\\..\\h  -fo ${OBJECTDIR}/pisca_led.o pisca_led.c 
	${MP_CPP}  -MMD ${OBJECTDIR}/pisca_led.o.temp pisca_led.c __temp_cpp_output__ -D __18F4550 -D __18CXX -I F:\\ACEPIC\\CDS\ Kits\ ACEPIC\\CD\ ACEPIC\ PRO\ V2.0\\Programas\\Exemplos\\PIC\ 18F4550\\Compilador\ C18\\Pisca_led\\pisca_led.X -I C:\\MCC18\\bin/../h  -D__18F4550
	printf "%s/" ${OBJECTDIR} > ${OBJECTDIR}/pisca_led.o.d
ifneq (,$(findstring MINGW32,$(OS_CURRENT)))
	cat ${OBJECTDIR}/pisca_led.o.temp | sed -e 's/\\\ /__SPACES__/g' -e's/\\$$/__EOL__/g' -e 's/\\/\\\\/g' -e 's/__SPACES__/\\\ /g' -e 's/__EOL__/\\/g' >> ${OBJECTDIR}/pisca_led.o.d
else
	cat ${OBJECTDIR}/pisca_led.o.temp >> ${OBJECTDIR}/pisca_led.o.d
endif
	${RM} __temp_cpp_output__
endif

# ------------------------------------------------------------------------------------
# Rules for buildStep: link
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
dist/${CND_CONF}/${IMAGE_TYPE}/pisca_led.X.${IMAGE_TYPE}.cof: ${OBJECTFILES}  nbproject/Makefile-${CND_CONF}.mk
	${MKDIR} dist/${CND_CONF}/${IMAGE_TYPE} 
	${MP_LD}   -p18f4550  -w -x -l"/C/MCC18/lib" -z__MPLAB_BUILD=1  -u_CRUNTIME -z__MPLAB_DEBUG=1 -z__MPLAB_DEBUGGER_ICD2=1  -u_DEBUGCODESTART=0x7dc0 -u_DEBUGCODELEN=0xfdc1 -u_DEBUGDATASTART=0x3f4 -u_DEBUGDATALEN=0xc -l ${MP_CC_DIR}\\..\\lib  -odist/${CND_CONF}/${IMAGE_TYPE}/pisca_led.X.${IMAGE_TYPE}.cof ${OBJECTFILES}     
else
dist/${CND_CONF}/${IMAGE_TYPE}/pisca_led.X.${IMAGE_TYPE}.cof: ${OBJECTFILES}  nbproject/Makefile-${CND_CONF}.mk
	${MKDIR} dist/${CND_CONF}/${IMAGE_TYPE} 
	${MP_LD}   -p18f4550  -w  -l"/C/MCC18/lib" -z__MPLAB_BUILD=1  -u_CRUNTIME -l ${MP_CC_DIR}\\..\\lib  -odist/${CND_CONF}/${IMAGE_TYPE}/pisca_led.X.${IMAGE_TYPE}.cof ${OBJECTFILES}     
endif


# Subprojects
.build-subprojects:

# Clean Targets
.clean-conf:
	${RM} -r build/default
	${RM} -r dist
# Enable dependency checking
.dep.inc: .depcheck-impl

include .dep.inc
