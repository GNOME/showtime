blueprint_names = [
    'options',
    'shortcuts-dialog',
    'sound-options',
    'window',
]

blueprint_files = []
ui_files = []

foreach name : blueprint_names
    blueprint_files += [name + '.blp']
    ui_files += [name + '.ui']
endforeach

blueprints = custom_target(
    'blueprints',
    input: files(blueprint_files),
    # This is the reason this file exists separately. output doesn't accept path separators
    output: ui_files,
    command: [
        find_program('blueprint-compiler'),
        'batch-compile',
        '--minify',
        meson.current_build_dir(),
        '@CURRENT_SOURCE_DIR@',
        '@INPUT@',
     ],
)
