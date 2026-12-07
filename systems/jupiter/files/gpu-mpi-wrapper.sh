#!/bin/bash
export GPU_MAP=(0 1 2 3)
export NUMA_MAP=(0 1 2 3)
export NIC_MAP=(0 1 2 3)
export GPU=$SLURM_LOCALID
export NUMA=$SLURM_LOCALID
export NIC=$SLURM_LOCALID
export CUDA_VISIBLE_DEVICES=$GPU
export UCX_NET_DEVICES=${UCX_NET_DEVICES:-mlx5_${NIC}:1}

echo "RANK $SLURM_LOCALID using NUMA $NUMA, GPU $GPU, NIC $UCX_NET_DEVICES"
exec numactl -m $NUMA -N $NUMA "$@"
