PREFIX = /usr/local

lupan-clock: lupan-clock.c
	${CC} -o $@ $< -lX11 -Wall

stdout-clock: stdout-clock.c
	${CC} -o $@ $< -Wall

install:
	mkdir -p ${DESTDIR}${PREFIX}/bin
	cp -f lupan-clock ${DESTDIR}${PREFIX}/bin
