git submodule sync --recursive
git submodule update --init --remote --recursive
git add .
git commit -m "chore: update submodules"
git push origin master
