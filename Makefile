# Define compiler and flags
CC = gcc
CFLAGS = -Wall -std=c99 -DDEBUGMODE=0

# Define source files and header dependencies
SRC = rudra.c usbComm.c
DEPS = protocol.h rudra.h usbComm.h progBuffer.h

# Platform-specific settings (keeps Linux and Windows objects separate)
ifeq ($(OS),Windows_NT)
    TARGET = rudra.exe
    OBJDIR = build/win
    STATIC ?= 1
    ifeq ($(STATIC),1)
        LDFLAGS = -static
    else
        LDFLAGS =
    endif
    LIBS = -lusb-1.0
    LUSB0_TARGET = rudra_lusb0.exe
    LUSB0_OBJDIR = build/win-lusb0
    RUN_PREFIX =
    ifdef MSYSTEM
        MKDIR_OBJ = @mkdir -p $(OBJDIR)
        MKDIR_LUSB0 = @mkdir -p $(LUSB0_OBJDIR)
        RM_OBJ = @rm -rf $(OBJDIR) $(LUSB0_OBJDIR)
        RM_BIN = @rm -f $(TARGET) $(LUSB0_TARGET)
    else
        MKDIR_OBJ = @if not exist "$(subst /,\,$(OBJDIR))" mkdir "$(subst /,\,$(OBJDIR))"
        MKDIR_LUSB0 = @if not exist "$(subst /,\,$(LUSB0_OBJDIR))" mkdir "$(subst /,\,$(LUSB0_OBJDIR))"
        RM_OBJ = @if exist "$(subst /,\,$(OBJDIR))" rmdir /s /q "$(subst /,\,$(OBJDIR))" & if exist "$(subst /,\,$(LUSB0_OBJDIR))" rmdir /s /q "$(subst /,\,$(LUSB0_OBJDIR))"
        RM_BIN = @if exist "$(TARGET)" del /q /f "$(TARGET)" & if exist "$(LUSB0_TARGET)" del /q /f "$(LUSB0_TARGET)"
    endif
else
    TARGET = rudra
    OBJDIR = build/linux
    LDFLAGS =
    LIBS = -lusb-1.0
    LUSB0_TARGET = rudra_lusb0
    LUSB0_OBJDIR = build/linux-lusb0
    RUN_PREFIX = sudo
    MKDIR_OBJ = @mkdir -p $(OBJDIR)
    MKDIR_LUSB0 = @mkdir -p $(LUSB0_OBJDIR)
    RM_OBJ = @rm -rf $(OBJDIR) $(LUSB0_OBJDIR)
    RM_BIN = @rm -f $(TARGET) $(LUSB0_TARGET)
endif

OBJ = $(patsubst %.c,$(OBJDIR)/%.o,$(SRC))
LUSB0_SRC = rudra.c usbComm_lusb0.c
LUSB0_OBJ = $(patsubst %.c,$(LUSB0_OBJDIR)/%.o,$(LUSB0_SRC))

.PHONY: all lusb0 test run clean

# Build the target (libusb-1.0: WinUSB & libusbK on Windows, native USB on Linux)
all: $(TARGET)

# Link object files to create the final executable
$(TARGET): $(OBJ)
	$(CC) $(OBJ) $(LDFLAGS) -o $(TARGET) $(LIBS)

# Compile each .c file into an object file
$(OBJDIR)/%.o: %.c $(DEPS)
	$(MKDIR_OBJ)
	$(CC) -c $(CFLAGS) $< -o $@

# Windows libusb-win32 (libusb0.dll runtime-loaded) backend; requires no SDK headers
lusb0: $(LUSB0_TARGET)

$(LUSB0_TARGET): $(LUSB0_OBJ)
	$(CC) $(LUSB0_OBJ) $(LDFLAGS) -o $(LUSB0_TARGET)

$(LUSB0_OBJDIR)/%.o: %.c $(DEPS)
	$(MKDIR_LUSB0)
	$(CC) -c $(CFLAGS) -DRUDRA_USE_LIBUSB0 $< -o $@

test: $(TARGET)
	$(RUN_PREFIX) ./$(TARGET) -t ./8809_00400000_usb.fp

run: $(TARGET)
	$(RUN_PREFIX) ./$(TARGET)

# Clean up object files and executable
clean:
	$(RM_OBJ)
	$(RM_BIN)
