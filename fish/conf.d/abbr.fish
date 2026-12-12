# zoxide
abbr -ag j z
abbr -ag ji zi

# bat
if type -q bat
    abbr -ag cat bat
end

# eza
if type -q eza
    abbr -ag ls "eza --group-directories-first"
    abbr -ag ll "eza -lhag --group-directories-first"
    abbr -ag lr "eza -lhag --tree --group-directories-first"
else
    abbr -ag ll "ls -la"
end

# ttv-cli
abbr -ag t ttv-cli
abbr -ag tw "ttv-cli w"
abbr -ag tl "ttv-cli l"
abbr -ag tv "ttv-cli v"

# zellij
abbr -ag zj zellij

# vim
abbr -ag n nvim
abbr -ag vi nvim
abbr -ag vim:p "vim -u ~/dev/courses/vim/practical-vim/essential.vim"
abbr -ag vimconfig "nvim ~/.config/nvim/init.lua"
abbr -ag vimdiff "nvim -d"

#emacs
abbr -ag e "emacsclient -c -a 'emacs'"

# clam
abbr -ag av_update "freshclam -v"
abbr -ag av_scan "clamscan -r -i /"
abbr -ag av_remove "clamscan -r -i --remove=yes /"

# tmux
abbr -ag tmuxconfig "nvim ~/.tmux.conf"

# yt-dlp
abbr -ag yt "yt-dlp -q --progress --geo-bypass --write-subs --sub-langs en -o '~/Movies/tmp/%(title)s-%(id)s.%(ext)s'"
abbr -ag yt:p "yt-dlp -f 'bv*+ba/b' -q --progress --geo-bypass --yes-playlist --write-subs --sub-langs en -o '~/Movies/tmp/%(playlist_title)s/%(title)s-%(id)s.%(ext)s'"
abbr -ag yt:ps "yt-dlp -f 'bv*+ba/b' -q --progress --geo-bypass --yes-playlist --write-subs --sub-langs en -o '~/Movies/tmp/%(playlist_title)s/%(title)s-%(id)s.%(ext)s' --playlist-start"
abbr -ag yt:pe "yt-dlp -f 'bv*+ba/b' -q --progress --geo-bypass --yes-playlist --write-subs --sub-langs en -o '~/Movies/tmp/%(playlist_title)s/%(title)s-%(id)s.%(ext)s' --playlist-end"
abbr -ag yt:c "yt-dlp -f 'bv*+ba/b' -q --progress --geo-bypass --write-subs --sub-langs en -o '~/Movies/tmp/%(channel)s/%(title)s-%(id)s.%(ext)s'"

# zsh config
abbr -ag zshconfig "nvim ~/.zshrc"
abbr -ag zshstart "source ~/.zshrc"

# fish config
abbr -ag fishconfig "nvim ~/.config/fish/config.fish"

# rust
abbr -ag rustdoc "rustup doc --toolchain=stable-x86_64-apple-darwin"

# lazygit
abbr -ag lg lazygit

# git
abbr -ag g git
abbr -ag ga 'git add'
abbr -ag gb 'git branch'
abbr -ag gbl 'git blame'
abbr -ag gc 'git commit -m'
abbr -ag gca 'git commit --amend -m'
abbr -ag gco 'git checkout'
abbr -ag gcob 'git checkout -b'
abbr -ag gcom "git checkout main"
abbr -ag gcp 'git cherry-pick'
abbr -ag gd 'git diff'
abbr -ag gf 'git fetch'
abbr -ag gl 'git log'
abbr -ag gm 'git merge'
abbr -ag gp 'git push'
abbr -ag gpf 'git push --force-with-lease'
abbr -ag gpl 'git pull'
abbr -ag gpr 'git pull --rebase'
abbr -ag gr 'git remote'
abbr -ag grb 'git rebase'
abbr -ag gs 'git status'
abbr -ag gst 'git stash'

abbr -ag opus 'claude --model claude-opus-4-5'

abbr -ag c 'sudo -u llm codex'

# rex
abbr -ag rexconfig "nvim ~/.config/rex/init.lua"
abbr -ag rexr "rex config check && rex config reload"
