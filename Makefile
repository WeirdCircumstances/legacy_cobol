.PHONY: build run test clean
build:
	mkdir -p build output
	cobc -x -free -I copybooks -o build/pension src/pension.cob
run: build
	./build/pension
test: run
	diff -u tests/pensions.expected output/pensions.out
	diff -u tests/errors.expected output/errors.out
clean:
	rm -rf build output/*.out
