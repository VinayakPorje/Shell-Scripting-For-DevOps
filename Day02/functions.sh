#!/bin/bash



function check_it(){

read -p "Last sem marks:" Marks
read -p "Last year date:" Date

if [[ $Marks == "100" ]];
then
	echo "Your 1st"
	
elif [[ $Date == "7" ]];
then
  	echo "give exam again"
else
        echo "Try something else"	
fi
}

#call function
check_it
