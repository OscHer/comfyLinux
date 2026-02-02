#!/usr/bin/env bash

######################################################################
# @author      : Óscar Heredia (65867332+OscHer@users.noreply.github.com)
# @file        : switchVirt.sh
# @created     : lunes feb 02, 2026 09:44:03 CET
#
# @description : Cambia entre los modos de virtualización KVM y VirtualBox
#                modificando los módulos del kernel que hay cargados.
######################################################################

# Funcion para obtener qué modulos están cargados
get_loaded_modules() {
    # Si kvm y kvm_intel están cargados:
    if lsmod | grep -qE '^(kvm|kvm_intel)'; then
        echo "KVM activo."
    elif lsmod | grep -q 'vboxdrv'; then
        echo "VirtualBox activo."
    else
        echo "Ningún módulo de virtualización activo."
    fi
}




