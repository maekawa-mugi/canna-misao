DIC='kigo.ctd'
HTML='henkan.html'
DICTMP='kigo.tmp'

all:
	echo "# kigo.ctd `LC_ALL=C date` generated." >$(DICTMP)
	perl base2ctd.pl kigo_base.ctd >>$(DICTMP)
	#perl base2ctd.pl jisx0213_base.ctd >>$(DICTMP)
	cat henkan_head.html >$(HTML)
	perl mkkigochar.pl >>$(DICTMP)
	perl mkgrchar.pl >>$(DICTMP)
	cat henkan_foot.html >>$(HTML)
	cat $(DICTMP) | sort -u >$(DIC)

clean:
	rm -f $(DIC) $(DICTMP) $(HTML) *~
