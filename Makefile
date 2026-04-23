# makefile for maemo-leste / devuan excalibur

ARCH = arm-linux

UNAME_S := $(shell uname -s)
UNAME_M := $(shell uname -m)

ifeq ($(UNAME_S),Linux)
	ifeq ($(UNAME_M),x86_64)
		ARCH := x86_64-linux
	else ifeq ($(UNAME_M),aarch64)
		ARCH := aarch64-linux
	else ifeq ($(UNAME_M),armv7l)
		ARCH := arm-linux
	else
		ARCH := unknown
	endif
else
	ARCH := unknown
endif

$(info ARCH is set to $(ARCH))

LAZARUS = /usr/lib/lazarus/4.0

CUSTOM_PATH = /usr/local/bin:/usr/local/sbin:/usr/bin:/bin:/usr/sbin:/sbin
export PATH = $(CUSTOM_PATH)

PROJECT = project1.lpr
OUTFILE = photolightmeter
FPC = fpc

PARAMS = $(PROJECT) -FU/tmp -Xs -Xg -MObjFPC -Scgi -O1 -gl -vewnhi -l \
	-Fu$(LAZARUS)/components/lazutils \
	-Fu$(LAZARUS)/lcl/units/$(ARCH)/ \
	-Fu$(LAZARUS)/lcl/units/$(ARCH)/gtk2/ \
	-Fu$(LAZARUS)/packager/units/$(ARCH)/ \
	-Fu. -o$(OUTFILE) -dLCL -dLCLgtk2

all:
	$(FPC) $(PARAMS)

clean:
	rm -f *.o *.ppu *.dbg $(OUTFILE)
	rm -rf /tmp/.lazarus

install:
	install -D -m 0644 lightmeter.png /usr/share/pixmaps/lightmeter.png
	install -D -m 0644 lightmeter.desktop /usr/share/applications/hildon/lightmeter.desktop
	install -D -m 0755 $(OUTFILE) /usr/bin/photolightmeter

install_hildon:
	install -D -m 0644 lightmeter.png $(CURDIR)/debian/photolightmeter/usr/share/pixmaps/lightmeter.png
	install -D -m 0644 lightmeter.desktop $(CURDIR)/debian/photolightmeter/usr/share/applications/hildon/lightmeter.desktop
	install -D -m 0755 $(OUTFILE) $(CURDIR)/debian/photolightmeter/usr/bin/photolightmeter

uninstall:
	rm -f /usr/share/pixmaps/lightmeter.png
	rm -f /usr/share/applications/hildon/lightmeter.desktop
	rm -rf /opt/photolightmeter

