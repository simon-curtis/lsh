# the status of case
case z in a) false;; esac; echo $?
false
case z in z) ;; esac; echo $?
case z in z) false;; esac; echo $?
case z in z) (exit 3) ;& y) ;; esac; echo $?
case z in esac; echo $?
