subdir('ui')

gnome.compile_resources(
    'showtime',
    configure_file(
        input: 'showtime.gresource.xml.in',
        output: 'showtime.gresource.xml',
        configuration: conf,
    ),
    source_dir: [
        meson.current_source_dir(),
        meson.current_source_dir() / 'icon',
        # the compiled ui/*.ui files
        meson.current_build_dir(),
    ],
    gresource_bundle: true,
    install: true,
    install_dir: pkgdatadir,
    dependencies: blueprints,
)
