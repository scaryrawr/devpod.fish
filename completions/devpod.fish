# fish completion for devpod                               -*- shell-script -*-
# Since Fish completions are only loaded once the user triggers them, we trigger them ourselves
# so we can properly delete any completions provided by another script.
# Only do this if the program can be found, or else fish may print some errors; besides,
# the existing completions will only be loaded if the program can be found.
if type -q devpod
    # The space after the program name is essential to trigger completion for the program
    # and not completion of the program name itself.
    # Also, we use '> /dev/null 2>&1' since '&>' is not supported in older versions of fish.
    complete --do-complete "devpod " >/dev/null 2>&1
end

# Remove any pre-existing completions for the program since we will be handling all of them.
complete -c devpod -e

# this will get called after the two calls below and clear the $__devpod_perform_completion_once_result global
complete -c devpod -n __devpod_clear_perform_completion_once_result
# The call to __devpod_prepare_completions will setup __devpod_comp_results
# which provides the program's completion choices.
# If this doesn't require order preservation, we don't use the -k flag
complete -c devpod -n 'not __devpod_requires_order_preservation && __devpod_prepare_completions' -f -a '$__devpod_comp_results'
# otherwise we use the -k flag
complete -k -c devpod -n '__devpod_requires_order_preservation && __devpod_prepare_completions' -f -a '$__devpod_comp_results'
