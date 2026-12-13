package utilities

import "net/http"

// Health reports process liveness, not dependency readiness.
func Health(w http.ResponseWriter, r *http.Request) {
 if r.Method != http.MethodGet { w.Header().Set("Allow","GET"); http.Error(w,"method not allowed",405); return }
 w.Header().Set("Content-Type","application/json")
 w.WriteHeader(http.StatusOK)
 _, _ = w.Write([]byte("{\"status\":\"ok\"}\n"))
}
