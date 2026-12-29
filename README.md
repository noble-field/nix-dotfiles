# Installation

### 1. Install Nix 
```sh
sh <(curl -L https://nixos.org/nix/install) --daemon
```

### 2. Install Nix Home Manager

```sh
nix-channel --add https://github.com/nix-community/home-manager/archive/master.tar.gz home-manager
nix-channel --update
nix-shell '<home-manager>' -A install
```

### 3. Enable Nix Flake
```sh
mkdir -p ~/.config/nix && \
echo "experimental-features = nix-command flakes" > ~/.config/nix/nix.conf    
```

### 4. Construct environment
```sh
sh <(curl -sL https://raw.githubusercontent.com/noble-field/nix-dotfiles/main/switch-remote.sh) ubuntu-server
```

In this example, you can set up the environment using the "ubuntu-server" configuration.

When building locally, follow this command:

```sh
./switch-local.sh ubuntu-server
```

### Management server

Use the `management-server` configuration for JupyterLab, Streamlit, and
Python data analysis tools. It inherits the `ubuntu-server` configuration:

```sh
./switch-local.sh management-server
```

Start JupyterLab with `jupyter lab` and a Streamlit application with
`streamlit run app.py`. Share analysis code as Python modules and exchange
experiment results through files such as CSV or Parquet.
