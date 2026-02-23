# makefile for ipxe boot script

.PHONY: all clean copy

all: boot.ipxe

clean:
	rm boot.ipxe

copy: boot.ipxe
	cp $< ../$<

boot.ipxe: index.ipxe
	gpp -H $< > $@


index.ipxe: menu.ipxe \
	os/debian.ipxe \
	os/memtest86.ipxe \
	os/winpe.ipxe
