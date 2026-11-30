subdir('resources')

configure_file(
    input: 'showtime.in',
    output: bin_name,
    configuration: conf,
    install: true,
    install_dir: get_option('bindir'),
    install_mode: 'rwxr-xr-x',
)

showtime_widgets_sources = [
    'widgets/__init__.py',
    'widgets/drag_overlay.py',
    'widgets/options.py',
    'widgets/sound_options.py',
    'widgets/window.py',
]

showtime_util_sources = [
    'util/__init__.py',
    'util/connection.py',
    'util/source.py',
]

showtime_sources = [
    configure_file(
        input: '__init__.py.in',
        output: '__init__.py',
        configuration: conf,
    ),
    'main.py',
    'mpris.py',
    'play.py',
    'playback_state.py',
    'utils.py',
]

py_installation.install_sources(
    showtime_widgets_sources,
    subdir: 'showtime/widgets',
)
py_installation.install_sources(
    showtime_util_sources,
    subdir: 'showtime/util',
)
py_installation.install_sources(showtime_sources, subdir: 'showtime')
