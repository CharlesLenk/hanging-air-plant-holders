from scad_export.export import export
from scad_export.exportable import Folder, Model

files=Folder(
    name='scad_export/hanging_air_plant_holders',
    contents=[
        Folder(
            name='holders',
            contents=[Model(name='holder_{}'.format(name), file_name='holder_{}_{}'.format(name, height), height=height) for height in range(65, 96, 15)
                        for name in ['cube', 'double_cube', 'diamond', 'teardrop']]
        ),
        Folder(
            name='hooks',
            contents=[
                Model(name='s_hook'),
                Model(name='s_hook_open_side'),
                Model(name='s_hook_closed_side')
            ]
        )
    ]
)

export(files)
