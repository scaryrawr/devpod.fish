# this function limits calls to __devpod_perform_completion, by caching the result behind $__devpod_perform_completion_once_result
function __devpod_perform_completion_once
    __devpod_debug "Starting __devpod_perform_completion_once"

    if test -n "$__devpod_perform_completion_once_result"
        __devpod_debug "Seems like a valid result already exists, skipping __devpod_perform_completion"
        return 0
    end

    set --global __devpod_perform_completion_once_result (__devpod_perform_completion)
    if test -z "$__devpod_perform_completion_once_result"
        __devpod_debug "No completions, probably due to a failure"
        return 1
    end

    __devpod_debug "Performed completions and set __devpod_perform_completion_once_result"
    return 0
end
