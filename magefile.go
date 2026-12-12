//go:build mage

package main

import (
	"os"
	"os/exec"
)

var Default = Check

func run(name string, args ...string) error {
	cmd := exec.Command(name, args...)
	cmd.Stdout = os.Stdout
	cmd.Stderr = os.Stderr
	return cmd.Run()
}

func Check() error {
	return run("gofmt", "-e", "-l", ".")
}

func Build() error {
	return run("go", "build", "./...")
}

func Vet() error {
	return run("go", "vet", "./...")
}

func Test() error {
	return run("go", "test", "./...")
}

func Deps() error {
	return run("go", "mod", "tidy", "-diff")
}

func Verify() error {
	for _, tarea := range []func() error{
		Check, Build, Vet, Test, Deps,
	} {
		if err := tarea(); err != nil {
			return err
		}
	}
	return nil
}
