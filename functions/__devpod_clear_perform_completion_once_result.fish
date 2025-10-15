# this function is used to clear the $__devpod_perform_completion_once_result variable after completions are run
function __devpod_clear_perform_completion_once_result
    __devpod_debug ""
    __devpod_debug "========= clearing previously set __devpod_perform_completion_once_result variable =========="
    set --erase __devpod_perform_completion_once_result
    __devpod_debug "Successfully erased the variable __devpod_perform_completion_once_result"
end
