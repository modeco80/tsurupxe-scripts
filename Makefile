# makefile for ipxe boot script

.PHONY: all clean copy

DESTDIR := /mnt/hdd/tftp

CHUNKS := \
	config.ipxe \
	utils.ipxe \
	index.ipxe \
	menus/main-menu.ipxe \
	menus/winpe-menu.ipxe \
	os/debian.ipxe \
	os/memtest86.ipxe \
	os/winpe.ipxe



all: boot.ipxe

clean:
	-rm boot.ipxe

copy: boot.ipxe
	cp $< $(DESTDIR)/$<

# targets/dependencies

boot.ipxe: $(CHUNKS)
	gpp -H $< | awk '{$$1=$$1};1' | sed '/^$$/d' > $@



