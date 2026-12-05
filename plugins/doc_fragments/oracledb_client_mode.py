# -*- coding: utf-8 -*-
# Option client_mode of the modules with a database connection
# (plugins/module_utils/oracledb_connect.py).
from __future__ import absolute_import, division, print_function

__metaclass__ = type


class ModuleDocFragment(object):
    DOCUMENTATION = r'''
options:
    client_mode:
        description:
            - The mode of python-oracledb for the database connection.
            - V(thick) uses the Oracle Client libraries of C(ORACLE_HOME) or
              C(LD_LIBRARY_PATH). Connections with an Oracle wallet and the settings
              of C(sqlnet.ora) are supported.
            - V(thin) needs no Oracle Client libraries, e.g. to run the module on the
              Ansible controller with C(delegate_to). It connects to Oracle Database
              12.1 and later, needs a user and password (no Oracle wallet) and does
              not support Native Network Encryption (use TLS instead). Most settings
              of C(sqlnet.ora) are ignored.
            - python-oracledb must be installed for the Python on the host that runs
              the module.
        type: str
        choices: [thick, thin]
        default: thick
        version_added: "5.2.0"
'''
