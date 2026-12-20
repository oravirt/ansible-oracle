=============================================
opitzconsulting.ansible\_oracle Release Notes
=============================================

.. contents:: Topics

v5.4.0
======

Minor Changes
-------------

- example rac: standalone execution-environment.yml with the collection from Ansible Galaxy (oravirt#777)
- execution environment: new runtime image (execution-environment.yml) with the collection, Java and pexpect for the download of patches with AutoUpgrade on the Ansible controller, build with task docker:ee:build, push/pull to an own registry with EE_IMAGE (doc/guides/container.adoc) (oravirt#777)
- release: build_release.sh -m ee -u (task release:ee -- -u -t <tag>) rebuilds the execution environment of an existing release with the definition of master as <version>-<revision>, e.g. for security fixes (oravirt#777)
- release: new mode build_release.sh -m ee (task release:ee) and workflow Deploy Execution Environment, push the execution environment of a release to ghcr.io/<gh user>/ansible-oracle-ee (oravirt#777)
- renovate: update container-registry.oracle.com/os/oraclelinux from 9 to 10 (oravirt#781)
- renovate: update docker.io/floryn90/hugo from 0.172.3 to 0.172.4 (oravirt#776)
- renovate: update docker/login-action from 3.7.0 to 4.8.0 (oravirt#782)
- renovate: update ghcr.io/puppeteer/puppeteer from 26.2.0 to 26.3.0 (oravirt#775)
- renovate: update python from 3.11.18 to 3.15.3 (oravirt#779)
- renovate: update sass/dart-sass from 1.108.2 to 1.109.0 (oravirt#780)

Removed Features (previously deprecated)
----------------------------------------

- docker: removed the outdated docker/Dockerfile and docker/docker-compose.yml (Ansible 8.6.1, Debian buster), replaced by the execution environment (doc/guides/container.adoc) (oravirt#777)

Bugfixes
--------

- ahf: the query of the installed version, the check of the TFA daemon and the reading of the Compliance autoruns run in check mode (the result decides about installation/upgrade and start of TFA); installation/upgrade (extract, signature, setup) is skipped in check mode with an info message, the configuration is skipped in check mode if AHF is not installed yet (oravirt#771)
- autoupgrade: skip copying autoupgrade.jar in check mode when the download of the jar would only happen in the real run (oravirt#771)
- autoupgrade: skip renaming Gold Images in check mode, because AutoUpgrade does not download in check mode (patches_info.json does not exist) (oravirt#771)
- autoupgrade: the AutoUpgrade runs (analyze, fixups, deploy) are always skipped in check mode (info message for analyze/fixups of pending PDBs and for a resumed deploy); the asserts of their results (checklist, prechecks, PDBs after deploy, no unfinished deploy if the recovery data would be cleared) are skipped then, the asserts of the database state stay active; installation and configuration (keystore, config files) are skipped with an info message if AutoUpgrade is not installed yet (directories are missing) (oravirt#771)
- autoupgrade: the check of the Python module pexpect runs in check mode (expect does not support check mode, the assert failed) (oravirt#771)
- autoupgrade: the connection check to Oracle (proxy_check, uri HEAD) runs in check mode (oravirt#771)
- autoupgrade: the credential check of the keystore (expect with list/exit, read-only), java -version and the version query run in check mode (the version query only if the jar already exists); the assert of the credentials is skipped in check mode if no output exists (keystore is created in the same run) (oravirt#771)
- oracle_facts: return the same facts in check mode as in normal mode (the module is read-only, the early exit without facts was removed) (oravirt#771)
- oradb_manage_db: a pending Out-of-Place switch of the ORACLE_HOME (database and listener) is visible in check mode; the reading tasks (srvctl config/status, ORACLE_HOME of the running instance and listener, release and location of SPFile of the ORACLE_HOMEs) run in check mode, the writing tasks are reported as changed or skipped; SEHA: no evaluation of the node of the instance in check mode (oravirt#771)
- oradb_manage_wallet: listing of credentials and wallet contents (mkstore/orapki) is read-only, runs in check mode and is never reported as changed; typo in task names fixed (oravirt#771)
- oradb_rman, oradb_manage_wallet: listing/display of wallet contents is skipped if the wallet does not exist yet (check mode before the first run); missing output is handled (oravirt#771)
- oradb_rman: listing of wallet contents runs in check mode (oravirt#771)
- orahost_meta: read-only tasks (PAGE_SIZE, Hugepagesize, kernel.sem) now run in check mode (oravirt#771)
- orahost_meta: skip the kdump check on hosts without systemd, e.g. localhost in a container for the download with AutoUpgrade (oravirt#777)
- pyoracledb: pass an empty extra_args to pip if there are no options (pip reports always changed in check mode for non-empty extra_args) (oravirt#771)
- website: build with Dart Sass 1.x in docker/hugo, Dart Sass 2.x of the hugo image removed @import and red() which Docsy 0.15 and Bootstrap 5.3 use (oravirt#778)

v5.3.0
======

Minor Changes
-------------

- autoupgrade: ansible_become and ansible_become_user in the host_vars of autoupgrade_local_host are honoured for the tasks on the Ansible controller (oravirt#769)
- autoupgrade: autoupgrade_local_home defaults to the home directory of the become user on autoupgrade_local_host (determined with getent), otherwise to HOME of the Ansible user as before (oravirt#769)
- autoupgrade: doc/guides/autoupgrade.adoc has a new section Configuration with the variables per use case, examples and a checklist (oravirt#769)
- autoupgrade: new checks fail before the first task on the Ansible controller, when AutoUpgrade would run as root or autoupgrade_local_become_user conflicts with the become settings in the host_vars of autoupgrade_local_host (oravirt#769)
- autoupgrade: new variable autoupgrade_local_become_user - run the tasks on the Ansible controller as another OS user (become), the hard-coded become false was removed (oravirt#769)
- autoupgrade: new variable autoupgrade_local_host (default localhost) - inventory hostname of the Ansible controller, all local tasks are delegated to it so that its host_vars apply (oravirt#769)
- renovate: update docker.io/floryn90/hugo from 0.171.2 to 0.172.0 (oravirt#767)
- renovate: update ghcr.io/puppeteer/puppeteer from 26.0.0 to 26.1.0 (oravirt#768)
- renovate: update opitzconsulting/oracle-scripts/ocenv from 2026.0324.080048 to 2026.1207.110504 (oravirt#764)

v5.2.0
======

Minor Changes
-------------

- modules: new option client_mode (thick, thin) for all modules with a database connection except oracle_db (uses sqlplus). client_mode=thin uses python-oracledb in thin mode without Oracle Client libraries, e.g. to run the modules on the Ansible controller with delegate_to (needs user and password, no Oracle wallet and no Native Network Encryption) (oravirt#757)
- molecule: scenario download downloads autoupgrade.jar from Oracle into the container (/u01/stage) instead of copying it from MOLECULE_SW_DIR (/vagrant), which does not contain it on an initial setup (oravirt#760)
- molecule: scenario download downloads the missing gold images for all other scenarios with AutoUpgrade into MOLECULE_SW_DIR (/vagrant) (oravirt#753)
- oracle_db: runs its SQL with sqlplus of oracle_home and no longer needs python-oracledb. Every statement runs in its own sqlplus session as SYS with SYSDBA over the listener, the password is passed with stdin. With orasw_meta_db_module_host set, the role pyoracledb is only needed on database servers with oraasm_manage_diskgroups (oracle_asmdg) (oravirt#757)
- oradb_manage_db - Out-of-place patching (switch of oracle_databases[].home) for SEHA databases (oracle_db_type SEHA). The switch runs once on the primary node, datapatch on the node with the running instance. (oravirt#748)
- orasw_meta: new variable orasw_meta_db_module_host (default empty). When set (e.g. localhost), the roles oradb_facts and oradb_manage_* delegate the tasks of the SQL modules to this host with client_mode=thin, so python-oracledb is not needed on the database server for these roles. oracle_db (needs no python-oracledb) and oracle_asmdg still run on the database server (see doc/guides/db_modules_controller.adoc) (oravirt#757)
- renovate: update black from 26.10.1 to 26.12.0 (oravirt#759)
- renovate: update docker.io/floryn90/hugo from 0.171.0 to 0.171.1 (oravirt#762)
- renovate: update ghcr.io/puppeteer/puppeteer from 25.19.0 to 26.0.0 (oravirt#751)
- renovate: update molecule from 26.11.1 to 26.12.0 (oravirt#752)
- renovate: update xmltodict from 1.0.5 to 1.0.6 (oravirt#755)
- shell.nix: recreate venvs below .venv when the requirements file or the Python interpreter changed (oravirt#754)

Bugfixes
--------

- common: gnupg2 is installed before the GPG key of the EPEL repository is imported. rpm_key needs gpg on the target with ansible-core 2.19 (Failed to find required executable gpg2), the OL10 container image of molecule has no gnupg2 (oravirt#748)
- oracle_db - RAC database without option sid uses the instance of the local node instead of calling srvctl with instance None. (oravirt#758)
- oracle_db - restart of a RAC database starts all instances again, not only the local instance. (oravirt#758)
- oracle_db - the check for spfile parameters that need a restart compares only the values of the connected instance (sid = instance name or ``*``), a RAC database is no longer restarted every time. (oravirt#758)
- oracle_db - the check for spfile parameters that need a restart ignores ``local_listener='-oraagent-dummy-'``, the value is set at runtime by the oraagent of Grid Infrastructure or Oracle Restart. (oravirt#758)
- oraswgi_install: runcluvfy.yml failed for Grid Infrastructure (cluster) with 'dict object has no attribute stat'. The check for runcluvfy.sh of oracle_home_gi (Oracle Restart) is evaluated only when the stat task was not skipped. (oravirt#748)

v5.1.0
======

Minor Changes
-------------

- .yamllint: make config compatible with ansible-lint yaml rule (octal-values, braces, comments) and quote implicit octal file modes (oravirt#746)
- autoupgrade: Gold Images of Grid Infrastructure are renamed to ``autoupgrade_download_gold_image_prefix_gi`` (default ``gi_goldimage_``) + release, e.g. ``gi_goldimage_26_04.zip``, with the symlink ``gi_goldimage_26_latest.zip`` (``autoupgrade_download_gold_image_latest``). Before, they were renamed like database Gold Images to ``db_home_<release>.zip`` and collided with them (oravirt#743)
- doc: ASM Filter Driver (``device_persistence: asmfd``) is desupported by Oracle with 26ai and not supported by ansible-oracle for Oracle Restart and Grid Infrastructure 26ai (featurelist, see doc/guides/breaking_changes.adoc) (oravirt#743)
- example: MRP added to autoupgrade_download_patches in beginner and dataguard, so Gold Images contain the MRP in addition to the RU (oravirt#732)
- example: new example restart with Oracle Restart 26ai, ASM disks with udev and Gold Images of Grid Infrastructure and database from AutoUpgrade (doc/guides/restart.adoc) (oravirt#743)
- molecule: new task 'task start S=<scenario>' (tools/start.sh) starts the stopped containers of a scenario again, e.g. after a restart of WSL/docker, and runs start.yml of the scenario if it exists. start.yml of the scenario rac attaches the loop devices of the ASM disks again, restarts the Clusterware stack and waits for the RAC databases (oravirt#726)
- oradb_manage_db, oraswdb_install, orasw_meta: new oracle_db_type SEHA (Standard Edition High Availability). The SE2 home is installed on every node of the Grid Infrastructure cluster, dbca creates the Single Instance database on the 1st node, all nodes of the cluster and the password file in ASM are configured. local_listener needs an alias per node (template tnsnameslistener, tnsnames_installed) and an entry in init_parameters, this is asserted. Tested in the molecule scenario seha (Grid Infrastructure 26ai, Oracle Database 19c) (oravirt#745)
- orahost: install the required packages of the official lists of Oracle on RHEL/OL 8 and 9 (``oracle_packages_el8``, ``oracle_packages_el9``, Grid Infrastructure Installation and Upgrade Guide 26ai). Before, no packages for Oracle were installed on RHEL/OL 8 and 9, e.g. ``compat-openssl11`` was missing for the prerequisite checks of Grid Infrastructure 26ai (oravirt#743)
- oraswgi_install: Oracle Restart uses ``runcluvfy.sh`` of the unpacked installation media in ``oracle_home_gi`` for ``cluvfy stage -pre hacfg``, when the standalone CVU (role oracluvfy) is not available and ``oracle_sw_copy`` is false. AutoUpgrade does not download the standalone CVU as a file (oravirt#743)
- oraswgi_install: stop with an assert, when ``device_persistence: asmfd`` is used with Grid Infrastructure / Oracle Restart 26ai. The ASM Filter Driver is desupported by Oracle with 26ai (see doc/guides/breaking_changes.adoc) (oravirt#743)
- renovate: update ansible-doctor from 8.4.4 to 8.4.5 (oravirt#737)
- renovate: update ansible-lint from 26.11.0 to 26.11.1 (oravirt#738)
- renovate: update ansible-navigator from 26.11.0 to 26.11.1 (oravirt#739)
- renovate: update antsibull-changelog from 0.37.0 to 0.38.0 (oravirt#735)
- renovate: update docker.io/floryn90/hugo from 0.170.0 to 0.170.1 (oravirt#725)
- renovate: update ghcr.io/puppeteer/puppeteer from 25.18.1 to 25.19.0 (oravirt#741)
- renovate: update molecule from 26.11.0 to 26.11.1 (oravirt#740)
- renovate: update oracledb from 26.1.0 to 26.2.0 (oravirt#736)

Bugfixes
--------

- oracle_db: state started and restarted failed for a Single Instance database in a cluster (type SINGLE in the Clusterware, e.g. Standard Edition High Availability) with PRCD-1035 (srvctl status instance, #742). The module uses srvctl ... database for the type SINGLE and no -node for the start, the Clusterware selects the node (oravirt#745)
- oracle_parameter: values with ``:`` were not enclosed in single quotes, e.g. ``local_listener`` with ``<hostname>:1521`` and a hostname without ``-`` or ``.`` failed with ORA-00922 (oravirt#743)
- oradb_facts: an unreachable database of a standby configuration (db_standby_config) fails the play, when the member is not a physical standby (e.g. the primary after dbca). Before, the state was set to unreachable without an error and roles like oradb_manage_parameters skipped the database silently (dg_broker_start not set). The fail message shows the connection data and the error, oradb_facts_ignore_unreachable: true disables the fail (oravirt#733)
- oradb_manage_db: task 'listener | Start/Reload Listener' is idempotent now. The listener is only reloaded when listener.ora differs from the state at the last start/reload (sha256 stamp file next to listener.ora) (oravirt#730)
- oradb_rman: autofs is only restarted when /etc/auto.master was changed (oravirt#729)
- oradb_rman: fixed 'NoneType has no len()' in rman_backup.cfg.j2 when no RMAN catalog is configured (oravirt#727)
- oradb_standby: Flashback Database on a physical standby fails with ORA-38788 on a primary without activity. A log switch is executed on the primary and the standby has to apply it before FLASHBACK ON (oravirt#734)
- orahost: ``kernel.panic`` was missing in ``oracle_sysctl``. The prerequisite checks of Grid Infrastructure 26ai failed with PRVG-1205. New default ``kernel.panic = 10`` (minimum value of Oracle) (oravirt#743)
- orahost: task 'Disable Transparent Hugepages (runtime)' is idempotent now, it only reports changed when Transparent Hugepages were not already disabled (oravirt#728)
- orahost: task 'Disable selinux (runtime)' is idempotent now, setenforce is only executed when SELinux is in enforcing mode (oravirt#731)

v5.0.0
======

Release Summary
---------------

This is by far the most extensive release since the project began.

The release contains numerous breaking changes. They are described in the
documentation. Please read it carefully before updating an existing
environment.

All issues known over the past years have been resolved with release 5.0.0.

The majority of the code was developed with the help of Claude.

Major Changes
-------------

- Support for ansible-core 2.19 (see doc/guides/breaking_changes.adoc) (oravirt#670)
- ahf: new role for the installation and configuration of Oracle Autonomous Health Framework (AHF) incl. registration as AHF Fleet Insights client, see doc/guides/ahf.adoc (oravirt#704)
- ahf_fleet_insights: new role for the installation of Oracle AHF Fleet Insights as central web interface for AHF data, see doc/guides/ahf.adoc (oravirt#704)
- ansible-core 2.16 is the new minimal version of ansible-oracle (requires_ansible in meta/runtime.yml, min_ansible_version of all roles) (oravirt#656)
- oracle_crs_listener: new module in opitzconsulting.ansible_oracle, replaces ibre5041.ansible_oracle_modules.oracle_crs_listener in oradb_manage_db. The dependency ibre5041.ansible_oracle_modules is removed from galaxy.yml. (oravirt#687)
- oracle_crs_listener: srvctl add/modify listener is executed with srvctl of the ORACLE_HOME of the listener (srvctl of a newer GI home fails with PRCN-3018 for a listener in an older database home) (oravirt#687)
- oracle_crs_listener: state present adds/modifies and starts the listener (same as started), a disabled listener is not started. state stopped adds a listener without starting it (oravirt#687)
- oracle_crs_listener: the GI home is always crs_home from /etc/oracle/olr.loc, there is no option crs_home (oravirt#687)

Minor Changes
-------------

- New setting `firewall_open_listener_ports` to open Listener ports on the OS firewall. (oravirt#666)
- New variable `oracle_extra_firewall_ports` to open additional ports on the OS firewall. (oravirt#666)
- ahf: new variable ahf_fleet_insights_manage - false keeps the registration in AHF Fleet Insights unchanged (no registration, no deregistration) (oravirt#710)
- all roles: boolean variables from the inventory are evaluated with '| bool' in conditionals, strings like 'yes' or -e var=false work with ansible-core 2.19 (oravirt#670)
- ansible-doctor: new version 8.4.3 (oravirt#652)
- ansible-doctor: render all READMEs with new version (oravirt#652)
- autoupgrade: autoupgrade_download_gold_image_latest creates a symlink to the latest renamed Gold Image of each release (e.g. db_home_26_latest.zip -> db_home_26.04.zip). The symlink is changed only, when a newer Gold Image exists (oravirt#665)
- doc: featurelist with Data Guard (Single Instance without Oracle Restart) and Out-of-Place Patching (Single Instance without and with Oracle Restart), terms Oracle Restart, Grid Infrastructure (cluster) and RAC, Grid Infrastructure for a Cluster is marked as not tested (oravirt#705)
- doc: guide doc/guides/rman.adoc for RMAN backups with oradb_rman and rman_backup.sh (oravirt#685)
- doc: new guide doc/guides/standby_databases.adoc for standby databases (Data Guard, Dbvisit) - inventory structure, creation of standby databases, broker configuration (oravirt#65) (oravirt#684)
- example, molecule: the environment variable for the My Oracle Support user is renamed from MOS_LOGIN to MOS_USERNAME. The inventory variable mos_login is unchanged. (oravirt#704)
- example: Data Guard Guide with 2 VMs on Hyper-V, Oracle AI Database 26ai and installation media with NFS from the 1st VM (oravirt#65) (oravirt#684)
- example: Data Guard Guide with RMAN backups to an NFS share of the 1st VM, weekly level 0 and hourly archivelog backups on the current primary (oravirt#65) (oravirt#685)
- example: Oracle Release Updates (RU and RU-1 of 19c and 26ai) in oracle_ru.yml of the examples beginner and dataguard, updated by renovate, used in autoupgrade_download_patches and db_homes_config (oravirt#721)
- manage_db.yml: role oradb_standby after oradb_manage_parameters, only when db_standby_config is not empty (oravirt#65) (oravirt#684)
- module_utils oracledb_connect: new shared connection handling with python-oracledb in thick mode (wallet, sysdba, sysasm) for the modules (oravirt#670)
- module_utils: new oracle_identifier with the handling of identifiers in double quotes, used by oracle_job and oracle_profile (oravirt#670)
- molecule rac: side_effect.yml with Out-of-Place Patching of Grid Infrastructure (26.03 => 26.04), PDB ORCLPDB1, wallet and module tests on the 1st node (mt_hosts in shared_config/module_tests/module_tests.yml); verify.yml uses the running home of Grid Infrastructure (oravirt#707)
- molecule: Taskfile - option C=false for task module-test to skip the reinstallation of the collection (oravirt#671)
- molecule: dataguard - side-effect with switchover tests (DB1_SITE1 => DB1_SITE2 => DB1_SITE1), roles and tempfiles of the new primary (oravirt#65) (oravirt#684)
- molecule: dbfs - test for oracle_profile idempotence with all limits set to DEFAULT, UNLIMITED and NULL (oravirt#564) (oravirt#671)
- molecule: dbfs - tests for oracle_profile with '/' in the profile name, with and without double quotes (oravirt#566) (oravirt#671)
- molecule: dbfs - tests for oracle_tablespace grow and shrink the autoextend nextsize/maxsize with units in lower case (k, m, g) and check the documented limits (size of existing files is not changed, k and unlimited are not detected) (oravirt#671)
- molecule: dbfs-ol10 - same as dbfs on OL10 (Oracle AI Database 26ai, CDB DB1 with PDB ORCLPDB, module tests in side_effect), task module-test S=dbfs-ol10 (oravirt#671)
- molecule: extensions/.env.yml is replaced by extensions/.env with KEY=VALUE lines (shell syntax). The Taskfile and tools/regression.sh load it with tools/load_env.sh, the wrapper tools/molecule.sh calls molecule with the variables of the file. Variables of the environment have precedence. (oravirt#704)
- molecule: has-ol9 - module tests instead of the 2nd run of swgi/manage_db in side_effect (use task idempotence), wallet and tnsnames.ora for ORCLPDB1, 3 spare ASM disks (molecule_asm_spare_disks) for the tests, new tests for oracle_asmdg and oracle_services with Grid Infrastructure (oravirt#671)
- molecule: module tests - an error outside of a check aborts only the tests of the module (failed check <module>.aborted), the result file and the summary are written always, new summary per module, the result file contains module and status of every check (oravirt#671)
- molecule: module tests record the runtime per module - column time in the summary per module, <label>.durations.json next to the result file, section 'Module test durations' (slowest first) in summary.md of the regression tests (oravirt#709)
- molecule: new scenario dataguard - Data Guard on OL10 with Oracle AI Database 26ai, 2 containers dataguard-1 (primary) and dataguard-2 (standby), only the primary database is created at the moment (oravirt#65) (oravirt#684)
- molecule: new scenario has-ol9 for Oracle Restart 26ai with ASM and Oracle Database 19c on Oracle Linux 9 (ASM disks are files in the container) (oravirt#670)
- molecule: new scenario rac for Grid Infrastructure 26ai as 2 node cluster on Oracle Linux 9 (ASM disks are loop devices on shared sparse files) (oravirt#707)
- molecule: scenario dataguard checks Flashback Database of the standby database before and after the switchovers (oravirt#713)
- molecule: task converge and task test reinstall the collection from the repository (molecule installs it only after a version change), C=false skips it (oravirt#684)
- molecule: the module tests are shared by the scenarios dbfs and has-ol9 (extensions/molecule/shared_config/module_tests), the scenario specific variables and known bugs are in <scenario>/module_tests.yml, task module-test S=has-ol9 (oravirt#671)
- oraasm_manage_diskgroups: new attributes failure_group and quorum for disk in asm_diskgroups (oravirt#444) (oravirt#675)
- oracle_asmdg: disks can be a dictionary with disk, failure_group and quorum to create disks in (quorum) failure groups. The failure group of an existing disk is not changed, the module returns a warning (oravirt#444) (oravirt#675)
- oracle_asmdg: migrated from cx_Oracle to python-oracledb (thick mode). The module requires python-oracledb, e.g. installed with the role pyoracledb. Not tested against ASM yet (oravirt#670)
- oracle_asmvol: migrated from cx_Oracle to python-oracledb (thick mode). The module requires python-oracledb, e.g. installed with the role pyoracledb. Not tested against ASM yet (oravirt#670)
- oracle_awr: migrated from cx_Oracle to python-oracledb (thick mode). The module requires python-oracledb, e.g. installed with the role pyoracledb (oravirt#670)
- oracle_datapatch: removed the commented out cx_Oracle code and the unused variable cursor. The module does not use a database driver, only sqlplus and datapatch (oravirt#670)
- oracle_db: migrated from cx_Oracle to python-oracledb (thick mode). The module requires python-oracledb, e.g. installed with the role pyoracledb. The module checks python-oracledb and the Oracle Client libraries before dbca is started (oravirt#670)
- oracle_db: new option ignore_prereq_failure (dbca -ignorePrereqFailure) (oravirt#707)
- oracle_directory: migrated from cx_Oracle to python-oracledb (thick mode). The module requires python-oracledb, e.g. installed with the role pyoracledb (oravirt#670)
- oracle_facts: migrated from cx_Oracle to python-oracledb (thick mode). The module requires python-oracledb, e.g. installed with the role pyoracledb (oravirt#670)
- oracle_grants: migrated from cx_Oracle to python-oracledb (thick mode). The module requires python-oracledb, e.g. installed with the role pyoracledb (oravirt#670)
- oracle_grants: the grantee (schema, role), roles in grants, owner and object in object_privs and the directory in directory_privs can be in double quotes (case sensitive). An object without owner is in the current schema of the connection, sys. is optional for directory_privs. (oravirt#670)
- oracle_job: a part of job_name in double quotes is case sensitive like in SQL (e.g. SYSTEM."My_Job"), parts without quotes are converted to uppercase unless convert_to_upper=false (oravirt#670)
- oracle_job: migrated from cx_Oracle to python-oracledb (thick mode). The module requires python-oracledb, e.g. installed with the role pyoracledb (oravirt#670)
- oracle_jobclass: migrated from cx_Oracle to python-oracledb (thick mode). The module requires python-oracledb, e.g. installed with the role pyoracledb (oravirt#670)
- oracle_jobschedule: migrated from cx_Oracle to python-oracledb (thick mode). The module requires python-oracledb, e.g. installed with the role pyoracledb (oravirt#670)
- oracle_jobwindow: migrated from cx_Oracle to python-oracledb (thick mode). The module requires python-oracledb, e.g. installed with the role pyoracledb (oravirt#670)
- oracle_ldapuser: migrated from cx_Oracle to python-oracledb (thick mode). The module requires python-oracledb, e.g. installed with the role pyoracledb. Not tested against a database (no LDAP server in the test environment) (oravirt#670)
- oracle_parameter: migrated from cx_Oracle to python-oracledb (thick mode). The module requires python-oracledb, e.g. installed with the role pyoracledb (oravirt#670)
- oracle_pdb: migrated from cx_Oracle to python-oracledb (thick mode). The module requires python-oracledb, e.g. installed with the role pyoracledb (oravirt#670)
- oracle_privs: migrated from cx_Oracle to python-oracledb (thick mode). The module requires python-oracledb, e.g. installed with the role pyoracledb (oravirt#670)
- oracle_privs: names in double quotes are case sensitive in roles, objs (owner and object, also with the wildcard %) and for a role in privs, so case sensitive and upper case names can be mixed. convert_to_upper works as before for names without quotes. (oravirt#670)
- oracle_profile: migrated from cx_Oracle to python-oracledb (thick mode). The module requires python-oracledb, e.g. installed with the role pyoracledb (oravirt#670)
- oracle_redo: migrated from cx_Oracle to python-oracledb (thick mode). The module requires python-oracledb, e.g. installed with the role pyoracledb (oravirt#670)
- oracle_role: migrated from cx_Oracle to python-oracledb (thick mode). The module requires python-oracledb, e.g. installed with the role pyoracledb (oravirt#670)
- oracle_rsrc_consgroup: migrated from cx_Oracle to python-oracledb (thick mode). The module requires python-oracledb, e.g. installed with the role pyoracledb (oravirt#670)
- oracle_services: migrated from cx_Oracle to python-oracledb (thick mode). Without Grid Infrastructure the module requires python-oracledb, e.g. installed with the role pyoracledb. With Grid Infrastructure only srvctl is used (oravirt#670)
- oracle_sql: migrated from cx_Oracle to python-oracledb (thick mode). The module requires python-oracledb, e.g. installed with the role pyoracledb (oravirt#670)
- oracle_stats_prefs: migrated from cx_Oracle to python-oracledb (thick mode). The module requires python-oracledb, e.g. installed with the role pyoracledb (oravirt#670)
- oracle_tablespace: migrated from cx_Oracle to python-oracledb (thick mode). The module requires python-oracledb, e.g. installed with the role pyoracledb (oravirt#670)
- oracle_user: migrated from cx_Oracle to python-oracledb (thick mode). The module requires python-oracledb, e.g. installed with the role pyoracledb (oravirt#670)
- oracle_user: new options quotas (list of tablespace/size) and quotas_mode (append/enforce) to manage the tablespace quotas of a user. With quotas, the default_tablespace gets no automatic quota unlimited, see doc/guides/breaking_changes.adoc (oravirt#312) (oravirt#673)
- oradb_facts: database_role in oracledb_facts, state is standby (not present) for a database with a role other than PRIMARY => roles checking state present skip a standby database, an unreachable database of db_standby_config does not fail (oravirt#65) (oravirt#684)
- oradb_manage_db: Out-of-Place Patching (switch of the ORACLE_HOME) for Single Instance databases with Oracle Restart. Stop/start with srvctl, srvctl modify database -oraclehome (and -spfile/-pwfile, when copied), start with the start option of the resource, datapatch for the role PRIMARY only. Grid Infrastructure for a Cluster, RAC and RAC One Node are not supported (see doc/guides/out_of_place_patching.adoc) (oravirt#705)
- oradb_manage_db: databases and listeners started outside of systemd are attached to their unit by oracle-adopt.timer, so they are stopped cleanly during a shutdown of the server (oravirt#265) (oravirt#676)
- oradb_manage_db: init_parameters with sid other than '*' are not passed to dbca by default (oravirt/ansible-oracle#677) (oravirt#682)
- oradb_manage_db: missing directories of a database in a standby configuration are created before dbca (e.g. dg_broker_config_file1/2 for dg_broker_start on the primary) (oravirt#65) (oravirt#684)
- oradb_manage_db: new variable oradb_manage_db_dbca_ignore_prereq_failure, default from gi_ignoreprereq (oravirt#707)
- oradb_manage_db: oracle_db (dbca) is not executed for a standby database of db_standby_config, systemd unit with ORACLE_START_MODE=auto opens only a PRIMARY database, the unit of a database in db_standby_config is started only when the SPFile exists (oravirt#65) (oravirt#684)
- oradb_manage_db: repair of failed systemd units (reset-failed, start) for databases in OPEN or physical standby databases in MOUNT (state from oradb_facts) (oravirt#65) (oravirt#684)
- oradb_manage_db: the GI / Oracle Restart home of a listener with use_gi_home in listener_installed is crs_home from /etc/oracle/olr.loc (oravirt#687)
- oradb_manage_db: the systemd unit of a standby database is enabled, but not started (database may not exist or be damaged), warning when the instance is not running (oravirt#65) (oravirt#684)
- oradb_manage_db: the systemd units read the ORACLE_HOME of a database from /etc/oratab, the stop uses the ORACLE_HOME of the running instance (oravirt#265) (oravirt#676)
- oradb_manage_db: with Oracle Restart (/etc/oracle/olr.loc exists) the entry <db_unique_name>:<ORACLE_HOME>:N is written into /etc/oratab, because the Clusterware does not maintain it correctly. /etc/oratab is never read for the state of a database with Oracle Restart (oravirt#705)
- oradb_manage_parameters: init_parameters of oracle_databases are changed on a standby database (oradb_facts state standby) too, PDB parameters and the restart for scope spfile only on a primary database (oravirt#65) (oravirt#684)
- oradb_manage_parameters: new attribute sid in init_parameters of oracle_databases and oracle_pdbs to set a parameter for one instance, e.g. local_listener per RAC instance (oravirt/ansible-oracle#677) (oravirt#682)
- oradb_manage_parameters: value is not required for state reset/absent (oravirt/ansible-oracle#677) (oravirt#682)
- oradb_manage_users: new attributes quotas and quotas_mode for users in oracle_databases and oracle_pdbs (oravirt#312) (oravirt#673)
- oradb_rman: immediate execution of rman_jobs uses service and role like the crontab, assert for role in rman_jobs (primary, standby, not together with service) (oravirt#65) (oravirt#685)
- oradb_rman: new template parameter_standby without CONFIGURE RETENTION POLICY for databases with standby role (oravirt#65) (oravirt#685)
- oradb_rman: online_level0 uses rman_retention_policy in DELETE OBSOLETE, the controlfile of a standby database may not contain the retention policy (oravirt#65) (oravirt#685)
- oradb_rman: rman_backup.cfg per database in <ORACLE_BASE>/admin/<db_unique_name>/rman (mode 0600) with RMAN_SCRIPTDIR, RMAN_LOGDIR, RMAN_TNS_ADMIN and RMAN_CATALOGCONNECT => the crontab contains no password and no directories, new attribute role in rman_jobs (rman_backup.sh --role) (oravirt#685)
- oradb_rman: rman_backup.sh --role PRIMARY|STANDBY executes the backup only for a database with this role (Data Guard), --nocatalog, new environment variables RMAN_SCRIPTDIR, RMAN_LOGDIR, RMAN_CATALOGCONNECT, RMAN_TARGETCONNECT, RMAN_SERVICE, RMAN_ROLE, RMAN_TNS_ADMIN (old names are still supported) (oravirt#685)
- oradb_rman: rman_backup.sh reads the configuration file <ORACLE_ADMIN>/rman/rman_backup.cfg (KEY=VALUE, not sourced), order: parameter, environment, configuration file, default. ORACLE_ADMIN from --admin, the environment or <ORACLE_BASE>/admin/<db_unique_name> (db_unique_name from the running instance). -a is the only mandatory parameter, ORACLE_SID is read from the environment (oravirt#685)
- oradb_rman: the environment variables RMANLOGDIR, RMANSCRIPTDIR and RMANTNS_ADMIN are removed from the crontab file, they would win over rman_backup.cfg (oravirt#685)
- oradb_standby: RMAN CONFIGURE ARCHIVELOG DELETION POLICY on every member of a Data Guard configuration (primary and standby), only when the current policy differs (oravirt#65) (oravirt#685)
- oradb_standby: dgmgrl script ORACLE_BASE/admin/<db_unique_name>/pfile/dgmgrl.cfg for the creation of the Data Guard Broker configuration on each member, with the local database as primary database (oravirt#65) (oravirt#684)
- oradb_standby: executes dgmgrl.cfg once on the host of the primary database, when no broker configuration exists and all other members are physical standby databases, switch oradb_standby_broker_create (oravirt#65) (oravirt#684)
- oradb_standby: new attribute reopen_secs in dg of a member of db_standby_config (broker property ReopenSecs, default 300). The molecule scenario dataguard uses 30 seconds, the redo transport recovers faster after the restart of the standby database during a switchover (oravirt#65) (oravirt#711)
- oradb_standby: new role - creates a physical standby database for a member with initial_role physical_standby, create_method rman_duplicate_active (RMAN DUPLICATE FROM ACTIVE DATABASE), external or custom (oravirt#65) (oravirt#684)
- oradb_standby: standby_file_management is no longer set by the preparation of the primary, missing directories of dg_broker_config_file1/2 are created before the broker configuration, existing directories are not changed (oravirt#65) (oravirt#684)
- orasw_meta: assert archivelog true and force_logging not false for databases with standby_config of type dataguard (oravirt#65) (oravirt#685)
- orasw_meta: assert for init_parameters of databases with standby_config type dataguard - dg_broker_config_file1/2 (different, not below ORACLE_HOME), dg_broker_start=TRUE below the file parameters, standby_file_management (any value) (oravirt#65) (oravirt#684)
- orasw_meta: asserts for create_method, create_tasks_file in db_standby_config and listener_name of databases with type dataguard, standby_state.yml for the state of a database in a standby configuration (oravirt#65) (oravirt#684)
- orasw_meta: autostartup_service_dependency moved from oraswdb_install to orasw_meta and used by the new systemd units as well (oravirt#265) (oravirt#676)
- orasw_meta: mandatory attribute archivelog_deletion_policy in dg of db_standby_config or of each member, assert for valid values (NONE, APPLIED ON / SHIPPED TO [ALL] STANDBY, BACKED UP n TIMES TO DEVICE TYPE DISK|SBT) (oravirt#65) (oravirt#685)
- orasw_meta: new asserts for db_standby_config and standby_config in oracle_databases, switch orasw_meta_assert_db_standby_config (oravirt#65) (oravirt#684)
- orasw_meta: new variable assert_db_homes_config to disable the assert of db_homes_config in emergency cases (oravirt#667)
- orasw_meta: new variables autostartup_service_start_timeout, autostartup_service_stop_timeout, autostartup_service_shutdown_mode, autostartup_service_restart, autostartup_service_restart_sec and autostartup_service_adopt_interval for the systemd units (oravirt#265) (oravirt#676)
- orasw_meta: omf, is_container and the file destinations of dbca documented for oracle_databases (oravirt#702)
- orasw_meta: standby_prepare.yml creates the missing directories of a database in a standby configuration (file destinations, audit_file_dest, diagnostic_dest, dg_broker_config_file1/2), existing directories are not changed (oravirt#65) (oravirt#684)
- orasw_meta_internal: replace deprecated magic variable play_hosts with ansible_play_batch in cluster_master (oravirt#670)
- oraswdb_install: database options from oracle_ee_options and oracle_all_editions_options_state are linked by one make call with a single relink of oracle (ioracle) instead of one chopt/make call per option. The current state is read from libknlopt.a, the chopt state files in $ORACLE_HOME/install are not used anymore. The variables are unchanged. (oravirt#703)
- oraswdb_install: oracle-rdbms.service is only created with autostartup_service_mode: legacy, ulimit_systemd_mapping moved to orasw_meta (oravirt#265) (oravirt#676)
- oraswdb_install: unknown options in oracle_ee_options or oracle_all_editions_options_state fail with an assert. Options are checked per release like in chopt.ini, e.g. oaa and olap are invalid for 26ai (oravirt#703)
- oraswgi_install: Out-of-Place Patching of Grid Infrastructure (cluster) 26ai: switch into a new oracle_home_gi with gridSetup.sh -setupHomeAs on every node, -switchGridHome on the primary node and root.sh rolling (primary node first, then the other nodes one after the other), CRS flag in the central inventory of every node. A switch back into a former home of Grid Infrastructure is not implemented (assert), a failed root.sh is resumed with the next run (see doc/guides/out_of_place_patching.adoc) (oravirt#707)
- oraswgi_install: Out-of-Place Patching of Oracle Restart 26ai. A change of oracle_home_gi switches the running stack into the new home (gridSetup.sh -setupHomeAs/-switchGridHome, root.sh, CRS flag in the central inventory), see doc/guides/out_of_place_patching.adoc (oravirt#705)
- oraswgi_install: Support for Oracle Restart 26ai (oracle_install_version_gi: 26.1.0.0) with new responsefile grid-install.rsp.26.1.0.0.j2 (oravirt#670)
- oraswgi_install: failure_group and quorum of the disks are used for the initial disk group in the response file for 19c, 21c and 26ai (oravirt#444) (oravirt#675)
- oraswgi_install: failures of the Cluster Verification Utility (CVU) in gridSetup.sh -executeConfigTools are ignored with gi_ignoreprereq=true, failures of all other configuration assistants are still fatal (oravirt#707)
- oraswgi_install: new variable gi_switch_back for a switch back of Grid Infrastructure (cluster) into a former home. deny (default): assert, allow: unlock with rootcrs.sh -unlock and switch back, ignore: no switch and no assert. allow and ignore are not tested (oravirt#719)
- oraswgi_install: new variable oraswgi_install_remove_obsolete_homes removes obsolete Grid Infrastructure homes of Oracle Restart from the central inventory with deinstall (only homes with oracle.crs, not crs_home and not oracle_home_gi, after a check with deinstall -checkonly) (oravirt#705)
- oraswgi_install: stops with an error, when oracle_home_gi differs from crs_home in /etc/oracle/olr.loc for Grid Infrastructure for a Cluster or Oracle Restart before 21c. The difference was ignored before. (oravirt#705)
- oraswgi_meta: 26.1.0.0 added to the supported versions for oracle_install_version_gi (oravirt#670)
- os_vagrant.yml, os_racattack.yml: replace deprecated magic variable play_hosts with ansible_play_batch (oravirt#670)
- pyoracledb: installs pip>=19.3 if pip is older, because the system pip 9.0.3 of OL8 does not support manylinux2014 wheels and tries to build python-oracledb from source (oravirt#670)
- pyoracledb: new role to install python-oracledb with pip, the successor of the role cxoracle (oravirt#670)
- pyoracledb: the version of python-oracledb depends on the Python version of the target host (pyoracledb_version_py36 ... pyoracledb_version_py39, pyoracledb_version for newer Python versions, updated by renovate) (oravirt#670)
- renamed _orasw_meta_primary_node to orasw_meta_primary_node and moved from fact to user configurable variable (for those who want a determined first node) (oravirt#575)
- renovate: check collections in galaxy.yml (task renovate:galaxy) (oravirt#671)
- renovate: check the version of black in github workflow python-lint.yml (same version as in pre-commit) (oravirt#671)
- renovate: current Oracle Release Update and RU-1 of 19c and 26ai for the molecule scenarios in oracle_ru.yml (custom datasources oracle-ru-19-prev, oracle-ru-26-prev) (oravirt#708)
- renovate: go is part of shell.nix to update website/go.sum with Docsy, the Pull-Request for Docsy lists the manual steps of the update (doc/website.adoc) (oravirt#690)
- renovate: grouped updates create one changelog fragment per group instead of one per dependency (oravirt#694)
- renovate: new script tools/renovate/galaxy_requires.py to check requires_ansible of the collections in galaxy.yml (task renovate:galaxy:requires) (oravirt#671)
- renovate: oracle_ru.yml of the examples in group oracle-ru-examples, regex manager for 'patch: RU:<version>' in autoupgrade.yml removed (replaced by oracle_ru.yml) (oravirt#721)
- renovate: pip modules are checked against the python version of the venv or execution environment per requirements file (oravirt#671)
- renovate: task renovate:fork and renovate:upstream create all Pull-Requests in one run (no hourly limit) (oravirt#697)
- renovate: task renovate:fork sets milestone (M=<milestone>) and labels (L=<label>,<label>) of the Pull-Requests (oravirt#690)
- renovate: task renovate:fork takes the github token from gh auth token, if RENOVATE_TOKEN is not set (oravirt#690)
- renovate: task renovate:report shows only dependencies with updates, ONLY_UPDATES=false shows all dependencies (oravirt#671)
- renovate: task renovate:upstream creates branches and Pull-Requests directly in the upstream repository (only for maintainers) (oravirt#690)
- renovate: tools/renovate/galaxy_requires.py checks the dependencies of the collections in galaxy.yml against the version ranges in galaxy.yml (e.g. ibre5041.ansible_oracle_modules >=3.4.1 needs community.crypto >=3.0.0) (oravirt#671)
- renovate: update Oracle Release Updates (19c, 26ai) in 'patch: RU:<version>' of autoupgrade.yml in the examples, versions derived from the quarterly CPUs in the Oracle Security Alerts feed (custom datasources oracle-ru-19, oracle-ru-26) (oravirt#689)
- renovate: update ansible-doctor from 8.4.3 to 8.4.4 (oravirt#691)
- renovate: update ansible-lint from 26.10.1 to 26.11.0 (oravirt#692)
- renovate: update ansible-navigator from 26.10.0 to 26.11.0 (oravirt#696)
- renovate: update ansible.posix from 1.5.4 to 2.2.2 (oravirt#671)
- renovate: update ansible.utils from 5.1.0 to 6.1.1 (oravirt#671)
- renovate: update antsibull-changelog from 0.36.0 to 0.37.0 (oravirt#695)
- renovate: update docker.io/floryn90/hugo from 0.169.0 to 0.170.0 (oravirt#715)
- renovate: update ghcr.io/puppeteer/puppeteer from 25.16.0 to 25.17.0 (oravirt#716)
- renovate: update github.com/google/docsy from 0.10.0 to 0.15.0 (oravirt#699)
- renovate: update ibre5041.ansible_oracle_modules from 3.2.3 to 3.3.0 (oravirt#671)
- renovate: update molecule from 26.10.0 to 26.11.0 (oravirt#698)
- renovate: update molecule-plugins from 26.10.12 to 26.11.0 (oravirt#671)
- renovate: update ocenv (roles/oradb_manage_db/files/ocenv) from opitzconsulting/oracle-scripts, version is the commit date of ocenv (custom datasource ocenv), tools/renovate/ocenv_update.sh replaces the file and checks the git blob sha, task renovate:ocenv detects local changes (oravirt#693)
- renovate: update opitzconsulting/oracle-scripts/ocenv from 2024.0823.083828 to 2026.0324.080048 (oravirt#700)
- renovate: update pycqa/flake8 from 7.4.1 to 7.5.0 (oravirt#671)
- renovate: update python/black from 23.10.1 to 26.10.1 (pre-commit and github workflow python-lint.yml) (oravirt#671)
- tools: Claude Code skill /aotest in tools/claude/skills/aotest - runs molecule tests via extensions/Taskfile.yml (S=<scenario> default dbfs, T=full|destroy|converge|module default module, M=<modules>), documented in doc/development.adoc (oravirt#683)
- tools: Claude Code skill /pr in tools/claude/skills/pr - creates a Pull-Request from the local working copy with gh (branch, commit, changelog fragment, push into the fork, optional draft, milestone and labels), documented in doc/development.adoc (oravirt#681)
- tools: Claude Code skill /pr searches milestone (open milestones only) and labels as regular expressions (e.g. milestone=5.0.*alpha label=enh,bug,break) and uses Sonnet as model (oravirt#712)
- website: 'Last modified' of the documentation pages shows the last commit of the source file instead of the commit of the content adapter (oravirt#651)
- website: Docsy stays at v0.10.0, renovate proposes only Docsy versions below 0.16 (Docsy 0.16+ is a different Hugo module and needs a migration of the website) (oravirt#678)
- website: new documentation website https://www.ansible-oracle.eu built with hugo and Docsy directly from doc/ and the README.md of the roles (task website:build, website:test, website:publish) (oravirt#651)
- website: new section Examples with one page per directory in example/ (inventory, playbooks and configuration files) (oravirt#722)
- website: new section Legacy for outdated documents, Vagrant, the Advanced Guide, Ansible as a Docker Container, the Local Installation HOWTO, the Beginner and the RAC example moved there, Beginners Guide moved to Examples, Breaking Changes - Upgrade Guide moved to Features, new section Patching below Guides with the guides for inventory settings, AutoUpgrade and out-of-place patching, new section RMAN and Standby Databases below Guides (old URLs are redirected) (oravirt#722)

Breaking Changes / Porting Guide
--------------------------------

- devsec: Removed dev-sec from ansible-oracle (oravirt#664)
- example: New beginners Guide (oravirt#663)
- galaxy: update community.general dependency to version >=11.0.0,<12.0.0 for Python 3.6 (oravirt#656)
- oracle_directory: a directory name in double quotes is case sensitive like in SQL, a name without quotes is used in uppercase as before (see doc/guides/breaking_changes.adoc) (oravirt#670)
- oracle_grants: names in double quotes are case sensitive like in SQL, names without quotes are used in uppercase. Grants on existing objects or roles with a lower or mixed case name must be given in double quotes now, they were compared case insensitive before (see doc/guides/breaking_changes.adoc) (oravirt#670)
- oracle_profile, oracle_job: a name in double quotes is case sensitive like in SQL, a name without quotes is used in uppercase. oracle_profile compares the name exactly with DBA_PROFILES now, an existing profile with a lower or mixed case name must be given in double quotes (see doc/guides/breaking_changes.adoc) (oravirt#670)
- oradb_manage_db: autostart with one systemd unit per database (oracle-db@<ORACLE_SID>.service) and listener (oracle-listener@<LISTENER_NAME>.service), environment in /etc/sysconfig/oracledb. oracle-rdbms.service is disabled and removed without stopping the databases, see doc/guides/breaking_changes.adoc (oravirt#265) (oravirt#676)
- oradb_manage_db: is_container in oracle_databases is true by default. A 19c database without is_container is created as CDB, set is_container: false for a non-CDB (see doc/guides/breaking_changes.adoc) (oravirt#702)
- oradb_manage_db: omf in oracle_databases is true by default. dbca is called with -useOMF true. OMF is strongly recommended, databases without OMF are not tested anymore. omf: false needs an own DBCA template without OMF (dbca_templatename) (see doc/guides/breaking_changes.adoc) (oravirt#702)
- oradb_manage_db: the database unit monitors PMON and restarts a crashed database after autostartup_service_restart_sec (2min). autostartup_service_restart (default true) disables the restart for all databases or per database in oracle_databases. A shutdown outside of systemd is detected by the alert log and not restarted, see doc/guides/breaking_changes.adoc (oravirt#265) (oravirt#676)
- oradb_manage_db: with Grid Infrastructure / Oracle Restart a listener with home in listener_installed is registered with srvctl in the ORACLE_HOME of home (oracle_crs_listener oraclehome), before a new listener resource was added in the GI home. Use use_gi_home: true for a listener in the GI / Oracle Restart home (see doc/guides/breaking_changes.adoc) (oravirt#687)
- oradb_rman: assert for control_file_record_keep_time in init_parameters of databases with rman_jobs (>= n for RECOVERY WINDOW OF n DAYS), emergency switch oradb_rman_assert_control_file_record_keep_time: false (see doc/guides/breaking_changes.adoc) (oravirt#685)
- oradb_rman: rman_backup.sh allows only one execution of an action for a database (flock), a 2nd execution stops with exit code 30 (see doc/guides/breaking_changes.adoc) (oravirt#685)
- oradb_rman: rman_backup.sh writes all output to stdout and a logfile per execution <RMAN_LOGDIR>/<db_unique_name>_<action>_<timestamp>_<pid>.log (also manual executions), symlink <db_unique_name>_<action>.log to the last execution, RMAN_LOG_RETENTION removes old logfiles (oradb_rman_log_retention, default 30 days). The prefix is db_unique_name instead of ORACLE_SID, an old logfile with the name of the symlink is renamed to ``*.log.old`` (see doc/guides/breaking_changes.adoc) (oravirt#685)
- oradb_rman: the crontab entries redirect the output to /dev/null, oradb_rman_cron_logdir and rman_cron_logdir are removed, /var/log/oracle/rman/log is no longer written (see doc/guides/breaking_changes.adoc) (oravirt#685)
- oradb_rman: the templates parameter_rac and parameter_fra_disk use db_create_file_dest from init_parameters for the snapshot controlfile instead of oracle_dbf_dir_asm (see doc/guides/breaking_changes.adoc) (oravirt#702)
- orahost: disable_firewall is now false by default (was true before) (oravirt#666)
- orahost: firewall_open_listener_ports is now true by default (was false before) (oravirt#666)
- orahost_meta: the assert of oracle_databases requires processes in init_parameters for databases with state present. processes is needed for the calculation of kernel.sem, before a database without processes failed with an undefined variable or was ignored in kernel.sem. Usually irrelevant in practice, the default of processes is too small in most cases anyway (see doc/guides/breaking_changes.adoc) (oravirt#706)
- orasw_meta: init_parameters of oracle_databases with sid other than '*' and dbca=true are not allowed, because dbca has no SID clause - the assert of oracle_databases fails (oravirt/ansible-oracle#677, see doc/guides/breaking_changes.adoc) (oravirt#682)
- orasw_meta: new variable autostartup_service_mode with default units. The autostart with autostartup_service: true replaces oracle-rdbms.service and /usr/local/bin/manage_oracle_rdbms_procs.sh by one systemd unit per database and listener. Set autostartup_service_mode: legacy before the upgrade to keep the solution of 4.x, see doc/guides/breaking_changes.adoc (oravirt#265) (oravirt#676)
- orasw_meta: only Oracle 19c (19.3.0.0) and 26ai (26.1.0.0) are allowed as version in db_homes_config (see doc/guides/breaking_changes.adoc) (oravirt#667)
- orasw_meta: the assert of oracle_databases fails for memory_target or memory_max_target in init_parameters with Hugepages (configure_hugepages: true, default). Automatic Memory Management prevents the usage of Hugepages (see doc/guides/breaking_changes.adoc) (oravirt#702)
- orasw_meta: the assert of oracle_databases fails for omf: false with storage_type: ASM (see doc/guides/breaking_changes.adoc) (oravirt#702)
- orasw_meta: the assert of oracle_databases requires control_management_pack_access in init_parameters for databases of an Enterprise Edition home with state present. Allowed values are NONE, DIAGNOSTIC and DIAGNOSTIC+TUNING. For SE2 the parameter is optional and must be NONE if defined. DIAGNOSTIC needs a license for the Diagnostics Pack, DIAGNOSTIC+TUNING for the Diagnostics and Tuning Pack (see doc/guides/breaking_changes.adoc) (oravirt#702)
- orasw_meta: the assert of oracle_databases requires db_create_file_dest and db_recovery_file_dest in init_parameters for databases with state present and omf: true (default). dbca uses them for the datafile and recovery area destination (see doc/guides/breaking_changes.adoc) (oravirt#702)
- orasw_meta: the assert of oracle_databases requires local_listener in init_parameters of Single Instance databases (also with Oracle Restart) with state present. The local_listener alias from DBCA is missing in tnsnames.ora of a new ORACLE_HOME after Out-of-Place Patching, the instance does not register at the listener. Use EZConnect, e.g. //localhost:1521 (see doc/guides/breaking_changes.adoc) (oravirt#701)
- orasw_meta: the assert of oracle_databases requires max_pdbs in init_parameters for Container Databases (is_container: true, default) with state present. The value must be <= 3 for SE2 and <= 1024 for EE. EE allows more than 3 PDBs only with a license for the Multitenant Option (see doc/guides/breaking_changes.adoc) (oravirt#702)
- orasw_meta: the assert of oracle_databases requires sga_target and pga_aggregate_target in init_parameters for databases with state present (see doc/guides/breaking_changes.adoc) (oravirt#702)
- orasw_meta: the default of autostartup_service is true (4.x: false), a Single Instance without Grid Infrastructure / Oracle Restart gets the autostart of the databases. Set autostartup_service: false to keep the behavior of 4.x, see doc/guides/breaking_changes.adoc (oravirt#265) (oravirt#676)
- orasw_meta: the default of oracle_install_version_gi is 26.1.0.0 (26ai) instead of 19.3.0.0. Inventories with Grid Infrastructure or Oracle Restart must set oracle_install_version_gi matching the installation media; without it, the default of oracle_home_gi changes as well (see doc/guides/breaking_changes.adoc) (oravirt#707)
- orasw_meta_internal: oracle_sw_copy and oracle_sw_unpack are now real booleans. With install_from_nfs: true the defaults evaluate to false as documented, before they were always true (see doc/guides/breaking_changes.adoc) (oravirt#670)
- oraswahf_install: the empty role is removed and replaced by the new role ahf. Own playbooks with oraswahf_install must use ahf, see doc/guides/breaking_changes.adoc (oravirt#704)
- os.yml: the playbook installs python-oracledb with the new role pyoracledb instead of cx_Oracle. The default source is the Python package index. Target hosts without access to the package index or with a proxy need the new variables pyoracledb_wheel_dir, pyoracledb_use_proxy and pyoracledb_http_proxy (see doc/guides/breaking_changes.adoc) (oravirt#670)

Removed Features (previously deprecated)
----------------------------------------

- cxoracle: the role is removed, all modules use python-oracledb instead of cx_Oracle. Use the role pyoracledb (see doc/guides/breaking_changes.adoc) (oravirt#670)
- cxoracle: the variables of the role are removed and have no effect anymore. Replace them in the inventory - install_cx_oracle => pyoracledb_install, cx_oracle_source and cx_oracle3_source => pyoracledb_wheel_dir (directory with wheel files of python-oracledb instead of a single cx_Oracle file), cx_oracle_umask => pyoracledb_umask, use_proxy => pyoracledb_use_proxy, http_proxy => pyoracledb_http_proxy, extra_args => pyoracledb_extra_args (see doc/guides/breaking_changes.adoc) (oravirt#670)
- oradb_manage_db: totalMemory is not set in the dbca response files for 19c and 26ai anymore (oracle_db_mem_totalmb) (oravirt#702)
- orasw_meta: datafile_dest and recoveryfile_dest in oracle_databases are removed, the assert fails. Use db_create_file_dest and db_recovery_file_dest in init_parameters (see doc/guides/breaking_changes.adoc) (oravirt#702)
- orasw_meta: oracle_db_mem_totalmb in oracle_databases is not supported anymore, the assert fails. Use sga_target and pga_aggregate_target in init_parameters (see doc/guides/breaking_changes.adoc) (oravirt#702)
- orasw_meta: oracle_dbf_dir_asm and oracle_reco_dir_asm are removed. ASM databases use db_create_file_dest and db_recovery_file_dest from init_parameters (see doc/guides/breaking_changes.adoc) (oravirt#702)
- oraswahf_install: removed the empty role, replaced by ahf (oravirt#704)

Security Fixes
--------------

- oracle_asmdg, oracle_asmvol: the error message of a failed connection contained the user and the password in plain text. The message is now the same as in the other modules (error and connect descriptor only) (oravirt#670)
- oracle_profile: the error message of a failed connection contained the user and the password in plain text. The message is now the same as in the other modules (error and connect descriptor only) (oravirt#670)

Bugfixes
--------

- common: acl is installed on RHEL10/OL10, because Ansible needs setfacl for become_user oracle (Failed to set permissions on the temporary files Ansible needs to create when becoming an unprivileged user ... chmod: invalid mode: 'A+user:oracle:rx:allow') (oravirt#679)
- common: fix Jinja syntax error in motd.j2 (missing for loop over ansible_interfaces), sort interfaces for a stable /etc/motd (oravirt#670)
- common: python3-packaging is installed on RHEL9/OL9 and RHEL10/OL10, because ansible.builtin.pip (used by pyoracledb) needs packaging or setuptools and RHEL10/OL10 has no setuptools by default. On RHEL8/OL8 python3-packaging is only in CodeReady Builder, setuptools is installed by default (oravirt#680)
- galaxy.yml: community.crypto is limited to <3.0.0, because version 3.x needs ansible-core >= 2.17 (oravirt#656)
- molecule: module test oracle_crs_listener in scenario has-ol9 (oravirt#687)
- molecule: module test oracle_db does not check /etc/oratab for missing databases with Grid Infrastructure / Oracle Restart (oravirt#686)
- oraasm_manage_diskgroups: a disk group without attributes passed the string None as attribute to oracle_asmdg. The internal variables _oraasm_manage_diskgroups_attr_name and _oraasm_manage_diskgroups_attr_value are removed, see doc/guides/breaking_changes.adoc (oravirt#491) (oravirt#674)
- oracle_asmdg: attributes of an existing disk group were not set (e.g. compatible.rdbms of the disk group created by gridSetup), fixed with v4.14.0 (oravirt#534). Read-only attributes in a row in attribute_name were not removed, the module failed (oravirt#491) (oravirt#674)
- oracle_asmdg: compatible.asm is set first, compatible.rdbms and compatible.advm can't be higher than compatible.asm (oravirt#491) (oravirt#674)
- oracle_asmdg: create of a disk group without attribute_name failed, attribute values as numbers failed. attribute_name and attribute_value must have the same number of entries (oravirt#491) (oravirt#674)
- oracle_crs_listener: a running listener kept the old ORACLE_HOME after a change of oraclehome. The listener is stopped before srvctl modify listener -oraclehome and started afterwards. A listener process running from another ORACLE_HOME than the resource is stopped with lsnrctl of its ORACLE_HOME and started with srvctl (oravirt#705)
- oracle_crs_listener: endpoints without protocol (1521) or in lower case (tcp:1521) were modified in every run. Endpoints are normalized before the comparison (oravirt#687)
- oracle_crs_listener: fail_json was called without msg when the status of the listener could not be read, warnings on stderr of srvctl failed the module (oravirt#687)
- oracle_crs_listener: oraclehome with the path of the GI home was modified in every run, the path and %CRS_HOME% are the same now (oravirt#687)
- oracle_crs_listener: srvctl add listener used -oraclehome %CRS_HOME% (default of oraclehome) for a new listener. oraclehome is not set by default now, the GI home is used for a new listener and an existing ORACLE_HOME is not changed (oravirt#687)
- oracle_crs_listener: srvctl/crsctl used ORACLE_HOME and LD_LIBRARY_PATH of the environment (e.g. database home), now the GI home is used (oravirt#687)
- oracle_crs_listener: the last resource of crsctl stat res -p was lost, when the output did not end with an empty line (oravirt#687)
- oracle_db: state started/restarted called start_instance with shifted arguments (script_env missing, ORACLE_SID as israc) => srvctl status instance failed with PRKO-2012 in Oracle Restart (oravirt#686)
- oracle_db: state=present on 19c and newer executed ALTER DATABASE ADD/DROP SUPPLEMENTAL LOG DATA on every run and returned changed=true, because the current value was compared with an empty string. IMPLICIT minimal supplemental logging counts as enabled. (oravirt#670)
- oracle_db: use parameter hostname for the database connection instead of always using os.uname()[1]. Set oracle_hostname for another listener address, see doc/guides/breaking_changes.adoc (oravirt#542) (oravirt#672)
- oracle_directory: a directory name in double quotes was created case sensitive, but not found in the next run (ORA-00955) (oravirt#670)
- oracle_directory: directory_mode=normal for an existing directory with a different path ended without a result (module failure without msg), it returns changed=false now (oravirt#670)
- oracle_grants: granting or revoking privileges on an object with a lower or mixed case name failed (ORA-00942), because the names were not quoted in the SQL statements (oravirt#670)
- oracle_grants: the option role failed on Python 3, because the result of fetchone() was compared with 0 (fix by Rafal Kolodziej, oravirt#588) (oravirt#670)
- oracle_grants: with state=absent the roles and system privileges in grants had to be in lowercase to be revoked (oravirt#670)
- oracle_job, oracle_jobschedule: invalid escape sequences in the regular expression for the name (SyntaxWarning, fix by Rafal Kolodziej, oravirt#588) (oravirt#670)
- oracle_job: an existing job without logging_level failed with an AttributeError, the logging level is only compared when logging_level is set now (oravirt#670)
- oracle_job: with convert_to_upper=false an existing job with a mixed case name was not found, so state=present failed with ORA-27477 and state=absent did nothing (oravirt#670)
- oracle_ldapuser: python-ldap returns bytes on Python 3, so user names and memberOf could not be compared and invalid names raised a RuntimeError (fix by Rafal Kolodziej, oravirt#588) (oravirt#670)
- oracle_opatch: restore shebang #!/usr/bin/python, /usr/bin/env python3 fails with ansible-core 2.17 (oravirt#521) (oravirt#653)
- oracle_parameter: check mode with scope=spfile failed with an AttributeError for a parameter that is not set in the spfile (the current value is NULL) (oravirt#670)
- oracle_parameter: errors of ALTER SYSTEM RESET were reported without the Oracle error message (oravirt#670)
- oracle_parameter: size parameters (e.g. sga_target, shared_pool_size) were changed on every run, because Oracle rounds the memory value up to the granule size. Size parameters are compared in bytes now (units K, M, G, T, P), the memory value of SGA components may be up to one granule larger than value. (oravirt#670)
- oracle_parameter: state=reset/absent with scope=both was never idempotent with 23ai and newer, because ALTER SYSTEM RESET does not raise ORA-32010 any more. The module checks V$SPPARAMETER.ISSPECIFIED and V$PARAMETER.ISMODIFIED before the reset now, so check mode returns the correct changed state as well. (oravirt#670)
- oracle_parameter: state=reset/absent with scope=memory failed with ORA-32012 for a parameter that is not modified in memory, it returns changed=false now (oravirt#670)
- oracle_parameter: the current value is compared for the instance given in sid (memory from GV$PARAMETER of the running instance, spfile entry for sid), not for the connected instance or another spfile entry. Only the spfile is changed for an instance that is not running, scope=memory fails for it (oravirt/ansible-oracle#677) (oravirt#682)
- oracle_parameter: the current value with scope=spfile and sid='*' is read from the spfile entry for '*', not from an entry for another instance (oravirt/ansible-oracle#677) (oravirt#682)
- oracle_parameter: with scope=both the spfile value of a size parameter is compared as well. If only the spfile value differs, the parameter is set with SCOPE=SPFILE, because ALTER SYSTEM SET ... SCOPE=BOTH does not write the spfile when the memory value is unchanged. (oravirt#670)
- oracle_pdb: a new PDB with save_state=false was created, but the module failed (oravirt#670)
- oracle_pdb: state=absent and state=unplugged failed with ORA-65020 for a closed PDB, the PDB is only closed when it is open on an instance now (oravirt#670)
- oracle_pdb: state=status returned msg [''] instead of the status of the PDB (oravirt#670)
- oracle_pdb: the state of an existing PDB (open, closed, read_only, restricted) is compared with GV$PDBS and changed with INSTANCES=ALL. Before, only the current instance was checked and changed, read_only failed on RAC with ORA-16002 (oravirt#707)
- oracle_profile: profile names with special characters like '/' failed with ORA-02000, a name in double quotes was not found and created again (ORA-02379). The name is now always quoted in the SQL statements, a name in double quotes is used case-sensitive, otherwise in uppercase (oravirt#566) (oravirt#670)
- oracle_profile: the module was not idempotent and changed an existing profile on every run, because the zip iterator was consumed before the comparison (oravirt#564, fix by Rafal Kolodziej, oravirt#588) (oravirt#670)
- oracle_redo: RAC in NOARCHIVELOG mode - the CURRENT redo log group of another thread is switched with a one-time scheduler job on the instance of the thread (SWITCH ALL LOGFILE failed with ORA-00258). The module waits until the group is no longer CURRENT/ACTIVE instead of a fixed wait of 5 seconds (oravirt#707)
- oracle_rsrc_consgroup: a failed connection ended with a MODULE FAILURE (IndexError in the error handling) instead of the error message of the database (oravirt#670)
- oracle_services: Oracle Restart (local_only=TRUE in /etc/oracle/ocr.loc) has no instances. srvctl modify service was executed with -modifyconfig -preferred None in every run (PRKO-2002) and srvctl add service with -r/-a. preferred_instances and available_instances are only used in a Grid Infrastructure cluster (local_only=FALSE), with Oracle Restart they are ignored with a warning (oravirt#688)
- oracle_services: UnboundLocalError for state=present without changes, state=restarted failed with a TypeError, every srvctl stop error was treated as 'already stopped' (CRS-2500) and without Grid Infrastructure every service was reported as existing (fix by Rafal Kolodziej, oravirt#588) (oravirt#670)
- oracle_services: a new service in an administrator managed RAC database without preferred_instances failed with PRKO-3116, the error message was lost (msg ['']). Default for preferred_instances of a new service in a cluster are all instances of the database (srvctl config database), errors of srvctl add service are reported (oravirt#707)
- oracle_services: the instance configuration of an existing service is only compared, when preferred_instances or available_instances are set (before -preferred None was added in a cluster without preferred_instances) (oravirt#688)
- oracle_sql: every statement was committed, because the check for insert/delete/update was always true (fix by Rafal Kolodziej, oravirt#588) (oravirt#670)
- oracle_tablespace: bigfile=false (default) created a BIGFILE tablespace on 23ai and newer, because the default tablespace type of the database (BIGFILE) was used. The tablespace is created with SMALLFILE now (also temporary and undo tablespaces), so adding files with numfiles or datafile works. (oravirt#670)
- oracle_tablespace: files were added to an existing bigfile tablespace when bigfile was not set, which failed. The type of the existing tablespace (DBA_TABLESPACES.BIGFILE) is used now. (oravirt#670)
- oracle_user: state=present/unlocked was never idempotent for a user with an expired password (ACCOUNT UNLOCK does not reset EXPIRED), state=locked for an expired user and state=expired for a locked user changed the user on every run. Only the part of ACCOUNT_STATUS that belongs to state (lock and/or password expiry) is compared now. A timed lock (LOCKED(TIMED)) is unlocked by state=present. (oravirt#670)
- oracle_user: the option schema is required now. Without schema the module did nothing and returned 'Undhandled exit' with changed=false. (oravirt#670)
- oradb_datapatch, oradb_manage_db: use oracle_hostname instead of ansible_fqdn as hostname for oracle_datapatch (oravirt#542) (oravirt#672)
- oradb_manage_db, oradb_manage_parameters, oradb_datapatch: pass oracle_hostname as hostname to oracle_db (oravirt#542) (oravirt#672)
- oradb_manage_db: _oradb_manage_db_create_listener returns a boolean instead of a string (ansible-core 2.19) (oravirt#670)
- oradb_manage_db: a stop of the database unit with systemctl no longer leaves the unit failed, when the monitor sees the end of PMON before the entry in the alert log (oravirt#265) (oravirt#713)
- oradb_manage_db: assert for sys password and ORACLE_HOME failed with 'NoneType has no len()' instead of the fail_msg in ansible-core 2.19 (oravirt#670)
- oradb_manage_db: dbca writes the tnsnames.ora of the ORACLE_HOME and removes the IFILE entry for tnsnames_ansible.ora, which was created before the database. The aliases of tnsnames_installed were not available after the first run, the second run created the entry again. The entry is created after the creation of the databases too (tnsnames_ifile.yml) (oravirt#713)
- oradb_manage_db: storageType and diskGroupName were empty in the dbca response file for 26ai, ASM databases were created with the default storageType FS (oravirt#702)
- oradb_manage_db: the dbca response file for 26ai contained the fixed passwords Oracle_4U for SYS and SYSTEM. SYSTEM got Oracle_4U instead of the password from dbpasswords/default_dbpass, because oracle_db does not pass -systemPassword when the response file contains a password. (oravirt#669)
- oradb_manage_db: the monitor of the systemd unit (oracle-systemd db-monitor) only uses alert log entries written after its start. An older 'Instance shutdown complete' hid a crash without an entry (e.g. OOM killer) and the database was not restarted (oravirt#265) (oravirt#713)
- oradb_manage_pdb: conditionals on oracle_db_name, cdb and is_container failed in ansible-core 2.19, because they are not booleans (oravirt#670)
- oradb_rman: ASM template parameter_fra_disk used item instead of odb (oravirt#685)
- oradb_rman: Execute RMAN-Script at playbook fails when rman_backup.sh fails (pipefail), uses oradb_rman_cron_logdir instead of rman_cron_logdir (oravirt#685)
- oradb_rman: assert for default RMAN destinations failed in ansible-core 2.19, because the conditionals are strings (oravirt#670)
- oradb_rman: oradb_rman_channel_disk_default without format => CONFIGURE CHANNEL DEVICE TYPE DISK failed in the template parameter (oravirt#685)
- oradb_rman: parameter_fra_disk created the snapshot controlfile name with two + (++DATA) (oravirt#702)
- oradb_rman: rman_backup.sh - a failed RMAN was logged as successful in syslog and did not exit with code 99, invalid options exit with code 1 instead of 0 (oravirt#685)
- oradb_rman: rman_backup.sh - check of local_only for --service with Oracle Restart, syslog tag with logger -t, first entry from oratab only (oravirt#685)
- oradb_rman: rman_backup.sh - default for the log directory (<rmanscriptdir>/log) when -l and RMANLOGDIR are not set, default directories use the DB_NAME in RAC environments (oravirt#685)
- oradb_rman: rman_backup.sh reads the ORACLE_HOME with Grid Infrastructure / Oracle Restart from the database resource (crsctl stat res ora.<ORACLE_SID>.db) instead of /etc/oratab, which is not maintained correctly by the Clusterware (e.g. after a switch of the ORACLE_HOME with srvctl modify database) (oravirt#701)
- oradb_rman: rman_script_dir and rman_log_dir of a database were not created (oradb_rman_script_dir, oradb_rman_log_dir in loops over oracle_databases) (oravirt#685)
- oradb_rman: rman_wallet false was handled as wallet for the registration in the catalog (oravirt#685)
- oradb_rman: the variables in vars/main.yml used item instead of loop_var odb since the refactoring of the role => service, catalog connect, rman_log_dir and rman_script_dir were never added to the crontab, rman_retention_policy, rman_channel_disk and rman_controlfile_autobackup_disk of a database were ignored, mk-job failed (oradb_rman_cron_mkjob) (oravirt#685)
- oradb_rman: use '| bool' for rman_wallet in conditionals (oravirt#670)
- oradb_standby: RMAN DUPLICATE creates the physical standby database without Flashback Database. flashback of oracle_databases is now set on every physical standby database (new and existing) after the broker configuration was created, because ALTER DATABASE FLASHBACK ON fails with ORA-38788 until the standby has applied more redo. The statement is repeated (oradb_standby_flashback_retries, oradb_standby_flashback_delay), Redo Apply is stopped with APPLY-OFF (broker) or CANCEL and started again in every case (oravirt#65) (oravirt#713)
- oradb_standby: the broker properties LogXptMode, DelayMins and ReopenSecs of an existing broker configuration are changed, when they differ from db_standby_config. Before they were only set by dgmgrl.cfg for a new configuration (oravirt#65) (oravirt#711)
- orahost, oraswgi_install: owner and permissions of oracle_inventory_loc are no longer changed in every run. orahost sets the owner (oracle_user) for a new directory only, oraswgi_install sets the grid user, which is needed by the installer of Grid Infrastructure. Group and the permissions of owner and group (ug+rwx) are ensured by both roles, orainstRoot.sh removes the permissions of others (oravirt#720)
- orahost: Disable firewall failed with 'Conditional result was derived from value of type list' in ansible-core 2.19 (oravirt#670)
- orahost: firewall ports with Grid Infrastructure (CRS_CONFIG) failed with 'can only concatenate list' (oracle_scan_port) (oravirt#707)
- orahost: firewalld is not started, when its permanent config does not allow the SSH connection of Ansible (check of service ssh, port and zone target; rich rules and source zones are not evaluated) (oravirt#666)
- orahost: firewalld is started and enabled again when firewall_open_listener_ports is set and disable_firewall is false (opening ports failed after a previous run with disable_firewall) (oravirt#666)
- orahost: fixed reload firewalld handler failing with 'dict object' has no attribute 'results' when disable_firewall is false (oravirt#666)
- orahost: opening ports with firewall_open_listener_ports no longer fails when firewalld is stopped by disable_firewall (only permanent config is changed) (oravirt#666)
- orahost_meta, oraswdb_manage_patches, oraswgi_manage_patches: _JAVA_OPTIONS is only passed to Oracle scripts, when orahost_meta_java_options is not empty (FIPS, oracle_tmp_stage). Java prints 'Picked up _JAVA_OPTIONS: ...' even for an empty value, root.sh of Grid Infrastructure (CRS_CONFIG) failed with CLSRSC-732, because rootcrs.pl parses the output of cluutil (oravirt#707)
- orahost_meta: get the kdump state as root, the task failed in plays without become, e.g. when a role with orahost_meta as dependency is used in a play as oracle (oravirt#444) (oravirt#675)
- orahost_meta: oracle_script_env set _JAVA_OPTIONS=None (runInstaller: 'Unrecognized option: None') and CV_ASSUME_DISTID=None in ansible-core 2.19, because an empty template is None (oravirt#670)
- orahost_meta: the calculation of kernel.sem failed with only databases with state absent without processes (oravirt#706)
- orahost_ssh: creating known_hosts failed without --diff ('dict object has no attribute diff') with Grid Infrastructure (CRS_CONFIG) (oravirt#707)
- orahost_ssh: the task ssh-keyscan reads the host keys only and is no longer reported as changed (oravirt#720)
- orasw_meta, oradb_standby: archivelog_deletion_policy with several blanks between the words failed the assert and was configured in every run ('\\s+' in a folded YAML block is not a regular expression for white space) (oravirt#687)
- orasw_meta: oracle_opatch_patch contains OPatch for 26ai (p6880880_230000_Linux-x86-64.zip, release 23.0.0.0.0 in My Oracle Support), used for the download (orasw_download_patches) and the upgrade of OPatch in 26ai homes (oravirt#707)
- orasw_meta_internal: oracle_patch_install and oracle_stage_install use oracle_stage_remote when oracle_sw_copy and oracle_sw_unpack are false (oravirt#670)
- oraswdb_install, oradb_manage_db: cluster nodes for runInstaller (clusterNodes) and dbca (nodelist) from orasw_meta_cluster_hostgroup instead of hostgroup (oravirt#707)
- oraswdb_install, oradb_manage_parameters: with_nested with dummy list "" skipped the task in ansible-core 2.19 (installation media not extracted, database not restarted after spfile changes). Use [""] instead (oravirt#670)
- oraswdb_install, oraswgi_install: directories were created with mode 1407 instead of 0775 in ansible-core 2.19, because the unquoted mode 775 is passed as integer (decimal) through a template (oravirt#670)
- oraswdb_install: /etc/oraInst.loc is owned by root (like orainstRoot.sh) instead of oracle_user. The CVU check of rootcrs.pl -prepatch (Out-of-Place Patching of Grid Infrastructure) failed with PRVG-2031/PRVG-2032 (oravirt#707)
- oraswdb_install: fix Jinja syntax error in db-install.rsp.12.1.0.1.j2 ('andif' instead of 'endif') (oravirt#670)
- oraswdb_install: installation of ORACLE_HOME 19c failed without opatch or opatchauto patches in db_homes_config, because an empty template is None in ansible-core 2.19 (oravirt#670)
- oraswdb_install: root.sh of a RAC/RAC One Node ORACLE_HOME on all nodes of the cluster, not only on the 1st node (oravirt#707)
- oraswdb_install: swap check for 19c with prepatching failed with 'Template delimiters are not supported in expressions' in ansible-core 2.19 (oravirt#670)
- oraswdb_manage_patches, oraswgi_manage_patches, oraswgi_install, orahost_ssh: loops over groups[orasw_meta_cluster_hostgroup] failed with an undefined loop variable in delegate_to for single instance in ansible-core 2.19. Use default([]) for the loop (oravirt#670)
- oraswdb_manage_patches, oraswgi_manage_patches: _JAVA_OPTIONS=None in ansible-core 2.19 (oravirt#670)
- oraswdb_manage_patches: Bugfix for empty orasw_meta_cluster_hostgroup (oravirt#659)
- oraswgi_install, oraswdb_install, oraswdb_manage_patches, oraswgi_manage_patches: owner and permissions of /tmp and /var/tmp are never changed when oracle_tmp_stage is one of these directories (new variable orahost_meta_tmp_stage_os_managed). Before, the roles switched /tmp between grid:oinstall, root:root and oracle:oinstall in every run, the sticky bit was removed and the idempotence test failed in a cluster (oravirt#714)
- oraswgi_install, oraswgi_manage_patches, oraswdb_install: the directories of the stage (oracle_stage, oracle_rsp_stage, oracle_tmp_stage below oracle_stage, version and patch directories) belong to oracle_user in all roles, group oinstall and 0775. Before, the roles changed the owner between the grid user and oracle_user in every run in a cluster with role separation (oravirt#720)
- oraswgi_install: CRS=TRUE in the central inventory of all nodes of Grid Infrastructure (CRS_CONFIG), -ignoreSysPrereqs with gi_ignoreprereq=true (e.g. missing swap space) (oravirt#707)
- oraswgi_install: _oraswgi_install_init_dg_exists returns a boolean instead of a string (ansible-core 2.19) (oravirt#670)
- oraswgi_install: installation of Grid Infrastructure/Restart without gi_patches failed with an undefined variable, because the path for -applyRU was always evaluated (oravirt#670)
- oraswgi_install: root.sh was executed twice on all nodes for 19c and newer, because the old tasks were not removed when root.sh.yml was introduced. root.sh.yml uses oracle_script_env now (oravirt#670)
- oraswgi_manage_patches: Bugfix for empty orasw_meta_cluster_hostgroup (oravirt#659)
- website: build with hugo 0.170, Docsy's SCSS is compiled with Dart Sass (hugo has no libsass anymore) (oravirt#717)

v4.17.0
=======

Minor Changes
-------------

- doc: development guide describes nix-shell as recommended development environment and the local Ansible-Controller as separate option (oravirt#645)
- orahost, orahost_meta, orahost_ssh: ssh_key_type, ssh_key_bits, ssh_key_file of user's ssh key can now be configured (oravirt#561)
- orahost_meta, orahost_ssh: host key types can now be configured (oravirt#561)
- release: new tasks release:pr, release:draft and release:galaxy, task changelog-release removed (oravirt#645)
- release: tools/release/build_release.sh with mode galaxy - sync master of the fork with upstream and start the workflow Deploy Collection, when the latest release points to the last commit and the version is not on Ansible Galaxy (oravirt#645)
- release: tools/release/build_release.sh with mode pr - set version from branch pr/<version>, commit the version, create the release pull request, add PR references to fragments, create the changelog and write the release notes into the pull request (oravirt#645)
- release: tools/release/build_release.sh with mode release - create tag v<version> and a draft release with the description of the release pull request (oravirt#645)

Bugfixes
--------

- Add orahost_meta_tmpdir and orahost_meta_java_options to dbhome's opatchauto call to enable non-default tmp dir, e.g. on hardened systems (oravirt#604)
- Ensure glibc-langpack-en is installed and LANG is forced to en_US.UTF-8 in oracle_db and oracle_datapatch modeules (oravirt#648)
- Ensure stage tmp is available on all cluster nodes because opatchauto runs remote checks from there (oravirt#604)
- fixed typos in docs (oravirt#646)
- oradb_manage_db: add missing tag for creating the listener auto-startup profile (oravirt#647)
- orahost_ssh: file group of user's keyfile forced to {{ oracle_group }} (oravirt#561)
- orahost_ssh: if only a subset of cluster nodes are in the play, key exchange failed (oravirt#561)

v4.16.0
=======

Minor Changes
-------------

- autoupgrade: PDBs with status UNPLUGGED in the source CDB (keep_source_pdb) are ignored by the state check of the PDBs (oravirt#638)
- autoupgrade: additional Java options for AutoUpgrade (autoupgrade_java_options), e.g. a truststore for a proxy with TLS inspection (oravirt#639)
- autoupgrade: autoupgrade_download_gold_image_rename renames downloaded Gold Images to autoupgrade_download_gold_image_prefix + release (e.g. db_home_19.32.zip) and creates a symlink with the original filename (oravirt#639)
- autoupgrade: autoupgrade_download_latest downloads the latest autoupgrade.jar on the Ansible controller, or on the target host when oracle_sw_copy is false (oravirt#639)
- autoupgrade: autoupgrade_run_local executes AutoUpgrade on the Ansible controller (default true) or on the target host (false) for all task files (oravirt#639)
- autoupgrade: autoupgrade_upgrade_restoration (default false) and autoupgrade.restoration in oracle_pdbs control the Guaranteed Restore Point (upg1.restoration) (oravirt#638)
- autoupgrade: global_log_dir per AutoUpgrade job (recovery data per job) (oravirt#638)
- autoupgrade: install.yml checks the Python module pexpect on the host executing AutoUpgrade (pexpect is not installed by the role) (oravirt#639)
- autoupgrade: install.yml creates oracle_base on the target host - AutoUpgrade can be used before the installation of the Oracle software (oravirt#639)
- autoupgrade: keystore.yml checks the connection (proxy_check.yml), when the keystore console reports a connection failure - a problem of the network/proxy never changes the keystore and is not reported as invalid credentials anymore (oravirt#639)
- autoupgrade: proxy support with authentication for the download of autoupgrade.jar and AutoUpgrade (autoupgrade_proxy_username, autoupgrade_proxy_password) (oravirt#639)
- autoupgrade: proxy_check.yml - check of the connection to Oracle with the proxy settings before the keystore/download of patches and before autoupgrade_download_latest, with a hint for the cause of an error (e.g. 407 of the proxy) (oravirt#639)
- autoupgrade: recovery data of AutoUpgrade - an unfinished deploy is resumed by the deploy phase, recovery data of a finished deploy is cleared before a new upgrade, autoupgrade_upgrade_clear_recovery_data discards it (oravirt#638)
- autoupgrade: the analyze phase shows the logfiles and preupgrade reports of the AutoUpgrade job (oravirt#638)
- autoupgrade: upgrade_analyze.yml - analyze phase for the Unplug/Plug upgrade of PDBs with AutoUpgrade analyze, configured with attribute autoupgrade in oracle_pdbs (oracle_pdbs defines the end state in the target CDB) (oravirt#638)
- autoupgrade: upgrade_deploy.yml - Unplug/Plug upgrade of PDBs with AutoUpgrade deploy, the analyze phase is always executed first (oravirt#638)
- autoupgrade: upgrade_fixups.yml - fixups phase (AutoUpgrade fixups) between analyze and deploy phase (oravirt#638)
- dev-environment: Update pip requirements (oravirt#642)
- doc: new guide doc/guides/autoupgrade_upgrade.adoc (oravirt#638)
- doc: new guide doc/guides/out_of_place_patching.adoc (oravirt#636)
- examples: requirements.yml use ansible-oracle 4.15.0 (oravirt#642)
- molecule: new scenario upgrade for the upgrade from 19c to 26ai (oravirt#638)
- molecule: scenario download runs behind a Squid proxy with Basic authentication and without route to the internet, side_effect.yml tests a wrong proxy password (oravirt#639)
- oradb_manage_db: Out-of-Place Patching - restart listener from new ORACLE_HOME when home in listener_installed was changed (oravirt#636)
- oradb_manage_db: Out-of-Place Patching - switch ORACLE_HOME of an existing database by changing home in oracle_databases (Single Instance without Grid Infrastructure/Oracle Restart only) (oravirt#636)
- oradb_manage_db: switch_home.yml fails, when the release of the new ORACLE_HOME differs (upgrade with role autoupgrade needed) (oravirt#638)
- oraords: Adjust role to support multiple pools and oraords_sec (oravirt#643)
- oraswdb_install: allow startup service after another service (oravirt#633)
- playbooks: new autoupgrade_upgrade_analyze.yml, autoupgrade_upgrade_fixups.yml and autoupgrade_upgrade.yml (oravirt#638)
- release: new script tools/release/galaxy_version.sh to check and set the collection version from galaxy.yml in requirements.yml (task example:check, example:fix) (oravirt#642)
- renovate: check github actions and pinned pip modules in github workflows (oravirt#642)
- renovate: configuration for pip modules and container images with local checks (task renovate:check, renovate:pip, renovate:docker) (oravirt#642)
- renovate: run against a fork on GitHub with branches pr/renovate/* and changelog fragments (task renovate:fork) (oravirt#642)
- renovate: update ansible-lint from 25.2.1 to 26.10.1 (oravirt#642)
- renovate: update antsibull-changelog from 0.29.0 to 0.36.0 (oravirt#642)
- renovate: update container image python in docker/Dockerfile from 3.10-slim-buster to 3.11-slim-buster (oravirt#642)
- renovate: update flake8 from 6.1.0 to 7.4.1 (oravirt#642)
- renovate: update github actions: actions/checkout to v7, actions/setup-python to v7, actions/stale to v11, tj-actions/changed-files to v47, artis3n/ansible_galaxy_collection to v3 (oravirt#642)
- renovate: update python-version in github workflows changelog-lint and python-lint to 3.15 (oravirt#642)
- renovate: update xmltodict from 0.13.0 to 0.15.1 (oravirt#642)

Bugfixes
--------

- oracle_db.py: manage started state for the host RAC instance (oravirt#634)
- oracle_grants.py: container aware object privs (oravirt#641)
- oradb_manage_db: /etc/oratab gets a 2nd entry for a SID when the ORACLE_HOME of the database was changed (oravirt#636)
- oradb_manage_db: stop a listener running from an already removed ORACLE_HOME (lsnrctl not available) by terminating the tnslsnr process (oravirt#636)
- orasw_meta: assert for listener_installed, sqlnet_installed and tnsnames_installed checks that home is in db_homes_installed (oravirt#635)
- orasw_meta: assert for oracle_db_type in db_homes_installed fails for ORACLE_HOME without database (oravirt#635)
- orasw_meta: assert for tnsnames_installed fails for entries with use_gi_home: true (oravirt#635)
- oraswdb_install: installation of ORACLE_HOME without database fails with 'list object has no element 0' (oravirt#635)

v4.15.0
=======

Minor Changes
-------------

- Add EPEL repo definition RPM for OL10/RHEL10 (oravirt#625)
- Allow for installation of optional OS packages (new list variable `extra_packages`) (oravirt#624)
- Correct description of variable common_packages_el9 (oravirt#572)
- Correct path to requirements_*.txt in examples (oravirt#620)
- Documentation for APEX and ORDS aligned with roles oraapex and oraords (oravirt#629)
- New role autoupgrade: install Oracle AutoUpgrade and download patches with AutoUpgrade (tasks_from install.yml, download_patches.yml) (oravirt#630)
- Overview of inventory settings for installing and patching Oracle RDBMS (oravirt#587)
- Prepare support for RHEL/OL 10 (oravirt#619)
- `apply_options` attribute added to db_homes_config and gi_patches_config to set opatch and opatchauto options (oravirt#605)
- `get_url` downloads now consider `http_proxy`, `https_proxy` and `no_proxy` (oravirt#567) (oravirt#586)
- `is_sw_source_local` and `oracle_sw_copy` booleans are now recognized by cx_oracle role, too (oravirt#601)
- `pip install` now considers `https_proxy` variable (oravirt#567) (oravirt#586)
- added support for client certificates to installation of cx_oracle (oravirt#579)
- autoupgrade: keystore.yml creates/updates the AutoUpgrade keystore with mos_username / mos_password non-interactively (recreated when the keystore password changed) (oravirt#630)
- autoupgrade: optional download of the latest autoupgrade.jar into the software repository (autoupgrade_download_latest), download on the Ansible controller (autoupgrade_download_run_local) (oravirt#630)
- development docs improved. Added fix_fragments.py as helper (oravirt#631)
- opatch patches don't need to be downloaded if they're only intended to be removed (opatchauto patches need to be downloaded, though) (oravirt#610)
- oradb_manage_wallets: import certificates feature (oravirt#618)
- pre-commit: Upgrade to 4.7.0 (oravirt#628)
- sshd does not accept False for permitTunnel. Use 'no' instead. (oravirt#571)
- when calling oracle_opatch module, conflict check can no be switched on/off by variables opatch_gi_conflict_check, opatch_db_conflict_check or opatch_conflict_check (oravirt#584)

Breaking Changes / Porting Guide
--------------------------------

- devsec collection removed from galaxy.yml. Add it to your requirements.yml within your inventory (oravirt#570)

Bugfixes
--------

- Add fontconfig to required packages for 19c on OL9, else DBCA crashes. (oravirt#612)
- As of GI 19.31 blanks are not allowed around commas in oracle.install.asm.diskGroup.disks (oravirt#598) (oravirt#599)
- Ensure oracle_tmp_stage is present at all cluster nodes when patching GI (oravirt#589)
- Fixed _JAVA_OPTIONS in script_env (oravirt#589)
- GI stack has to be started after opatch removed patches, subsequent opatchauto run fails otherwise (oravirt#610)
- On cluster setups, datapatch assumes the database to exist only if it's defined AND running at the local host (oravirt #573) (oravirt#574)
- On cluster setups, srvctl now starts the databases at the local host (oravirt #573) (oravirt#574)
- Refresh list of applied patches after patch removal (oravirt#610)
- cxoracle: fix for non-staged cx_oracle install (oravirt#614)
- intersect has to be removed to address all cluster nodes to setup stage temp (oravirt#602) (oravirt#603)
- oracle_sw_patches must be addressed by their unique_patchid, if provided (oravirt#610)
- oradb_manage_db: allow for configuring supplemental_logging (oravirt#611)
- oraords: admin_user in oraords_db_pools defaults to oraords_default_admin_user (variable oraords_admin_user did not exist) (oravirt#629)
- oraords: feature_sdw defaults to false (string 'false' was evaluated as true) (oravirt#629)
- oraords: host in oraords_db_pools defaults to inventory_hostname (oravirt#629)
- oraords: oraords_ords_bin points to /opt/oracle/ords/bin, the ORDS RPM does not install into /usr/local/bin (oravirt#629)
- oraords: supported platforms in meta are EL 8 and 9 (oravirt#629)
- oraords: use --db-pool for ORDS pools other than default (oravirt#629)
- orasw_download_patches: download all APEX versions from oracle_databases and oracle_pdbs, not only the last one (oravirt#629)
- oraswdb_install: fix path for one-off patches with unique_patch_id (oravirt#613)
- overhead of huge pages per instance was estimated to low, it has to be 4 according to MOS KB151310 and is now configurable (oravirt#577)
- roles/orahost_storage/templates/setup-udev.sh: check for already existing udev rules removed (oravirt#592) (oravirt#596)
- roles/orahost_storage/templates/setup-udev.sh: device type preceedence reordered (oravirt#592) (oravirt#596)
- roles/orahost_storage/templates/setup-udev.sh: ensure dm- and nvme-devices are prefixed correctly (oravirt#592) (oravirt#596)
- roles/orahost_storage/templates/setup-udev.sh: hard coded skip of /dev/sda removed (oravirt#592) (oravirt#596)
- roles/orahost_storage/templates/setup-udev.sh: nvme support added (oravirt#592) (oravirt#596)

v4.14.0
=======

Major Changes
-------------

- support for linking of edition independent options, like DirectNFS and Unified Auditing (oravirt#^551)

Minor Changes
-------------

- introduced new variables get_url_ssl_client_cert and get_url_ssl_client_key to submit client certs in get_url module  (oravirt#554)
- oraasm_manage_diskgroups: Support for empty `device_persistence` added to `_oraasm_manage_diskgroups_asmdevice_list`, e.g. if Oracle files are on NFS (oravirt#555)
- oradb_manage_db: add support for Oracle 26ai (oravirt#568)
- orahost: added compat-openssl11 and fontconfig rpms for 26ai on RHEL/OL (oravirt#568)
- orahost_storage: Added support for unpartitioned dm-devices and partitions to setup-udev.sh.j2. Both don't have scsi ids. (oravirt#555)
- orasw_meta: add support for Oracle 26ai (oravirt#568)
- oraswdb_install: add support for Oracle 26ai (oravirt#568)
- oraswdb_install: make minimum required swap space a variable (and consider rounding) (oravirt#536)
- oraswgi_install: Added support for empty `device_persistence` to grid-install templates (oravirt#555)
- oraswgi_meta: Assert extended by `device_persistence: udev` and empty `device_persistence` (oravirt#555)

Bugfixes
--------

- ASM disk's au_size setting not considered, except for initial diskgroup (oravirt#538)
- One-off-patching of clusterware fails because roothas_prepatch is used (oravirt#546)
- oracle_asmdg.py: compare sorted current_properties to sorted wanted_attributes, because we shouldn't rely on the list order of asm_diskgroups' attributes list is the same as querying v$asm_attribute returns (oravirt#534)
- oracle_asmdg.py: exclude read_only attributes when building current_properties from v$asm_attribute as they're also removed from wanted_attributes (oravirt#534)
- oracle_asmdg.py: wanted_attributes casted to list to reflect change in zip object type (oravirt#534)
- oracle_tablespace.py: Bugfix for Oracle 26ai (oravirt#567)
- orahost_storage: Ensure `oracle_asm_disk_string` directory exists in udev.yml (oravirt#555)
- orahost_storage: Get scsi id of unpartitioned devices from device itself instead of parent device in setup-udev.sh.j2 (oravirt#555)
- orasw_meta, oraswdb_install: Fix setup of SI database homes on cluster (oravirt#558)
- oraswgi_install: With udev device persistence, grid-install templates shouldn't build asm diskgroups from the devices but from their device mapper aliases instead (which reflect oracle_asm_disk_string) (oravirt#555)
- oraswgi_install: cvuqdisk was installed from oracle_home_gi, where it wasn't available on non-first nodes; changed file source to oracle_rsp_stage (oravirt#552)
- os.yml: We only restart autofs.service if it actually exists and is unmasked (oravirt#563)
- plugins/modules/oracle_datapatch.py: Removed cx_oracle requirement and check. It's actually not used there (oravirt#545)
- wrong block operator caused newline to be appended to __orahost_kernel_semopm and __orahost_kernel_semmni (oravirt#541)

v4.13.2
=======

Bugfixes
--------

- oradb_manage_db: check if .bashrc exists before trying to disable ocenv
- oraswgi_install: ansible.builtin.yum fails installing cvuqdisk on FIPS-enabled hosts due to missing package digest
- oraswgi_manage_patches: roothas_prepatch.yml and roothas_postpatch.yml check wrong directory to determine if GI is locked/unlocked (oravirt#530)

v4.13.1
=======

Minor Changes
-------------

- Upgrade ansible-doctor 6.0.5 and pre-commit (oravirt#517)
- ansible-lint upgrade to 25.2.1 (oravirt#517)
- helper script for building releases (oravirt#518)
- nix: Adding direnv and nix configuration for easy setup of dev environment via nix-shell (oravirt#517)

Security Fixes
--------------

- ansible-core: Upgrade versions due to security alerts from dependbot (oravirt#517)

Bugfixes
--------

- oradb_tzupgrade_pdbs: compose the list of PDBs in Ansible (oravirt#516)

v4.13.0
=======

Minor Changes
-------------

- Added a guide on how to install Ansible-Oracle manually on a server without Internet access. (oravirt#506)
- Fix typo for sql_zauberkasten (oravirt#509)
- ansible-lint: more excludes (oravirt#505)
- create OMF enabled databases using dbca's -useOMF flag (oravirt#507)
- manage_pdb: Enter nested loop only when oracle_pdbs has an entry (oravirt#507)
- oraapex: Added missing option to copy source from remote or local host (oravirt#512)
- oradb_manage_db: make hard coded folder .Scripts configurable (oravirt#511)
- oradb_tzupgrade: Add orasw_meta_internal as a dependent role (oravirt#510)

Bugfixes
--------

- orahost_meta: move scripts_folder variable from common to orahost_meta (oravirt#504)

v4.12.0
=======

Minor Changes
-------------

- ansible-lint: more excludes (oravirt#505)
- common: remove screen from default rhel8,9 package list (oravirt#496)
- orahost: firewall_service should default to firewalld on OL/EL 8 (oravirt#499)

Bugfixes
--------

- common: Exclude alias interfaces when templating motd.j2 (oravirt#486)
- common: force bool type in certain conditionals
- fix for re global flags when extracting sga/processes parameters in orahost_meta (oravirt#493)
- orahost_meta: Aggregate SGAs fails if no sga_target or sga_max_size is defined (oravirt#498)
- orahost_meta: Applying 'lower' filter to oracle_databases+oracle_asm_instance converts list to string (oravirt#484)
- oraswdb_manage_patches, oraswgi_manage_patches: make unarchive check work for combo patches too (oravirt#482)
- set and check _oradb_tzupgrade_candidate_pdbs fact when upgrading timezone for a CDB database (oravirt#490)

v4.11.1
=======

Bugfixes
--------

- devsec: changed hosts=all to hosts={{ hostgroup | default('all') }} (oravirt#479)
- orasw_download_patches: bugfix for empty oracle_databases or oracle_pdbs (oravirt#480)
- orasw_meta: empty oracle_databases broke orasw_download_patches (oravirt#480)

v4.11.0
=======

Release Summary
---------------

Roles for APEX and ORDS have been added in experimental state.
The old issue with missing support for listener configuration in Oracle GI/Restart has been fixed.
A new Playbook manage_sqlnet.ora has been added for easier configuration of listener.ora, sqlnet.ora and tnsnames.ora.

Minor Changes
-------------

- ORDS: new experimental role to install and configure ORDS on OracleLinux (oravirt#473)
- ansible-oracle Documentation fixes (oravirt#473)
- beginner_patching: Inventory for ORDS + APEX (oravirt#473)
- example rac: create multiple listener as example (oravirt#475)
- galaxy: added new collection as dependency for RAC/Restart listener configuration (oravirt#475)
- molecule: Added APEX and ORDS to dbfs-ol9 (oravirt#473)
- molecule: added 2nd listener for testing (oravirt#475)
- oraapex: New role to install APEX in databases - experimental (oravirt#473)
- oradb_manage_db: Configure sqlnet.ora, listener.ora and tnsnames.ora wirh playbook manage_sqlnet.yml (oravirt#475)
- orasw_download_patches: added support for downloading apex installation archives (oravirt#473)
- orasw_meta: changed assert for playbook manage_sqlnet.yml on RAC/Restart (oravirt#475)

Bugfixes
--------

- oraswgi_install: documentation changes for ansible-doctor make happy again (oravirt#474)

v4.10.0
=======

Release Summary
---------------

`ansible-oracle` 4.10.0 supports OL9/RHEL9 without the need to install the software
from a golden image. The exmples for beginner_patching and RAC have been fixed to
use the new pre-patching support in `oraswdb_install`.

Minor Changes
-------------

- added missing collection dependencies (oravirt#469)
- ansible-builder: moved to new base image (oravirt#470)
- ansible-lint: Update ansible-lint to 24.7.0 (oravirt#471)
- ansible-lint: fqcn[action-core] for ansible.builtin.yum due to OL7 compatibility (oravirt#471)
- antsibull-changelog: Upgrade version 0.29.0
- beginner_patching: updated example to ansible-oracle 4.x (oravirt#469)
- molecule: changes to dbfs for new dbfs-ol9 szenario (oravirt#469)
- molecule: dbfs-ol9 for RDBMS prepatch testing (oravirt#469)
- ocenv: version 2024-08-23 of ocenv environment script (oravirt#468)
- oraswdb_install: Added support for prepatching in runInstaller for 19c (oravirt#469)
- oraswdb_manage_patches: added parameter oraswdb_manage_patches_force_opatch_upgrade for applyRU in runInstaller (oravirt#469)
- tools: changed requirements_dev.txt for venv (oravirt#470)

Deprecated Features
-------------------

- End of Life for Oracle Linux 7 and RHEL7 (oravirt#466)

Bugfixes
--------

- orahost_meta: Added default for oracle_install_option_gi to limit dependency to other roles (oravirt#467)

v4.9.0
======

Release Summary
---------------

This is the 1st production release of ansible-oracle 4.x.
The RAC support was the last missing option in 4.x compared to 3.12.0.
A documentation for migration from 3.12.0 to 4.x is work in progress.

Minor Changes
-------------

- added option to disable transparent hugepages in grub (oravirt#460)
- bugfix set custom environment for executables with oracle_script_env (oravirt#458)
- global_handlers: Introduce a global handlers role (oravirt#455)
- global_handlers: Reboot handler improvements, restart_on_requirement=false, ansible-lint (oravirt#457)
- molecule: added MOLECULE_IMAGE for custom images and support for SuSE (oravirt#458)
- oracle_opatch.py needs to support configurable temp directory  (oravirt#462)
- orahost: Add a list of additional hosts to /etc/hosts (oravirt#447)
- orahost: add oracle_sysctl_file and oracle_hugepages_sysctl_file variables (oravirt#432)
- orahost: set vm.hugetlb_shm_group to oracle user GID (oravirt#461)
- orahost_logrotate: logrotate setup for oracle files should be optional (oravirt#449)
- orahost_meta: Enable calculation of several kernel parameters (oravirt#451)
- orahost_meta: added oracle_tmp_stage for hardened systems (oravirt#453)
- oraswdb_manage_patches: make role compatible with oraswgi_manage_patches (oravirt#464)
- oraswgi_install: Next refactoring of role for RAC (oravirt#464)
- set custom environment for executables with oracle_script_env (oravirt#453)

Breaking Changes / Porting Guide
--------------------------------

- CV_ASSUME_DISTID: SLES15 when ansible_os_family == 'SuSE' (oravirt#458)
- oraswgi_manage_patches: python-module xmltodict needed on ansible-controller (oravirt#464)

Bugfixes
--------

- Consider home was removed earlier, leaving REMOVED=T (oravirt#437)
- bugfix: added apply_patches_gi to some tasks with patch_before_rootsh (oravirt#464)
- default_gipass is not required if sysasmpassword and asmmonitorpassword are set (oravirt#433)
- fixed jinja spacing warning (oravirt#463)
- oracluvfy did not fail when error was detected (oravirt#464)
- orasw_meta: grid_base != oracle_base only required if role_separation=true (oravirt#439)
- oraswdb_install: Configure systemd only for Single Instance without GI/Restart (oravirt#431)
- oraswgi_install: honour deploy_ocenv setting (oravirt#443)

v4.8.0
======

Minor Changes
-------------

- oradb_manage_pdb: added missing defaults for pdbadmin_user and pdbadmin_password (oravirt#426)

v4.7.0
======

Minor Changes
-------------

- Replace run_once: _oraswgi_meta_configure_cluster with when condition (oravirt#422)
- molecule: download for current cluvfy added (oravirt#423)
- oracluvfy: New role for managing cluvfy (oravirt#423)
- orahost_meta: increase defaults for memlock limits from 0.90 to 0.91 for cluvfy (oravirt#423)
- oraswgi_install: use role oracluvfy for cluvfy during installation (oravirt#423)

Bugfixes
--------

- oradb_rman: Removed unwanted newlines from rman_backup.sh command line (oravirt#420)
- orahost: fix wrong permissions in filesystem | Create directories (oravirt#424)
- oraswdb_install: fix broken Transfer oracle installfiles to server (oravirt#421)
- reviewed entire roles/ code basis and removed unwanted indents from yaml multiline blocks (oravirt#420)

Known Issues
------------

- RAC installation with oracle_sw_copy=true not working

v4.6.0
======

Release Summary
---------------

This is the 1st Release of ansible-oracle 4.x with RAC support in expeimental stete.
The fixes from (oravirt#416) are very important for setups with more then 1 database on a host.
Please remove `oracle_db_mem_totalmb` from `oracle_databases` and set `sga_target` in `initparams` as a replacement.

Minor Changes
-------------

- RAC: Reenabled RAC-Support in 4.x (oravirt#418)
- molecule: Added 2nd database to tests (oravirt#417)
- oradb_facts: add attribute oradb_facts_ignore_unreachable to oracle_databases (oravirt#417)
- oradb_manage_db: Ignore errors during create/manage db when oradb_facts_ignore_unreachable=true (oravirt#417)
- oradb_manage_grants: check state from oracledb_facts during execution (oravirt#417)
- oradb_manage_parameters: check state from oracledb_facts during execution (oravirt#417)
- oradb_manage_pdb: check state from oracledb_facts during execution (oravirt#417)
- oradb_manage_profiles: check state from oracledb_facts during execution (oravirt#417)
- oradb_manage_redo: Disable role in RAC environments (oravirt#418)
- oradb_manage_redo: check state from oracledb_facts during execution (oravirt#417)
- oradb_manage_roles: check state from oracledb_facts during execution (oravirt#417)
- oradb_manage_services: check state from oracledb_facts during execution (oravirt#417)
- oradb_manage_statspack: check state from oracledb_facts during execution (oravirt#417)
- oradb_manage_tablespace: check state from oracledb_facts during execution (oravirt#417)
- oradb_manage_users: check state from oracledb_facts during execution (oravirt#417)
- orahost_ssh: Role rewritten with modern ansible modules (oravirt#418)
- orasw_download_patches: Download OPatch for GI/Restart (oravirt#415)

Breaking Changes / Porting Guide
--------------------------------

- oradb_manage_db: move echo for usage of ocenv from .bashrc to .bash_profile (oravirt#418)
- orasw_meta: added assert for oracle_db_mem_totalmb in oracle_databases (oravirt#414)
- orasw_meta: added variable orasw_meta_cluster_hostgroup for RAC (oravirt#418)
- orasw_meta: assert that cdb from oracle_pdbs is in oracle_databases (oravirt#417)

Bugfixes
--------

- global: removed redundant flatten(levels=1) filter on oracle_database/oracle_pdbs (oravirt#416)
- global: replaced `match` filter fith `equalto` to prevent partial matches where not wanted (oravirt#416)
- oradb_facts: Loop gathered facts only for first database from oracle_databases (oravirt#416)
- oradb_facts: Prevent re-using results from previous loop run when ignore_errors set to true (oravirt#416)
- oradb_manage_redo: Loop processed only first database from oracle_databases (oravirt#416)
- oradb_manage_statspack: Loops processed only first database/pdb from oracle_databases/oracle_pdbs (oravirt#416)
- oradb_rman: Loops processed only first database from oracle_databases (oravirt#416)
- orasw_meta_internal: replaced all odb[0]/opdb[0] with _odb_loop_helper/_opdb_loop_helper (oravirt#416)

v4.5.0
======

Minor Changes
-------------

- Change Shebang to /usr/bin/env bash (oravirt#409)
- Documentation updates (oravirt#389)
- build(deps): bump ansible-core from 2.15.8 to 2.15.9 in /tools/dev (oravirt#408)
- minor fixes for role separation in Oracle Restart (oravirt#409)
- oradb_manage_db: Assert SYS password in inventory before dbca (oravirt#409)

Breaking Changes / Porting Guide
--------------------------------

- Removed oracle_password - use default_gipass as replacement (oravirt#409)
- orahost: Removed fixed password for oracle and grid from defaults (oravirt#409)
- orasw_meta: Removed default passwords from default_dbpass and dbpasswords (oravirt#409)
- oraswgi_install: Removed default password from default_gipass (oravirt#409)

Security Fixes
--------------

- orahost: Removed fixed password for oracle and grid from defaults (oravirt#409)
- orasw_meta: Removed default passwords from default_dbpass and dbpasswords (oravirt#409)
- oraswgi_install: Removed default password from default_gipass (oravirt#409)

Bugfixes
--------

- orahost: fix for broken configure_hugepages=false (oravirt#412)
- orasw_meta: Removed warning from ansible (oravirt#409)

v4.4.2
======

Release Summary
---------------

This is a BETA Release of ansible-oracle. Do not use it in production environments!

Bugfixes
--------

- oradb_manage_wallet: bugfix for broken Remove DB-Credentials (oravirt#406)
- oradb_manage_wallet: bugfix for broken oracle_wallet_password (oravirt#406)
- oraswdb_manage_patches: refresh opatch lsinv after opatch rollback (oravirt#405)

v4.4.1
======

Release Summary
---------------

This is a BETA Release of ansible-oracle. Do not use it in production environments!

Bugfixes
--------

- oradb_manage_wallet: fixed wrong dbpassword assignment, added debug option for password (oravirt#404)

v4.4.0
======

Release Summary
---------------

This is a BETA Release of ansible-oracle. Do not use it in production environments!

Minor Changes
-------------

- ansible-doctor: Update to 4.0.1 (oravirt#397)
- oradb_manage_db: Added support for aliasnames for Oracle Wallet (oravirt#400)
- oradb_manage_db: allow multiline values for keys in sqlnet_ansible.ora (oravirt#400)
- oradb_manage_wallet: New role for managing Oracle Wallets (oravirt#400)
- pre-commit: Update multiple hooks (oravirt#397)

Security Fixes
--------------

- dependabo: Update ansible-core in dev-tools (oravirt#398)
- dependabo: bump ansible from 6.7.0 to 8.5.0 in /tools/ansible (oravirt#395)
- dependabo: bump tj-actions/changed-files from 31 to 41 in /.github/workflows (oravirt#396)
- oradb_manage_db: Remove visible password for sys, system and dbsnmp from dbca responsefile for 12.2+ (oravirt#401)

v4.3.0
======

Release Summary
---------------

This is a BETA Release of ansible-oracle. Do not use it in production environments!

Minor Changes
-------------

- ansible-lint v6.22.1 (oravirt#392)
- molecule: add tnsname configuration to shared inventory (oravirt#388)
- oradb_facts: Skip oracledb_facts when db not reachable (oravirt#387)

Bugfixes
--------

- common: install lsof for all RHEL/OL distributions (oravirt#391)
- oradb_manage_db: Bugfix for undefined variable listener_home_config (oravirt#386)
- orahost: Fix warning conditional statements should not include jinja2 templating (oravirt#391)

v4.2.0
======

Release Summary
---------------

This is a BETA Release of ansible-oracle. Do not use it in production environments!

Major Changes
-------------

- Ansible 7 (2.14) is new minimal version in ansible-oracle 4.x (oravirt#384)

Minor Changes
-------------

- example: added oracle_listeners_config and listener_installed due to new asserts in 4.0 (oravirt#384)
- experimental support for OracleLinux 9 (oravirt#384)
- molecule: Switch to RU 19.21 (oravirt#384)

Breaking Changes / Porting Guide
--------------------------------

- Ansible 7 (2.14) is new minimal version in ansible-oracle 4.x (oravirt#384)
- oraswdb_golden_image: Fixed wrong varible names oraswdb_golen_* to oraswdb_golden_* from breaking change oravirt#383 (oravirt#384)
- oraswgi_golden_image: Fixed wrong varible names oraswgi_golen_* to oraswgi_golden_* from breaking change oravirt#383 (oravirt#384)

Bugfixes
--------

- oraswdb_manage_patches: bugfix for wrong stage directory when oracle_sw_copy=true (oravirt#384)

v4.1.0
======

Release Summary
---------------

This is a BETA Release of ansible-oracle. Do not use it in production environments!

Minor Changes
-------------

- ansible-lint V6.20.3 (oravirt#383)
- molecule: new stage download to prepare dbfs stage (oravirt#383)
- molecule: new stage golden to create golden images (oravirt#383)
- oiraswgi: Added Support for gridSetup.sh -applyRU for 19c and 21c (oravirt#383)
- oraasm_manage_diskgroups: Refactoring and bugfixes for 4.0 (oravirt#383)
- oracle_opatch: replace sqlplus -V with oraversion for newer releases (oravirt#383)
- oraswdb_golen_image: Rename created archive to fixed name (oravirt#383)
- oraswgi_golen_image: Rename created archive to fixed name (oravirt#383)

Breaking Changes / Porting Guide
--------------------------------

- oraswdb_golen_image: New variable oraswdb_golen_image_create: false (oravirt#383)
- oraswgi_golen_image: New variable oraswgi_golen_image_create: false (oravirt#383)

Bugfixes
--------

- Bugfix for state=absent in oracle_databases with CDB (oravirt#383)
- molecule: Use shared inventory with download scenario (oravirt#383)
- oracle_opatch: fix wrong rolling parameter definition, fix broken opatch opatchauto rollback (oravirt#383)
- oradb_datapatch: allow execution of role with empty oracle_databases and oracle_pdbs (oravirt#383)
- oradb_manage_db: Regather oradb_facts after database change (oravirt#383)
- oradb_manage_statspack: Bugfix for nonCDB setups (oravirt#383)
- orahost: Do not set NOZEROCONF on SuSE platform (oravirt#383)

v4.0.0
======

Release Summary
---------------

This is a BETA Release of ansible-oracle. Do not use it in production environments!
The release introduce https://github.com/thegeeklab/ansible-doctor[ansible-doctor] for documentation with annotations.
Please make sure, that furture Pull-Requests have updated README.md included, when changes in annotations are included.
A new github Action will check for it.
Some variable defaults have been changed.

Minor Changes
-------------

- Added molecule to improve testing in development (oravirt#318)
- Renamed all playbooks for collection compatibility and added symbolic links (oravirt#318)
- ansible-lint 6.17.0 (oravirt#318)
- antsibull-changelog: Update to 0.23.0 in development tools (oravirt#318)
- common: ansible-doctor (oravirt#318)
- cxoracle: ansible-doctor (oravirt#318)
- cxoracle: removed pip installation for Python2 (oravirt#318)
- github Action ansible-doctor (oravirt#318)
- github Action changelog filecheck only during pull requests (oravirt#318)
- molecule: helper for easier development in ansible-oracle (oravirt#318)
- oradb_facts: new role for oracle_fact.py module (oravirt#318)
- oradb_manage_db: sys and system passwords could be different in database creation (oravirt#318)
- oradb_manage_profiles: added missing option mode for normal/sysdba connections (oravirt#318)
- oradb_manage_statspack: major code refactoring (oravirt#318)
- oradb_manage_tablespace: added missing option mode for normal/sysdba connections (oravirt#318)
- orahost: 1st test of ansible-doctor (oravirt#318)
- orahost: refactoring role (oravirt#318)
- orahost_cron: ansible-doctor (oravirt#318)
- orahost_logrotate: ansible-doctor (oravirt#318)
- orahost_meta: ansible-doctor (oravirt#318)
- orahost_meta: moved some variables from orahost into orahost_meta (oravirt#318)
- oraswdb_install: optimize installations with oracle_sw_copy (oravirt#318)
- oraswgi_instal: replace .profile_grid with ocenv (oravirt#318)
- oraswgi_meta: added asserts for inventory variables ()
- pre-commit: added ShellCheck Hook (oravirt#318)
- python-venv: helper for easier development in ansible-oracle (oravirt#318)
- replaced ansible_hostname with oracle_hostname in oracle manage roles (oravirt#318)
- rman_backup.sh: make scripte shellcheck happy (oravirt#318)

Breaking Changes / Porting Guide
--------------------------------

- INCOMPATIBLE CHANGE: Please replace configure_cluster with oracle_install_option_gi (oravirt#318)
- change configure_cluster to _oraswgi_meta_configure_cluster (oravirt#318)
- changed variable defaults for (oravirt#318)
- dbhome-conversion tool removed (oravirt#318)
- oracle_acfs: Rename module to disable it due to broken code (oravirt#318)
- oracle_asmdg: refactoring code, make it usable for ansible-doc, Python3 usable only (oravirt#318)
- oracle_asmvol: refactoring code, make it usable for ansible-doc, Python3 usable only (oravirt#318)
- oracle_awr: refactoring code, make it usable for ansible-doc, Python3 usable only (oravirt#318)
- oracle_datapatch: refactoring code, make it usable for ansible-doc, Python3 usable only (oravirt#318)
- oracle_directory: refactoring code, make it usable for ansible-doc, Python3 usable only (oravirt#318)
- oracle_facts: refactoring code, make it usable for ansible-doc, Python3 usable only (oravirt#318)
- oracle_gi_facts: refactoring code, make it usable for ansible-doc, Python3 usable only (oravirt#318)
- oracle_grants: refactoring code, make it usable for ansible-doc, Python3 usable only (oravirt#318)
- oracle_jobclass: refactoring code, make it usable for ansible-doc, Python3 usable only (oravirt#318)
- oracle_jobs: refactoring code, make it usable for ansible-doc, Python3 usable only (oravirt#318)
- oracle_jobschedule: refactoring code, make it usable for ansible-doc, Python3 usable only (oravirt#318)
- oracle_jobwindow: refactoring code, make it usable for ansible-doc, Python3 usable only (oravirt#318)
- oracle_ldapuser: refactoring code, make it usable for ansible-doc, Python3 usable only (oravirt#318)
- oracle_parameter: refactoring code, make it usable for ansible-doc, Python3 usable only (oravirt#318)
- oracle_pdb: refactoring code, make it usable for ansible-doc, Python3 usable only (oravirt#318)
- oracle_privs: refactoring code, make it usable for ansible-doc, Python3 usable only (oravirt#318)
- oracle_profile: refactoring code, make it usable for ansible-doc, Python3 usable only (oravirt#318)
- oracle_redo: refactoring code, make it usable for ansible-doc, Python3 usable only (oravirt#318)
- oracle_role: refactoring code, make it usable for ansible-doc, Python3 usable only (oravirt#318)
- oracle_rsrc_consgroup: refactoring code, make it usable for ansible-doc, Python3 usable only (oravirt#318)
- oracle_services: refactoring code, make it usable for ansible-doc, Python3 usable only (oravirt#318)
- oracle_sql: refactoring code, make it usable for ansible-doc, Python3 usable only (oravirt#318)
- oracle_sqldba: refactoring code, make it usable for ansible-doc, Python3 usable only (oravirt#318)
- oracle_stat_prefs: refactoring code, make it usable for ansible-doc, Python3 usable only (oravirt#318)
- oracle_tablespace: refactoring code, make it usable for ansible-doc, Python3 usable only (oravirt#318)
- oracle_user: refactoring code, make it usable for ansible-doc, Python3 usable only (oravirt#318)
- orahost: removed default values for host_fs_layout (oravirt#318)

Removed Features (previously deprecated)
----------------------------------------

- Remove old desupported playbooks from playbooks/desupported (oravirt#318)
- Removed duplicate role oraswgi_opatch. Use oraswgi_manage_patches (oravirt#318)
- Removed inventory folder, comes back in example at later time (oravirt#318)
- removed role oraemagent_install (oravirt#318)

Known Issues
------------

- Oracle Restart is not fully tested at the moment (oravirt#318)
- RAC support not availible in this release (oravirt#318)

v3.12.0
=======

Minor Changes
-------------

- oradb_facts: add missing attributes collected by oracle_facts module (oravirt#375)

Security Fixes
--------------

- oracle_awr: added no_log attribute to password fields (oravirt#375)
- oracle_facts: added no_log attribute to password fields (oravirt#375)
- oracle_job: added no_log attribute to password fields (oravirt#375)
- oracle_jobclass: added no_log attribute to password fields (oravirt#375)
- oracle_jobschedule: added no_log attribute to password fields (oravirt#375)
- oracle_jobwindow: added no_log attribute to password fields (oravirt#375)
- oracle_ldapuser: added no_log attribute to password fields (oravirt#375)
- oracle_rsrc_consgroup: added no_log attribute to password fields (oravirt#375)

Bugfixes
--------

- oradb_rman: better handle rman_jobs with state: absent (oravirt#374)

v3.11.0
=======

Minor Changes
-------------

- new vagrantbox example beginner_patching (oravirt#370)
- oradb_rman: added option state for cronjobs, disabled is optional now (oravirt#369)

Bugfixes
--------

- oradb_manage_db: bugfix for wrong IFILE path in tnsnames.ora and sqlnet.ora when readonly ORACLE_HOME is used (oravirt#371)

v3.10.1
=======

Bugfixes
--------

- oradb_facts: Bugfix for missing default variable definitions (oravirt#366)
- oradb_manage_grant: Bugfix for broken grant on pdb with db_domain (oravirt#365)

v3.10.0
=======

Minor Changes
-------------

- oracle_sqldba: refactoring code, make it usable for ansible-doc, Python3 usable only (oravirt#361)
- oradb_manage_db: create _DGMGRL SID in listener.ora for EE only (oravirt#359)

Bugfixes
--------

- Bugfix for missing Listener autostart and readonly Homes in systemd (oravirt#358)
- oracle_sqldba: Bugfix for Python3 (oravirt#361)
- oraswdb_install: shellchecker for manage_oracle_rdbms_procs.sh (oravirt#358)
- pre-commit: Bugfix for known issue from ansible-oracle 3.8.0 (oravirt#383)

v3.9.0
======

Release Summary
---------------

This release adds support for db_domain in init.ora for nonCDB and CDB. Read (oravirt#356) for requirements and notes.

Minor Changes
-------------

- Added support for db_domain in init.ora (oravirt#356)
- oradb_facts: Backported role from dev release (oravirt#356)
- oraswdb_install: fixed wrong creates in curl.yml (oravirt#354)

Bugfixes
--------

- oraswdb_install: enable CV_ASSUME_DISTID=OL7 for Golden-Image on OL/RHEL8 (oravirt#355)

v3.8.1
======

Bugfixes
--------

- oraswdb_install: bugfix for imagename in db_homes_config  (oravirt#352)

v3.8.0
======

Release Summary
---------------

This is ansible-oracle 3.8.0.
The target database server must have Python3 installaed which is automatically done with role `orahost`.
It is mandatory for the module `oracle_db` which is used in `oradb_manage_db`.

Minor Changes
-------------

- Add restart possibility after scope=spfile init parameters change (oravirt#342)
- Add state=restarted to oracle_db (oravirt#342)
- Remove deprecation warnings for community.general 7.x (oravirt#339)
- black: adding black to pre-commit (oravirt#343)
- flake8: adding flake8 to pre-commit (oravirt#343)
- github Actions: adding Action for black and flake8 (oravirt#343)
- ocenv: version 2023-06-06 of ocenv environment script (oravirt#347)
- oracle_db: Refactoring code for flake8 (oravirt#342)

Breaking Changes / Porting Guide
--------------------------------

- cx_Oracle: requires Python3 installed on target system  (oravirt#342)
- cx_oracle: Added installation of cx_Oracle for Python3 (oravirt#346)
- oradb_manage_db: requires Python3 installed on target system  (oravirt#342)

Deprecated Features
-------------------

- modules: all modules will loose support for Python2 in ansible-oracle 4.0.0  (oravirt#346)

Bugfixes
--------

- common: removed assert for python due to oravirt#346 (oravirt#350)
- orasw_download_patches: added missing assert for oracle_sw_source_local (oravirt#340)
- oraswdb_install: changed oracle_databases to db_homes_installed for installation source of ORACLE_HOMEs (oravirt#348)
- oraswdb_manage_patches: Bugfix for missing opatch or opatchauto in db_homs_config dict (oravirt#349)
- pre-commit: added antsibull-changelog-lint (oravirt#345)
- pre-commit: moved ansible-lint to end of pre-commit hooks (oravirt#344)

Known Issues
------------

- pre-commit: Ignore [WARNING] The 'rev' field of repo 'https://github.com/ansible-community/antsibull-changelog.git'. This will be fixed with next antsibull-changelog release.

v3.7.0
======

Minor Changes
-------------

- added task to REGISTER DATABASE in Rman Catalog (oravirt#336)
- ansible-lint: Update to 6.14.4 (oravirt#329)
- orahost: improve oracle os packages selection for Suse (oravirt#337)

v3.6.0
======

Minor Changes
-------------

- added new orasw_download_patches role (oravirt#332)
- common: assert python2 interpreter on OL/RHEL7 (oravirt#330)
- github action: deploy collection (oravirt#324)
- github action: stale issues & PRs  (oravirt#326)
- orasw_meta: added central assert tasks for ansible-oracle (oravirt#325)

v3.5.1
======

Bugfixes
--------

- oradb_manage_tablespace: added missing defaults for password (oravirt#323)

v3.5.0
======

Release Summary
---------------

This is a small monthly release of ansible-oracle.

Minor Changes
-------------

- add configuration variables for pam_limits to orahost (oravirt#317)

Deprecated Features
-------------------

- Removal of deprecated directory /inventory from repository with next release.

v3.4.0
======

Minor Changes
-------------

- oradb_manage_db: customize ocenv initialization in bashrc (oravirt#310)

Bugfixes
--------

- Fixed oracle packages for SLES 15.3 (oravirt#311)

v3.3.0
======

Release Summary
---------------

This Release introduce ASM Filter Driver Support for Oracle Grid-Infrastructure/Restart. It is experimental for the moment, because it requires more testing in the field.

Minor Changes
-------------

- Documentation: Added feauturelist and missing picture (oravirt#299)
- Replace include with include_tasks due to deprecation warning (oravirt#301)
- Update ocenv to 2022-11-22 (oravirt#305)
- added support to upgrade the timezone in the database using the oradb_tzupgrade role (oravirt#291)
- ansible-lint: move to v6.8.2 (oravirt#290)
- documentation: New Beginners Guide (oravirt#293)
- experimental support for ASMFD (Filter Driver) (oravirt#297)
- github-actions: Add development branch to Actions (oravirt#295)
- oradb_manage_db: support for dbca custom scripts (oravirt#300)
- pre-commit: move to v4.3.0 (oravirt#290)

Deprecated Features
-------------------

- inventory structure will be moved to new examples directory (oravirt#293)
- vagrant folder will be moved to examples (oravirt#293)

Bugfixes
--------

- common, orahost, oraswdb_install: Make some of the j2 templates source configurable (oravirt#296)
- fix oradb_manage_grants (oravirt#306)
- oraasm_manage_diskgroups: Added support for ASMFD (oravirt#302)
- oracle_datapatch: Fix password alias (oravirt#304)
- oradb_manage_db: Add option to set the path of the dbca template (oravirt#292)
- oraswdb_install: Fix oracle export environment variables (oravirt#294)
- pre-commit: added some extra hooks (oravirt#291)

Known Issues
------------

- Problem Instance <db_unique_name> is not running during DBCA in RAC (opitzconsulting#91)
- removal of database not working when db_name <> db_instance_name (opitzconsulting#28)
- wrong ORACLE_BASE in RAC with role sepepration (oravirt#259)

v3.2.0
======

Bugfixes
--------

- oracle_sqldba module: Use byte streams for sqlplus process communication.
- oradb-manage-db: Make the deployment of ocenv configurable (#285)
- oraswdb_install: Make it possible to install Oracle 19.3 on RedHat 8 (#284)

v3.1.0
======

Release Summary
---------------

The switch to ansible-lint 0.6.1 introduced a lto of changes in 3.1.0. Hopefully nothing brokes by that.

Minor Changes
-------------

- Development helper install_collection.sh (#279)
- READMEs rewritten (#268)
- Support of Read-Only ORACLE_HOMEs (#273)
- ansible-lint: Move to  v6.6.1 (#277)
- ansible-lint: linting and github actions for playbooks and inventory (#270)
- ansible-lint: removed disabled rules for v6.6.1 (#280)
- github Actions: check antsibull changelog files (#276)
- github actions: antsibull-changelog removed obsolete branches (#270)
- inventory: New Inventory for has (#272)
- inventory: replaced old example inventory (#268)
- new playbooks for future inventory (#268)
- using ansible in docker container (#268)
- vagrant: Vagrantfile for dbfs & has (#272)

Removed Features (previously deprecated)
----------------------------------------

- desupported leftover racattackl-install.yml (#272)

Security Fixes
--------------

- orahost: fix permissions for sudoers (#263)
- orahost: security: changed default for configure_oracle_sudo to false (#263)

Bugfixes
--------

- ansible-lint: removed name[play] from execptions (#272)
- fix for oracle_packages with SLES 15 and 15.3 (#282)
- fixed/fully implemented rman catalog support in oradb_rman (#278)
- fixes transparent huge pages handling for SLES 15.x (#282)
- github actions: ansible-lint: removed args due to deprecation warning (#270)
- oradb_manage_db: Bugfix listener.ora for multiple Instances on 1 host (#275)
- oradb_manage_db: add missing netca.rsp.19.3.0.0.j2 (#267)
- oradb_manage_db: new defaults for role (#268)
- orahost: new defaults for role (#268)
- orahost_ssh: added block with configure_cluster check (#271)
- orahost_storage: add --script to parted (#264)
- orasw_meta: added tasks/mount_stage_remote.yml (#269)
- orasw_meta: added tasks/umount_stage_remote.yml (#269)
- orasw_meta: new defaults for role (#268)
- requirements.yml: removed ansible-oracle due to loop in ansible-lint (#270)

v3.0.0
======

Release Summary
---------------

ansible-oracle has been converted into a collection.
This release starts using antsibull-changelog for managing the CHANGELOG.rst.

Major Changes
-------------

- Added antsibull-changelog for managing the CHANGELOG.rst (opitzconsulting#102)
- moved ansible-oracle into a collection (opitzconsulting#99)

Minor Changes
-------------

- Parameter oracle_asm_disk_string could be set when asmlib is used (opitzconsulting#82)
- Refactoring oraswgi-install for 19c and 21c (opitzconsulting#82)
- Removed parameter -ignorePrereq during GridSetup.sh (opitzconsulting#82)
- Replace broken .profile_* Envrionmentscript with ocenv (opitzconsulting#85)
- added execution of runcluvfy.sh before GridSetup.sh (opitzconsulting#82)
- added extra debug tasks with "msg: install-home-gi | Start .." before long running tasks (opitzconsulting#82)
- added support for updating opatch under 19c and 21c (opitzconsulting#98)
- added support to interpret password as hash instead of plaintext in dbpasswords by setting users[*].password_is_hash=true (opitzconsulting#81)
- ansible-lint: move to ansible-lint-action@v6.5.2 (opitzconsulting#261)
- merge ansible-oracle-modules/oc into plugins/modules (opitzconsulting#103)
- new way installing cvuqdisk.rpm in Grid-Infrastructure (opitzconsulting#82)
- ocenv: update to 2022-08-10 (#261)
- oradb-manage-db: use custom DBCA-Templates from ORACLE_HOME directly (opitzconsulting#87)
- orahost: add new attributes to host_fs_layout (opitzconsulting#96)
- oraswgi: assert OL8 and GI 19.3 without RU (opitzconsulting#84)
- oraswgi: move from package to yum for cvuqdisk.rpm (opitzconsulting#84)
- refactoring the includes for 19c and 21c (opitzconsulting#82)
- removed all check exceptions from .ansible-lint (opitzconsulting#99)
- uid/gid/passwd attribute in oracle_users/grid_users/oracle_groups is now optional (opitzconsulting#107)
- update ansible-lint for git pre-commit to v6.3.0 (opitzconsulting#99)

Breaking Changes / Porting Guide
--------------------------------

- Ansible 2.9+ needed (opitzconsulting#99)
- moved old playbooks to playbooks folder (opitzconsulting#99)
- rename all roles with '-' in name to '_' (opitzconsulting#99)
- renamed variable for EE-Options in Binaries (opitzconsulting#99)

Removed Features (previously deprecated)
----------------------------------------

- role removed: oraasm-createdg - replaced by oraasm_manage_diskgroups (opitzconsulting#97)
- role removed: oradb-create - replaced by oradb_manage_db (opitzconsulting#97)
- role removed: oradb-delete - replaced by oradb_manage_db (opitzconsulting#97)
- role removed: oradb-failover - should be implemented in oraswgi-install -no replacement availible (opitzconsulting#97)
- role removed: oraswgi-clone - not working with current Oracle versions, no replacement availible (opitzconsulting#97)

Bugfixes
--------

- added asmoper to oracle user in orahost (opitzconsulting#82)
- be less verbose during ansible-playbook (opitzconsulting#101)
- does not require host_fs_layout to have "disks" attribute when "configure_host_disks==false" (opitzconsulting#108)
- fixed gold image copy path (opitzconsulting#92)
- fixes a problem where oracle user home directory has been hardcoded to be under /home (opitzconsulting#93)
- make ansible-lint more happy due to new rules (opitzconsulting#94)
- make collection compatble for galaxy.ansible.com (opitzconsulting#101)
- oracle_db: Set SYSTEM password when creating a DB
- oracle_profile: make it compatible for Python3 (opitzconsulting#95)
- oradb_manage_grants & oradb_manage_users: pass container and container_data parameters to modules
- oradb_manage_statspack: Bugfix for db.state <> present
- oraswgi_install: fixed wrong script task to shell (#261)
- remove auto execution of ocenv from .bashrc (opitzconsulting#100)

Known Issues
------------

- Problem Instance <db_unique_name> is not running during DBCA in RAC (opitzconsulting#91)
- removal of database not working when db_name <> db_instance_name (opitzconsulting#28)
- wrong ORACLE_BASE in RAC with role sepepration (#259)
