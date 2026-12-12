function __wifi_tui --description 'Print the Wi-Fi TUI for the running backend'
    if type -q nmtui
        echo nmtui
    else if type -q iwctl
        echo iwctl
    else
        return 1
    end
end
