MODEL_PATH=$1
NUM_GPUS=5 
BATCH_SIZE=50
PROMPT_TEMPLATE="alpaca"

python -m eval_vllm.driver \
    --model_name_or_path $MODEL_PATH \
    --batch_size $BATCH_SIZE \
    --tensor_parallel_size $NUM_GPUS \
    --prompt_template $PROMPT_TEMPLATE