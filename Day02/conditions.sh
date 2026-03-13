#!/bin/bash


<< disclaimer
This is just for information
disclaimer


read -p "jeth ne mud ke ksina dekha:" bandi
read -p "jetha pyaar percentage:" pyaar


if [[ ${bandi} == "daya babahi" ]]; 
then 
     echo "jetha is loyal"
elif [[ ${pyaar} -ge 100 ]];

then   
      echo "jetha is loyal"	
else
     echo "jetha is not loyal"
fi     
