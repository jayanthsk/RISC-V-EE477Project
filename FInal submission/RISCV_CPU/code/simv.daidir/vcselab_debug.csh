#!/bin/csh -f

cd /home/projects/ee477/team_13/RISCV_CPU/code

#This ENV is used to avoid overriding current script in next vcselab run 
setenv SNPS_VCSELAB_SCRIPT_NO_OVERRIDE  1

/home/lab.apps/vlsiapps_new//vcs/current/linux64/bin/vcselab $* \
    -o \
    simv \
    -nobanner \

cd -

