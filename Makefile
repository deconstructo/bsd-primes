BINDIR=		/usr/local/games/bin

PROG=		primes

OBJS=		${PROG}.o

LDADD=		-lm

all:		${PROG}

${PROG}:	${OBJS}
		${CC} ${CFLAGS} ${LDFLAGS} -o $@ ${OBJS} ${LDADD} ${LIBS}

clean:
		rm -f *.o *.elf ${PROG} *.dis tags *~

install:	all
		install -s -o games -g games ${PROG} ${BINDIR}/${PROG}
