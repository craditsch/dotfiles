### MANAGED BY RANCHER DESKTOP START (DO NOT EDIT)
set --export --prepend PATH "/Users/christoph.raditsch/.rd/bin"
### MANAGED BY RANCHER DESKTOP END (DO NOT EDIT)

# Add Homebrew to PATH
if test -d /opt/homebrew/bin
    set -gx PATH /opt/homebrew/bin $PATH
end

# Run fastfetch on new interactive shell
if status is-interactive
    fastfetch

    # Auto-start Zellij only when not already inside a multiplexer
    if not set -q ZELLIJ
        if not set -q TMUX
            if not set -q STY
                # Optional: skip inside VS Code integrated terminal
                if test "$TERM_PROGRAM" != "vscode"
                    zellij attach -c main
                end
            end
        end
    end
end