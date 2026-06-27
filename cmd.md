./run.sh

new file 

cec examples/hello.strl

gcc loop.c loop.main.c -o loop.exec

./loop.exec -c 10

docker compose run --rm esterel-env ./run_esterel.sh examples/trap.strl