#!/bin/bash -e


create_dir()
{
    local DIR_NAME=$1

    if [[ -e ${DIR_NAME} ]]
    then
        if [[ ! -d ${DIR_NAME} ]]
        then
            echo "${DIR_NAME} already exists, but it is not a directory."
            exit
        fi
    else
        echo create dir : ${DIR_NAME}
        mkdir -p ${DIR_NAME}
    fi
}


create_file()
{
    local FILE_NAME=$1


    DIR_NAME=$(dirname ${FILE_NAME})
    create_dir ${DIR_NAME}


    if [[ -e ${FILE_NAME} ]]
    then
        if [[ ! -f ${FILE_NAME} ]]
        then
            echo "${FILE_NAME} already exists, but it is not a file."
            exit
        fi
    else
        echo create file : ${FILE_NAME}
        touch ${FILE_NAME}
    fi
}



if [[ $# != 1 ]]
then
    echo "invalid number of argument"
    echo usage $(basename $0) : <namespace>[::<namespace>]::class_name
    exit
fi


FULLY_QUALIFIED_CLASS=$1

CXX_NAME_REGEX="[[:alpha:]_][[:alnum:]_]+"

if [[ ! ${FULLY_QUALIFIED_CLASS} =~ ^${CXX_NAME_REGEX}(::${CXX_NAME_REGEX})*::${CXX_NAME_REGEX}$ ]]
then
    echo "invalid class name : \"${FULLY_QUALIFIED_CLASS}\". abort"
    exit
fi


ROOT_DIR=$(git rev-parse --show-toplevel)
FULLY_QUALIFIED_CLASS_PATH=$(echo ${FULLY_QUALIFIED_CLASS} | sed 's/::/\//g')

CREATE_HEADER_IN_SRC=0
if [[ -d ${ROOT_DIR}/include ]]
then
    create_file ${ROOT_DIR}/include/${FULLY_QUALIFIED_CLASS_PATH}.h
else
    CREATE_HEADER_IN_SRC=1
fi

if [[ -d ${ROOT_DIR}/src ]]
then
    if [[ ${CREATE_HEADER_IN_SRC} == 1 ]]
    then
        create_file ${ROOT_DIR}/src/${FULLY_QUALIFIED_CLASS_PATH}.h
    fi
    create_file ${ROOT_DIR}/src/${FULLY_QUALIFIED_CLASS_PATH}.cpp
else
    echo "no \"src\" directory found, are you in a project (sub)directory?"
fi




if [[ -d ${ROOT_DIR}/test/unit ]]
then
    create_file ${ROOT_DIR}/test/unit/${FULLY_QUALIFIED_CLASS_PATH}.test.cpp
fi
