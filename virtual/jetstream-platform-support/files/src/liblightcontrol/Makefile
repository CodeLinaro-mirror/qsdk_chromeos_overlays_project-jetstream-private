# Copyright 2015 The Chromium OS Authors. All rights reserved.
# Use of this source code is governed by a BSD-style license that can be
# found in the LICENSE file.

CFLAGS=-Wall -Werror -fPIC -std=c99

all: liblightcontrol.so

liblightcontrol.o: liblightcontrol.c

liblightcontrol.so: liblightcontrol.o
	$(CC) -Wl,-soname,liblightcontrol.so.1 -shared -o $@ $^

install: liblightcontrol.so
	install -D -m 755 liblightcontrol.so \
		${DESTDIR}/usr/lib/liblightcontrol.so.1.0.0
	ln -s liblightcontrol.so.1.0.0 \
		${DESTDIR}/usr/lib/liblightcontrol.so.1
	ln -s liblightcontrol.so.1.0.0 \
		${DESTDIR}/usr/lib/liblightcontrol.so

.PHONY: clean clobber

clean clobber:
	rm -rf liblightcontrol.o liblightcontrol.so
