function periodic_task {

    if [[ ! -e .date && ! -e .periodic_task ]] 
    then
        date=$(date | cut -d " " -f2)
        echo $date >.date
        echo "" > .periodic_task
        chmod 700 .periodic_task
        ~/.periodic_task
        echo " "

    else
        dt=$(<.date)
        tdt=$(date | cut -d " " -f2)
        dif=$((tdt-dt))
        if [ $dif != 0 ]
        then
            ~/.periodic_task
            echo $tdt > .date
            echo " "
        else
            echo ""
        fi

    fi
}

periodic_task