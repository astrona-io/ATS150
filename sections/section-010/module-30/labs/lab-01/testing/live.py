# The lab's own checks. check.py runs this file with wants(), answer(),
# read(), stat(), student_shell() and the other helpers defined.
GROUP = 'crew-150'
FOLDER = '/srv/crew-150'
MANIFEST = FOLDER + '/manifest.txt'


def require_group():
    assert command(['getent', 'group', GROUP], success=False).returncode == 0, \
        'The group ' + GROUP + ' does not exist'


if wants('crew-group'):
    require_group()
    for member in (STUDENT, 'vega-150'):
        assert GROUP in groups_of(member), member + ' is not a member of ' + GROUP

if wants('shared-folder'):
    require_group()
    assert is_directory(FOLDER), 'The folder ' + FOLDER + ' does not exist'
    assert stat(FOLDER, '%U') == 'root', FOLDER + ' is not owned by root'
    assert stat(FOLDER, '%G') == GROUP, 'The group of ' + FOLDER + ' is not ' + GROUP
    assert stat(FOLDER, '%a') == '2770', FOLDER + ' does not have the mode 2770 (rwxrws---)'

if wants('umask'):
    lines = student_shell('umask', interactive=True).stdout.split()
    assert lines and lines[-1] == '0007', 'A new bash shell of student does not start with the umask 0007'

if wants('manifest'):
    require_group()
    assert exists(MANIFEST), 'Missing ' + MANIFEST
    assert 'Fuel 1500' in read(MANIFEST), 'manifest.txt does not hold the line Fuel 1500'
    assert stat(MANIFEST, '%U') == STUDENT, 'manifest.txt is not owned by student'
    assert stat(MANIFEST, '%G') == GROUP, 'The group of manifest.txt is not ' + GROUP
    assert stat(MANIFEST, '%a') == '660', 'manifest.txt does not have the mode 660 (rw-rw----)'
