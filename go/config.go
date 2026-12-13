package utilities

import ("os"; "strconv"; "fmt")

// EnvPort reads a TCP port or returns the validated fallback.
func EnvPort(key string, fallback int) (int,error) {
 port:=fallback
 if value,ok:=os.LookupEnv(key);ok { n,err:=strconv.Atoi(value);if err!=nil{return 0,fmt.Errorf("%s: invalid port",key)};port=n }
 if port<1 || port>65535 {return 0,fmt.Errorf("%s: port out of range",key)}
 return port,nil
}
