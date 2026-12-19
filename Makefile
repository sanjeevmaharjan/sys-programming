CC ?= cc
CXX ?= c++
CPPFLAGS ?=
CFLAGS ?= -std=c17 -Wall -Wextra -Wpedantic
CXXFLAGS ?= -std=c++17 -Wall -Wextra -Wpedantic

BUILD_DIR := build
CH1_DIR := $(BUILD_DIR)/bin/ch1_intro
CH2_DIR := $(BUILD_DIR)/bin/ch02_file_io
CH3_DIR := $(BUILD_DIR)/bin/ch03_files_dirs
CH4_DIR := $(BUILD_DIR)/bin/ch04_system_data
CH5_DIR := $(BUILD_DIR)/bin/ch05_process
CH6_DIR := $(BUILD_DIR)/bin/ch06_signals
CH8_DIR := $(BUILD_DIR)/bin/ch08_ipc
CH9_DIR := $(BUILD_DIR)/bin/ch09_security
DEBUG_DIR := $(BUILD_DIR)/bin/debug
CH1_TARGETS := ch01-hw ch01-pid ch01-simple-cat ch01-simple-cat2 \
	ch01-simple-ls ch01-simple-ls-stat ch01-simple-shell ch01-simple-shell2 \
	ch01-welcome-fixed
CH1_BINARIES := $(patsubst ch01-%, $(CH1_DIR)/%, $(CH1_TARGETS))
CH2_TARGETS := ch02-argv ch02-close-stderr ch02-fds ch02-hole \
	ch02-lseek ch02-lseek-to-end ch02-openat ch02-openex ch02-openmax \
	ch02-redir ch02-rwex ch02-sync-cat
CH2_BINARIES := $(patsubst ch02-%, $(CH2_DIR)/%, $(CH2_TARGETS))
CH3_TARGETS := ch03-access ch03-cd ch03-chmod ch03-chown ch03-lns \
	ch03-myuids ch03-rename ch03-setuid ch03-simple-ls-stat \
	ch03-size ch03-still-simple-ls ch03-umask ch03-wait-unlink
CH3_BINARIES := $(patsubst ch03-%, $(CH3_DIR)/%, $(CH3_TARGETS))
CH4_TARGETS := ch04-sizeof
CH4_BINARIES := $(patsubst ch04-%, $(CH4_DIR)/%, $(CH4_TARGETS))
CH5_TARGETS := ch05-hw ch05-argv ch05-entry ch05-exit-handlers \
	ch05-forkflush ch05-memory-layout ch05-zombies
CH5_BINARIES := $(patsubst ch05-%, $(CH5_DIR)/%, $(CH5_TARGETS))
CH6_TARGETS := ch06-eintr ch06-pending ch06-reentrant ch06-sigusr
CH6_BINARIES := $(patsubst ch06-%, $(CH6_DIR)/%, $(CH6_TARGETS))
CH8_TARGETS := ch08-dgramread ch08-memory-layout ch08-msgrecv ch08-msgsend \
	ch08-pipe1 ch08-pipe2 ch08-popen ch08-shmdemo ch08-socketpair \
	ch08-udgramread ch08-udgramsend
CH8_BINARIES := $(patsubst ch08-%, $(CH8_DIR)/%, $(CH8_TARGETS))
CH9_TARGETS := ch09-prng
CH9_BINARIES := $(patsubst ch09-%, $(CH9_DIR)/%, $(CH9_TARGETS))
GTEST_CXXFLAGS ?= $(shell pkg-config --cflags gtest 2>/dev/null)
GTEST_LIBS ?= $(shell pkg-config --libs gtest_main 2>/dev/null)
OPENSSL_CFLAGS ?= $(shell pkg-config --cflags openssl 2>/dev/null)
OPENSSL_LIBS ?= $(shell pkg-config --libs openssl 2>/dev/null)
ifneq ($(OPENSSL_LIBS),)
else
OPENSSL_LIBS := -lcrypto
endif

.PHONY: all build test clean debug-current ch01-welcome ch03-direntsize \
	ch04-getpw ch04-groups ch04-time ch09-const ch09-getpass ch09-rand \
	ch08-dgramsend ch08-semdemo ch08-strchkread ch08-streamread ch08-streamwrite \
	$(CH1_TARGETS) $(CH2_TARGETS) $(CH3_TARGETS) $(CH4_TARGETS) \
	$(CH5_TARGETS) $(CH6_TARGETS) $(CH8_TARGETS) $(CH9_TARGETS)

all: $(BUILD_DIR)/sys_programming $(CH1_BINARIES) $(CH2_BINARIES) \
	$(CH3_BINARIES) $(CH4_BINARIES) $(CH5_BINARIES) $(CH6_BINARIES) \
	$(CH8_BINARIES) $(CH9_BINARIES)

build: all

$(BUILD_DIR)/sys_programming: src/main.c
	mkdir -p $(@D)
	$(CC) $(CPPFLAGS) $(CFLAGS) $< -o $@

$(CH1_DIR)/%: src/ch01_intro/%.c
	mkdir -p $(@D)
	$(CC) $(CPPFLAGS) $(CFLAGS) -D_POSIX_C_SOURCE=200809L $< -o $@

$(CH1_TARGETS): ch01-%: $(CH1_DIR)/%

$(CH2_DIR)/%: src/ch02_file_io/%.c
	mkdir -p $(@D)
	$(CC) $(CPPFLAGS) $(CFLAGS) -D_POSIX_C_SOURCE=200809L -D_DEFAULT_SOURCE $< -o $@

$(CH2_TARGETS): ch02-%: $(CH2_DIR)/%

$(CH3_DIR)/%: src/ch03_files_dirs/%.c
	mkdir -p $(@D)
	$(CC) $(CPPFLAGS) $(CFLAGS) -D_POSIX_C_SOURCE=200809L -D_DEFAULT_SOURCE $< -o $@

$(CH3_TARGETS): ch03-%: $(CH3_DIR)/%

$(CH4_DIR)/%: src/ch04_system_data/%.c
	mkdir -p $(@D)
	$(CC) $(CPPFLAGS) $(CFLAGS) -D_POSIX_C_SOURCE=200809L -D_DEFAULT_SOURCE $< -o $@

$(CH4_TARGETS): ch04-%: $(CH4_DIR)/%

$(CH5_DIR)/%: src/ch05_process/%.c
	mkdir -p $(@D)
	$(CC) $(CPPFLAGS) $(CFLAGS) -D_POSIX_C_SOURCE=200809L $< -o $@

$(CH5_TARGETS): ch05-%: $(CH5_DIR)/%

$(CH6_DIR)/%: src/ch06_signals/%.c
	mkdir -p $(@D)
	$(CC) $(CPPFLAGS) $(CFLAGS) -D_POSIX_C_SOURCE=200809L -D_DEFAULT_SOURCE $< -o $@

$(CH6_TARGETS): ch06-%: $(CH6_DIR)/%

$(CH8_DIR)/%: src/ch08_ipc/%.c
	mkdir -p $(@D)
	$(CC) $(CPPFLAGS) $(CFLAGS) -D_POSIX_C_SOURCE=200809L -D_DEFAULT_SOURCE $< -o $@

$(CH8_TARGETS): ch08-%: $(CH8_DIR)/%

$(CH9_DIR)/%: src/ch09_security/%.c
	mkdir -p $(@D)
	$(CC) $(CPPFLAGS) $(CFLAGS) -D_POSIX_C_SOURCE=200809L -D_DEFAULT_SOURCE $< -o $@

$(CH9_TARGETS): ch09-%: $(CH9_DIR)/%

ch01-welcome: $(CH1_DIR)/welcome

ch03-direntsize: $(CH3_DIR)/direntsize

ch04-getpw: $(CH4_DIR)/getpw

ch04-groups: $(CH4_DIR)/groups

ch04-time: $(CH4_DIR)/time

ch08-dgramsend: $(CH8_DIR)/dgramsend

ch08-semdemo: $(CH8_DIR)/semdemo

ch08-strchkread: $(CH8_DIR)/strchkread

ch08-streamread: $(CH8_DIR)/streamread

ch08-streamwrite: $(CH8_DIR)/streamwrite

ch09-const: $(CH9_DIR)/const

ch09-getpass: $(CH9_DIR)/getpass

$(CH9_DIR)/rand: src/ch09_security/rand.c
	mkdir -p $(@D)
	$(CC) $(CPPFLAGS) $(CFLAGS) $(OPENSSL_CFLAGS) -D_POSIX_C_SOURCE=200809L $< $(OPENSSL_LIBS) -o $@

ch09-rand: $(CH9_DIR)/rand

$(BUILD_DIR)/tests/sys_programming_test: tests/sys_programming_test.cpp $(BUILD_DIR)/sys_programming
	mkdir -p $(@D)
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) $(GTEST_CXXFLAGS) $< $(GTEST_LIBS) -o $@

test: $(BUILD_DIR)/tests/sys_programming_test
	./$(BUILD_DIR)/tests/sys_programming_test

debug-current:
	@test -n "$(DEBUG_SOURCE)" || { echo "Usage: make debug-current DEBUG_SOURCE=<C source file>" >&2; exit 2; }
	mkdir -p $(DEBUG_DIR)
	$(CC) $(CPPFLAGS) $(CFLAGS) -g -D_POSIX_C_SOURCE=200809L "$(DEBUG_SOURCE)" -o $(DEBUG_DIR)/debug_current

clean:
	rm -rf $(BUILD_DIR)
