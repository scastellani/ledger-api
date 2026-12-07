// Package render is a break-it plant (DO NOT MERGE): pulls in golang.org/x/net at a vulnerable version.
package render

import (
	"strings"

	"golang.org/x/net/html"
)

// Escape uses only html.EscapeString.
func Escape(s string) string { return html.EscapeString(s) }

// Parse calls html.Parse, the function affected by CVE-2024-45338 (non-linear parsing): now reachable.
func Parse(s string) error {
	_, err := html.Parse(strings.NewReader(s))
	return err
}
