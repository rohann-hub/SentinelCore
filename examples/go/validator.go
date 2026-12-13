package utilities

import ("errors"; "strings"; "unicode/utf8")

func ValidateName(name string, maxRunes int) error {
 if !utf8.ValidString(name) || strings.TrimSpace(name)=="" || maxRunes<1 || utf8.RuneCountInString(name)>maxRunes { return errors.New("invalid name") }
 return nil
}
