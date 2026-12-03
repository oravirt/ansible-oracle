{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  buildInputs = [
    pkgs.wslu # needed only on WSL2
    pkgs.bashInteractive
    pkgs.bash-completion
    pkgs.python313
    pkgs.shellcheck
    pkgs.tig
    pkgs.ncdu
    # pkgs.packer
    pkgs.go-task
    pkgs.jq
    pkgs.yq
    pkgs.gh   # needed for renovate
    pkgs.renovate
    pkgs.go   # needed for renovate: go.sum of website/go.mod (Docsy)

  ];

  shellHook = ''
    # (Re)create a venv when it is missing or when the requirements file or
    # the Python interpreter (nix store path) changed since the last install.
    # The checksum is written only after a successful pip install, so a failed
    # install is retried on the next nix-shell start.
    setup_venv() {
      local venv_dir=$1 req_file=$2
      local stamp=$venv_dir/.requirements.sha256
      local want
      want=$( { sha256sum "$req_file"; readlink -f "$(command -v python)"; } | sha256sum | cut -d' ' -f1)
      if [ -f "$stamp" ] && [ "$(cat "$stamp")" = "$want" ]; then
        return 0
      fi
      echo "setup_venv: (re)creating $venv_dir from $req_file"
      rm -rf "$venv_dir"
      python -m venv "$venv_dir" \
        && "$venv_dir/bin/pip" install --upgrade pip \
        && "$venv_dir/bin/pip" --require-virtualenv install -r "$req_file" \
        && echo "$want" > "$stamp"
    }

    setup_venv .venv/ansible-doctor tools/dev/requirements_doctor.txt
    setup_venv .venv/antsibull      tools/dev/requirements_antsibull.txt
    setup_venv .venv/ansible-2.16   tools/dev/requirements_dev_2.16.txt
    setup_venv .venv/ansible-2.19   tools/dev/requirements_dev_2.19.txt
    # 1st .venv dir for ansible-navigator etc.
    setup_venv .venv/ansible-oracle tools/dev/requirements_dev.txt
    . .venv/ansible-oracle/bin/activate
    unset -f setup_venv
  '';
}
