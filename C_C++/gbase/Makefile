QT := $$(pkg-config --cflags --libs Qt5Core Qt5Gui Qt5Widgets Qt5Quick Qt5Xml) -lmagic
CXXFLAGS := -fPIC

HOEDOWN_SRC :=\
	autolink.o \
	buffer.o \
	document.o \
	escape.o \
	html.o \
	html_blocks.o \
	html_smartypants.o \
	stack.o \
	version.o
HOEDOWN_SRC := $(addprefix lib/hoedown/,${HOEDOWN_SRC})

OUT = gbase

${OUT}: ${HOEDOWN_SRC}
	g++ ${CXXFLAGS} -o ${OUT} main.cpp ${HOEDOWN_SRC} ${QT} -Ilib/ -ggdb

run:
	./${OUT}

clean:
	-rm ${OUT}
	-rm ${HOEDOWN_SRC}

lib/hoedown/%.o: lib/hoedown/%.c
	${CC} ${HOEDOWN_CFLAGS} -c -o $@ $< -ggdb

.PHONY: ${OUT}
