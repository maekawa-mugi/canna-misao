DESTDIR=
DICS=kigo.cbd kigo.cld koyu.cbd koyu.cld mchimei.cbd mchimei.cld mcomp.cbd mcomp.cld mfzok.cbd mfzok.cld mmain.cbd mmain.cld mscien.cbd mscien.cld msub.cbd msub.cld ryaku.cbd ryaku.cld

misao:
	cd mchimei; make; mv mchimei.ctd ../; cd ../
	cd kigo; make; mv kigo.ctd ../; cd ../
	mkbindic kigo.ctd
	mkbindic koyu.ctd
	mkbindic mchimei.ctd
	mkbindic mcomp.ctd
	mkbindic mmain.ctd
	mkbindic mscien.ctd
	mkbindic msub.ctd
	mkbindic ryaku.ctd
	mkbindic -s mfzok.ctd

clean:
	rm -f *~
	rm -f *-stamp
	rm -f $(DICS)
	cd mchimei; make clean;
	cd kigo; make clean;

install:
	install -m 644 ${DICS} ${DESTDIR}
