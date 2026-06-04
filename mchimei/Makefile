SRC_FILE = ken_all.csv
DST_FILE = mchimei.ctd

all:
	./yubin2candic.pl $(SRC_FILE) $(DST_FILE)
	cat $(DST_FILE) | sort -u >tmp
	mv tmp $(DST_FILE)

clean:
	rm -f *~
	rm -f $(DST_FILE)
