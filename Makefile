# makefile for ipxe boot script

.PHONY: all clean copy

DESTDIR := /mnt/hdd/tftp

all: boot.ipxe

clean:
	-rm boot.ipxe

copy: boot.ipxe
	cp $< $(DESTDIR)/$<

# targets/dependencies

boot.ipxe: index.ipxe config.ipxe utils.ipxe menus/main-menu.ipxe menus/winpe-menu.ipxe os/debian.ipxe os/memtest86.ipxe os/winpe.ipxe
	gpp -H $< | awk '{$$1=$$1};1' | sed '/^$$/d' > $@



