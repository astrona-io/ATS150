# The lab's own checks. check.py runs this file with wants(), answer(),
# read(), stat(), student_shell() and the other helpers defined.
USER = 'orion-150'


def account_field(index):
    entry = command(['getent', 'passwd', USER], success=False).stdout.strip().split(':')
    assert len(entry) == 7, 'The user ' + USER + ' does not exist'
    return entry[index]


if wants('account'):
    assert user_exists(USER), 'The user ' + USER + ' does not exist'
    assert account_field(5) == '/home/' + USER, 'The home folder of ' + USER + ' is not /home/' + USER
    assert account_field(6) == '/bin/bash', 'The login shell of ' + USER + ' is not /bin/bash'
    assert is_directory('/home/' + USER), 'The folder /home/' + USER + ' does not exist'
    assert stat('/home/' + USER, '%U') == USER, '/home/' + USER + ' is not owned by ' + USER

if wants('password'):
    assert user_exists(USER), 'The user ' + USER + ' does not exist'
    status = command(['sudo', 'passwd', '-S', USER], success=False).stdout.split()
    assert len(status) > 1 and status[1] == 'P', USER + ' has no usable password'

if wants('sudo-group'):
    assert user_exists(USER), 'The user ' + USER + ' does not exist'
    assert 'sudo' in groups_of(USER), USER + ' is not a member of the sudo group'

if wants('uid-answer'):
    assert user_exists(USER), 'The user ' + USER + ' does not exist'
    require_workspace()
    uid = command(['id', '-u', USER]).stdout.strip()
    assert answer('uid.txt') == uid, 'uid.txt does not hold the user ID of ' + USER
