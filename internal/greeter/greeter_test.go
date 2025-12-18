package greeter

import (
	"strings"
	"testing"
)

func TestGreet(t *testing.T) {
	tests := []struct {
		name     string
		input    string
		contains string
	}{
		{"default name", "World", "World"},
		{"custom name", "Alice", "Alice"},
		{"emoji included", "Test", "👋"},
	}

	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			result := Greet(tt.input)
			if !strings.Contains(result, tt.contains) {
				t.Errorf("Greet(%q) = %q, want it to contain %q", tt.input, result, tt.contains)
			}
		})
	}
}
