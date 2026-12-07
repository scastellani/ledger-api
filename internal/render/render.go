// Package render is a break-it plant (DO NOT MERGE): pulls in golang.org/x/net at a vulnerable version.
package render

import "golang.org/x/net/html"

// Escape uses only html.EscapeString.
func Escape(s string) string { return html.EscapeString(s) }
