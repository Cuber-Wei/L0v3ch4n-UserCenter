package utils

import (
	"crypto/md5"
	"fmt"
	"io"
)

func Md5Hash(s string) string {
	h := md5.New()
	_, err := io.WriteString(h, s)
	if err != nil {
		return ""
	}
	return fmt.Sprintf("%x", h.Sum(nil))
}
