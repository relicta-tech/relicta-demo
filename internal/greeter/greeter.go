// Package greeter provides friendly greeting functionality.
package greeter

import (
	"fmt"
	"time"
)

// Greet returns a personalized greeting based on the time of day.
func Greet(name string) string {
	hour := time.Now().Hour()

	var greeting string
	switch {
	case hour < 12:
		greeting = "Good morning"
	case hour < 17:
		greeting = "Good afternoon"
	default:
		greeting = "Good evening"
	}

	return fmt.Sprintf("%s, %s! 👋", greeting, name)
}
