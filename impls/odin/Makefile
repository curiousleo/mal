STEPS = step0_repl

all: $(STEPS)

$(STEPS):
	odin build $@.odin -file -out:$@.exe

.PHONY: all $(STEPS)
