package render

import "testing"

func TestEscape(t *testing.T) {
	if Escape("<b>") != "&lt;b&gt;" {
		t.Fatal("not escaped")
	}
}
