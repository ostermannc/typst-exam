thumbnail:
    typst compile --root . --pages 1 template/main.typ thumbnail.png

install namespace="local":
    utpm pkg install --namespace {{namespace}} .

unlink namespace="local":
    utpm pkg unlink @{{namespace}}/hesso-exam --yes

reinstall namespace="local": 
    utpm pkg unlink @{{namespace}}/hesso-exam --yes
    utpm pkg install --namespace {{namespace}} .