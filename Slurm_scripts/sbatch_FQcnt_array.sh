#!/usr/bin/env bash

# Submit job as follows.
# sbatch <script_name>.sh  
# squeue

#SBATCH --job-name=FQcnt
#SBATCH --error=stdeo/FQcnt%A_%a.err
#SBATCH --output=stdeo/FQcnt%A_%a.out
#SBATCH --account=green
#SBATCH --partition=all.q
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --array=0-4620

i=${SLURM_ARRAY_TASK_ID}
CMD="This is array task $i"
echo $CMD

HOST=$(hostname)
echo "Running on host: $HOST"

INFILES="/nfs5/HORT/Vining_Lab/RawData/hemp/Illumina/SAS_fiber_hemp/2026_data/He
mp_pool1_done/*fastq.gz"

MY_FILE=( `ls -1 ${INFILES}`)

# Seconds since the shell was spawned, reset to zero here.
SECONDS=0

#CMD="zgrep -c '^@' ${MY_FILE[$i]} >> FQcounts.txt"
#CMD="zgrep -c '^@' ${MY_FILE[$i]}"
#CMD="MY_OUT=$($CMD)"

CMD="result=$(zgrep -c '^@' ${MY_FILE[$i]})"

#
echo $CMD
#
eval $CMD

echo
date
echo

#echo "filesize ${MY_FILE[$i]}: $MY_OUT"
echo "filesize ${MY_FILE[$i]}: $result"


# Report elapsed time.
echo
ELAPSED="Elapsed: $(($SECONDS / 3600))hrs $((($SECONDS / 60) % 60))min $(($SECONDS % 60))sec"
echo $ELAPSED

##### ##### ##### ##### #####
# EOF.
