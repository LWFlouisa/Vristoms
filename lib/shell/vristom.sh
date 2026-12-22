#####################################################################################
#                                    Mathematics                                    #
#####################################################################################
function add() {
  ./bin/maths/add $1 $2
}

function sub() {
  ./bin/maths/sub $1 $2
}

function div() {
  ./bin/maths/div $1 $2
}

function mul() {
  ./bin/maths/mul $1 $2
}

function mod() {
  ./bin/maths/mod $1 $2
}

#####################################################################################
#                                Strings And Ristoms                                #
#####################################################################################
function enc() {
  local string=$1

  ./bin/strings/enc "$1"
}

function enclg() {
  local string=$1

  ./bin/strings/enclg "$1"
}

function ristom() {
  local string=$1

  ./bin/ristoms/ristom "$1"
}

function ristomlg() {
  local string=$1

  ./bin/ristoms/ristomlg "$1"
}
