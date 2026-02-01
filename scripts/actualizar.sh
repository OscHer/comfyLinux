#!/usr/bin/env bash

######################################################################
# @author      : Óscar Heredia (65867332+OscHer@users.noreply.github.com)
# @file        : actualizar.sh
# @created     : domingo feb 01, 2026 20:38:03 CET
#
# @description : Actualiza el sistema de forma automática y desatendida
#                y elimina paquetes innecesarios.
#                Usar con precaución
######################################################################

apt update && echo && echo "Actualizada lista de paquetes"
apt upgrade -y && echo && echo "Sistema actualizado"
apt autoremove -y && echo && echo "Paquetes innecesarios eliminados"

