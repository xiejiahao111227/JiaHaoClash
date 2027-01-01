package main

import (
	"archive/zip"
	"bytes"
	"embed"
	"errors"
	"fmt"
	"io"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"syscall"
	"unsafe"
)

//go:embed installer_bundle.zip
var bundle embed.FS

type childExitError struct {
	code int
}

func (e *childExitError) Error() string {
	return fmt.Sprintf("installer exited with code %d", e.code)
}

func main() {
	err := run()
	if err == nil {
		return
	}
	var exitErr *childExitError
	if errors.As(err, &exitErr) {
		os.Exit(exitErr.code)
	}
	showError(err.Error())
	os.Exit(1)
}

func run() error {
	archive, err := bundle.ReadFile("installer_bundle.zip")
	if err != nil {
		return fmt.Errorf("读取内置安装包失败：%w", err)
	}
	tempDir, err := os.MkdirTemp("", "JiaHaoClash-Setup-*")
	if err != nil {
		return fmt.Errorf("创建临时目录失败：%w", err)
	}
	defer os.RemoveAll(tempDir)
	if err := extractZip(archive, tempDir); err != nil {
		return err
	}
	exe := filepath.Join(tempDir, "JiaHaoClash-Setup.exe")
	if _, err := os.Stat(exe); err != nil {
		return fmt.Errorf("安装程序文件缺失：%w", err)
	}
	cmd := exec.Command(exe, os.Args[1:]...)
	cmd.Dir = tempDir
	cmd.Stdin = os.Stdin
	cmd.Stdout = os.Stdout
	cmd.Stderr = os.Stderr
	if err := cmd.Run(); err != nil {
		var exitErr *exec.ExitError
		if errors.As(err, &exitErr) {
			return &childExitError{code: exitErr.ExitCode()}
		}
		return fmt.Errorf("启动安装程序失败：%w", err)
	}
	return nil
}

func extractZip(data []byte, destDir string) error {
	reader, err := zip.NewReader(bytes.NewReader(data), int64(len(data)))
	if err != nil {
		return fmt.Errorf("读取安装文件失败：%w", err)
	}
	cleanDest := filepath.Clean(destDir) + string(os.PathSeparator)
	for _, file := range reader.File {
		normalized := strings.ReplaceAll(file.Name, "\\", "/")
		target := filepath.Join(destDir, filepath.FromSlash(normalized))
		cleanTarget := filepath.Clean(target)
		if !strings.HasPrefix(cleanTarget, cleanDest) {
			return fmt.Errorf("安装包含有非法路径：%s", file.Name)
		}
		isDir := file.FileInfo().IsDir() ||
			strings.HasSuffix(file.Name, "/") ||
			strings.HasSuffix(file.Name, "\\")
		if isDir {
			if err := os.MkdirAll(cleanTarget, 0o755); err != nil {
				return err
			}
			continue
		}
		if err := os.MkdirAll(filepath.Dir(cleanTarget), 0o755); err != nil {
			return err
		}
		source, err := file.Open()
		if err != nil {
			return err
		}
		output, err := os.OpenFile(cleanTarget, os.O_CREATE|os.O_WRONLY|os.O_TRUNC, 0o755)
		if err != nil {
			source.Close()
			return err
		}
		_, copyErr := io.Copy(output, source)
		closeErr := output.Close()
		source.Close()
		if copyErr != nil {
			return copyErr
		}
		if closeErr != nil {
			return closeErr
		}
	}
	return nil
}

func showError(message string) {
	user32 := syscall.NewLazyDLL("user32.dll")
	messageBox := user32.NewProc("MessageBoxW")
	title, _ := syscall.UTF16PtrFromString("嘉豪Clash 安装程序")
	text, _ := syscall.UTF16PtrFromString(message)
	messageBox.Call(0, uintptr(unsafe.Pointer(text)), uintptr(unsafe.Pointer(title)), 0x10)
}
