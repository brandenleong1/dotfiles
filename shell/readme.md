# Shell

Place `.inputrc` in the home directory (`~/.inputrc`)
Place `.bashrc` in the home directory (`~/.bashrc`), and copy the `bashrc.d` folder to `~/.bashrc.d`

### `bashrc.d`

`.bashrc` only sources the snippets listed in `~/.bashrc.d/enabled`, from top to bottom. To turn a snippet off, comment out its line with `#`.

`enabled` decides what each machine loads, so different machines can keep different lists.

* `aliases.bash` - coloured `ls` and `grep`
* `prompt.bash` - `PS1`
* `env.bash` - `TERM`, `EDITOR`, and `~/.local/bin` on `PATH`
* `git-completion.bash` - git tab completion (Arch path)
* `terminal.bash` - turns off XON/XOFF flow control (`stty -ixon`)

