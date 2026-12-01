# The lab's own checks. check.py runs this file with wants(), answer(),
# read(), stat(), student_shell() and the other helpers defined.
def mode_of(name):
    path = WORKSPACE + '/' + name
    assert exists(path), 'Missing ' + path
    return stat(path, '%a')


if wants('launch-script'):
    require_workspace()
    assert mode_of('launch.sh') == '755', 'launch.sh does not have the mode 755 (rwxr-xr-x)'
    assert 'Launch checks passed' in read(WORKSPACE + '/launch.sh'), 'launch.sh was changed'

if wants('secrets-file'):
    require_workspace()
    assert mode_of('secrets.env') == '600', 'secrets.env does not have the mode 600 (rw-------)'
    assert stat(WORKSPACE + '/secrets.env', '%U') == STUDENT, 'secrets.env is not owned by student'

if wants('keys-folder'):
    require_workspace()
    assert is_directory(WORKSPACE + '/keys'), 'keys is not a folder'
    assert mode_of('keys') == '700', 'The folder keys does not have the mode 700 (rwx------)'
