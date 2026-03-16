@echo off

set PYTHON=
set GIT=
set VENV_DIR=
set STABLE_DIFFUSION_REPO=https://github.com/w-e-w/stablediffusion.git
set COMMANDLINE_ARGS=--no-half --medvram --xformers

call webui.bat
