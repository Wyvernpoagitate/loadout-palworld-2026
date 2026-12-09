"""Named sample presets. Values are examples for the write-up."""

PRESETS = {
    'Breeding Planner': 'Palworld entry called Breeding Planner.',
    'Work Suitability': 'Work Suitability for Palworld.',
    'Paldex Tracker fzu': 'Palworld entry called Paldex Tracker fzu.',
}


def names():
    return list(PRESETS)


def get(name):
    return PRESETS[name]
# cbrx-b421
