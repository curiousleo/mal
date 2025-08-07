package main

import "core:fmt"
import "core:io"
import "core:os"
import "core:strings"

read :: proc() -> (string, os.Error) {
	st := os.stream_from_handle(os.stdin)
	sb := strings.builder_make(context.temp_allocator)
	loop: for {
		r, _, err := io.read_rune(st)
		if err != nil {
			return strings.to_string(sb), err
		}
		switch r {
		case '\n':
			break loop
		case '\r':
			// Assumption: '\r' is always followed by '\n'
			// os.read_at_least(os.stdin, buf, 1)
			r, _, err := io.read_rune(st)
			if err != nil {
				return strings.to_string(sb), err
			}
			if r != '\n' {
				return strings.to_string(sb), os.ERROR_INVALID_HANDLE
			}
			break loop
		case:
			strings.write_rune(&sb, r)
		}
	}
	return strings.to_string(sb), nil
}

eval :: proc(code: string) -> (string, os.Error) {
	return code, nil
}

print :: proc(result: string) {
	fmt.println(result)
}

rep :: proc() -> os.Error {
	fmt.print("user> ")
	code, err := read()
	if err != nil {
		return err
	}
	result: string
	result, err = eval(code)
	if err != nil {
		return err
	}
	print(result)
	return nil
}

main :: proc() {
	for {
		err := rep()
		if err != nil {
			if err != os.ERROR_EOF {
				fmt.printfln("rep error: %#v", err)
			}
			break
		}
	}
}
