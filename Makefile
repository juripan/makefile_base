# default Makefile I made so I can copy it in the future

SRC_DIR = src
PROJ_NAME = main
COMPILER = gcc
LANG_SUFFIX = .c

FLAGS =
FLAGS += -std=c11
FLAGS += -Wall 
FLAGS += -Wextra
# warns if there is an uninitialized variable being used
FLAGS += -Wuninitialized
# warns if a variable is initialized by using itself as the initial value
FLAGS += -Winit-self
# warns if float comparisons
FLAGS += -Wfloat-equal
# warns if an undefined identifier is evaluated in an #if directive
FLAGS += -Wundef
# warn on local variable shadows another local variable, parameter or global variable or built-in function
FLAGS += -Wshadow
# warn if anything depends upon the size of a function or of void
FLAGS += -Wpointer-arith
# warn whenever a pointer is cast such that the required alignment of the target is increased
FLAGS += -Wcast-align
# format checks the printf/scanf functions
FLAGS += -Wformat=2
# warns whenever switch statement doesn't have a default branch
FLAGS += -Wswitch-default
# warns whenever switch statement over an enum doesn't have branches for all values
FLAGS += -Wswitch-enum
#  warn for implicit conversions that may alter a value
FLAGS += -Wconversion
# warn if a function is declared or defined without specifying the argument types
#FLAGS += -Wstrict-prototypes

DBG_FLAGS =
DBG_FLAGS += ${FLAGS}
DBG_FLAGS += -g
DBG_FLAGS += -fsanitize=address
DBG_FLAGS += -fsanitize=undefined
#DBG_FLAGS += -fsanitize=thread

SOURCES=${SRC_DIR}/${PROJ_NAME}${LANG_SUFFIX}

all: ${SOURCES}
	${COMPILER} ${FLAGS} $< -o ${PROJ_NAME}

debug: ${SOURCES}
	${COMPILER} ${DBG_FLAGS} $< -o ${PROJ_NAME}

clean: ${PROJ_NAME}
	rm ${PROJ_NAME}
