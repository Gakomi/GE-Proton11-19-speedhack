#!/usr/bin/env bash
set -euo pipefail

find . -type f -name '*.rej' -print > "$1"
if [[ -s "$1" ]]; then
    echo "Patch rejects found:"
    cat "$1"
    exit 1
fi

require() {
    grep -Fq "$2" "$1" || {
        echo "Missing speedhack integration in $1: $2" >&2
        exit 1
    }
}

require wine/include/wine/server_protocol.h 'REQ_speedhack_set_speed,'
require wine/server/request_handlers.h '(req_handler)req_speedhack_set_speed,'
require wine/server/fd.c 'DECL_HANDLER(speedhack_set_speed)'
require steam_helper/steam.c 'SERVER_START_REQ( speedhack_set_speed )'
require wine/dlls/ntdll/time.c '!user_shared_data->Reserved1 && qpc_tsc_counter'
require wine/dlls/ntdll/time.c 'counter.QuadPart / 10000'
require wine/dlls/ntdll/unix/sync.c 'speedhack_scale_ticks( monotonic_counter() )'
require wine/dlls/ntdll/unix/sync.c 'time->QuadPart = speedhack_scale_sys_ticks( raw )'
require wine/dlls/ntdll/unix/sync.c '*ret = speedhack_scale_sys_ticks( raw )'
echo "No patch rejects. Speedhack protocol, handler and timing hooks found."
