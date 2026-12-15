# RHEL 9 CIS

Configure RHEL 9 machine to be CIS compliant.

# Requirements
------------
You should carefully read through the remediation tasks to make sure these changes will not break your systems before running the playbooks.

# Role Variables
--------------
Refer defaults/main.yml for more info on role variables defined.

# Installation
--------------

```sh
$ yum install ansible,git -y
$ git clone ssh://git@gitlab.consulting.redhat.com:2222/tsel/tsel-rhel8-cis.git
```

# Dependencies
--------------
Ansible latest

# Example Playbook
--------------
```sh
- name: Execute CIS Benchmark Scan for RHEL 9
  include_role:
    name: rhel-9-scanning
  tags: always
```

# Tags
--------------
Some of the example tags are
```sh
ansible-playbook playbook-rhel9scanning.yml --tags rule-1.1.1.1
ansible-playbook playbook-rhel9scanning.yml --tags rhel9
ansible-playbook playbook-rhel9scanning.yml --tags level2
ansible-playbook playbook-rhel9scanning.yml --tags section3
```

# License
------------------
All rights reserved.

# Author Information
------------------
None
