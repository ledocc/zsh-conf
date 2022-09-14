#!/bin/zsh


GIT_FLOW_CDMPLETION_PATH=${HOME}/mbin/git-flow-completion/git-flow-completion.zsh
if [[ -f ${GIT_FLOW_CDMPLETION_PATH} ]]
then
    source ${GIT_FLOW_CDMPLETION_PATH}
fi

alias tall='tig --all'
alias gkall='gitk --all'

function git__get_root_repo()
{
    local repo=${1:-$(pwd)}

    local ROOT_REPO=$(git -C "${repo}" rev-parse --show-toplevel)
    if [[ "x${ROOT_REPO}x" == "xx" ]]
    then
        shocc__errcho "git__get_root_repo : you are not in a git repository."
        return 1
    fi

    echo "${ROOT_REPO}"
    return 0
}

function git__get_version_file()
{
    local ROOT_REPO=$(git__get_root_repo $1) || return 1

    local VERSION_FILE=${ROOT_REPO}/version.txt
    if [ ! -f ${VERSION_FILE} ]
    then
        shocc__errcho "git__set_version: no such file : \"${VERSION_FILE}\""
        return 1
    fi

    echo ${VERSION_FILE}
    return 0
}

function git__get_or_create_version_file()
{
    local ROOT_REPO=$(git__get_root_repo $1) || return 1

    local VERSION_FILE=${ROOT_REPO}/version.txt
    if [ ! -f ${VERSION_FILE} ]
    then
        touch ${VERSION_FILE}
    fi

    echo ${VERSION_FILE}
    return 0
}

function git__set_version()
{
    local VERSION=$1
    if [[ "x${VERSION}x" == "xx" ]]
    then
        shocc__errcho "git__set_version: no version provided."
        shocc__errcho "usage: git__set_version <version>"
        return 1
    fi

    local VERSION_FILE=$(git__get_or_create_version_file) || return 2

    echo ${VERSION} > ${VERSION_FILE}
    return 0
}

function git__update_version()
{
    git__set_version $1 || return 1
    local VERSION_FILE=$(git__get_version_file) || return 1

    git add ${VERSION_FILE}
    git commit -m"chore(version): bump version to $1"
}

function git__checkout_and_update_branch()
{
    local BRANCH=$1
    if [[ "x${BRANCH}x" == "xx" ]]
    then
        echo "git__checkout_and_update_branch: no branch provided."
        echo "usage: git__checkout_and_update_branch <branch>"
        return 1
    fi

    git checkout ${BRANCH} || return 1
    git pull || return 2
}

function git__update_branch()
{
    local BRANCH=$1
    if [[ "x${BRANCH}x" == "xx" ]]
    then
        echo "git__update_branch: no branch provided."
        echo "usage: git__update_branch <branch>"
        return 1
    fi

    git co ${BRANCH} || return 1
    git pull || return 2
    git co - || return 3
}

function git__update_branch_if_exists()
{
    local BRANCH=$1
    if [[ "x${BRANCH}x" == "xx" ]]
    then
        echo "git__update_branch_if_exists: no branch provided."
        echo "usage: git__update_branch_if_exists <branch>"
        return 1
    fi

    if git__is_branch_exists ${BRANCH}
    then
        git__update_branch ${BRANCH} || return $?
    fi
}

function git__is_branch_exists()
{
    local BRANCH=$1
    if [[ "x${BRANCH}x" == "xx" ]]
    then
        echo "git__is_branch_exists: no branch provided."
        echo "usage: git__is_branch_exists <branch>"
        return 1
    fi

    local match_count=$(git branch -a --list "${BRANCH}" "origin/${BRANCH}"| wc -l)

    [[ $match_count > 0 ]]
}

function git__update_develop_and_master()
{
    git__update_branch develop || return $?
    git__update_branch master  || return $?
}

function version__split()
{
    VERSION_MAJOR=$(echo $1 | sed "s/\([0-9]\{1,\}\).*/\1/" )
    VERSION_MINOR=$(echo $1 | sed "s/[0-9]\{1,\}\.\([0-9]\{1,\}\).*/\1/" )
    VERSION_PATCH=$(echo $1 | sed "s/[0-9]\{1,\}\.[0-9]\{1,\}\.\([0-9]\{1,\}\).*/\1/" )
    VERSION_PRERELEASE=$(echo $1 | sed "s/[0-9]\{1,\}\.[0-9]\{1,\}\.[0-9]\{1,\}-\([^+]*\)\{1,\}.*/\1/" )
}

function version__get_release_candidate()
{
    local VERSION_PRERELEASE=$(echo $1 | sed "s/[0-9]\{1,\}\.[0-9]\{1,\}\.[0-9]\{1,\}-\([^+]*\)\{1,\}.*/\1/" )
    local VERSION_RELEASE_CANDIDATE=$(echo ${VERSION_PRERELEASE} | sed "s/rc\([0-9]\{1,\}\)/\1/" )
}

function git__version__get_from_version_file()
{
    local ROOT_REPO=$(git__get_root_repo $1) || return 1
    local VERSION_FILE=${ROOT_REPO}/version.txt

    if [[ -f ${VERSION_FILE} ]]
    then
        cat ${VERSION_FILE}
    fi
}

function git__get_version()
{
    local BRANCH=${1:-develop}
    git co ${BRANCH} > /dev/null         || return $?
    git pull > /dev/null                 || return $?
    git__version__get_from_version_file  || return $?
    git co - > /dev/null                 || return $?
}

function git__version__increment_minor
{
    local VERSION=$1
    if [[ "x${VERSION}x" == "xx" ]]
    then
        return 1
    else
        version__split ${VERSION}
        local VERSION=${VERSION_MAJOR}.$((${VERSION_MINOR}+1)).0
        echo ${VERSION}
        return 0
    fi
}

function git__version__increment_patch
{
    local VERSION=$1
    if [[ "x${VERSION}x" == "xx" ]]
    then
        return 1
    else
        version__split ${VERSION}
        VERSION=${VERSION_MAJOR}.${VERSION_MINOR}.$((${VERSION_PATCH}+1))
        echo ${VERSION}
        return 0
    fi
}

function git__version__make_develop
{
    local VERSION=$1
    if [[ "x${VERSION}x" == "xx" ]]
    then
        return 1
    else
        version__split ${VERSION}
        VERSION=${VERSION_MAJOR}.${VERSION_MINOR}.99
        echo ${VERSION}
        return 0
    fi
}

function git__flow__start_release()
{
    VERSION=$(git__get_version develop)                 || return $?
    VERSION=$(git__version__increment_minor ${VERSION}) || return $?

    shocc__log_and_do "update 'develop' branch" git__update_branch develop  || return $?
    shocc__log_and_do "update 'master' branch if exists" git__update_branch_if_exists master  || return $?

    shocc__log_and_do "start release" git flow release start ${VERSION}  || return $?
    shocc__log_and_do "set version to '${VERSION}'" git__update_version ${VERSION}  || return $?
}

function git__flow__finish_release()
{
    VERSION=$(git__get_version develop)                 || return $?
    VERSION=$(git__version__increment_minor ${VERSION}) || return $?

    local GIT_ROOT_REPO=$(git__get_root_repo)      || return $?
    version__split $(cat ${ROOT_REPO}/version.txt) || return $?
    [[ x${VERSION_PRERELEASE}x == xx ]]            || return 1

    shocc__log_and_do "finish release" git flow release finish ${VERSION} -m ${VERSION} || return $?
    shocc__log_and_do "push 'master' and tags" git push origin master:master --tags     || return $?

    shocc__log_and_do "checkout 'develop' branch" git co develop                        || return $?

    VERSION=$(git__version__make_develop ${VERSION})
    shocc__log_and_do "set version to '${VERSION}'" git__update_version ${VERSION}     || return $?
    shocc__log_and_do "push 'develop'" git push origin develop:develop                  || return $?
}

function git__flow__make_release()
{
    git__flow__start_release || return $?
    git__flow__finish_release || return $?
}

function git__flow__start_hotfix()
{
    VERSION=$(git__get_version master)                  || return $?
    echo VERSION=${VERSION}
    VERSION=$(git__version__increment_patch ${VERSION}) || return $?

    git__update_develop_and_master                      || return $?
    shocc__log_and_do "start hotfix ${VERSION}" git flow hotfix start ${VERSION} || return $?
    git__update_version ${VERSION} || return $?
}

function git__flow__finish_hotfix()
{
    VERSION=$(git__version__get_from_version_file) || return $?

    git flow hotfix finish ${VERSION} -m ${VERSION} -p
    local RESULT=$?
    if [[ ${RESULT} != 0 ]]
    then
        [[ $(git rev-parse --abbrev-ref HEAD) == "develop" ]] || return ${RESULT}
        [[ $(git status -s | grep UU | cut -d' ' -f2) == "version.txt" ]] || return ${RESULT}

        git__set_version $(cat version.txt | head -n2 | tail -n1 )
        git add version.txt
        git commit
        git flow hotfix finish ${VERSION} -m ${VERSION} -p
    fi
}

function __git__byd__package__commit_and_push()
{
    local VERSION=$1
    local DIRECTORY=$2

    git -C ${DIRECTORY} add id.cmake                                      || return 3
    git -C ${DIRECTORY} commit -m "chore(id): bump version to ${VERSION}" || return 4
    git -C ${DIRECTORY} tag -a ${VERSION} -m ${VERSION}                   || return 5
    git -C ${DIRECTORY} push origin master ${VERSION}                     || return 6
}


function git__byd__package__update_version()
{
    local VERSION=$1
    if [[ "x${VERSION}x" == "xx" ]]
    then
        echo "git__bydist__package__update_version: no version provided."
        echo "usage: git__bydist__package__make_release <version> [directory/to/byd/package]"
        return 1
    fi

    local regex="^[0-9](\.[0-9]+)*$"
    if [[ ! ${VERSION} =~ ${regex} ]]
    then
        echo "git__bydist__package__update_version: invalid version format. version have to match \"${regex}\"."
        return 1
    fi

    local VERSION=${VERSION}
    local REVISION=1
    local DIRECTORY=${2:-.}


    git co master || return $?
    git pull || return $?

    sed -i "s/\(set( *version \+\)[0-9]\+\(\.[0-9]\+\)*/\1 ${VERSION}/" ${DIRECTORY}/id.cmake || return 1
    sed -i "s/    VERSION.*/    VERSION \${version}-1/"                   ${DIRECTORY}/id.cmake || return 2

    __git__byd__package__commit_and_push ${VERSION}-${REVISION} ${DIRECTORY}
}


function git__byd__package__update_revision()
{
    local REVISION=$1
    if [[ "x${REVISION}x" == "xx" ]]
    then
        echo "git__bydist__package__make_release: no revision provided."
        echo "usage: git__bydist__package__make_release <revision> [directory/to/byd/package]"
        return 1
    fi
    local DIRECTORY=${2:-.}

    local VERSION=$(sed -n -e "s/set( *version \+\([0-9]\+\(\.[0-9]\+\)*\) *)/\1/p" ${DIRECTORY}/id.cmake)
    local regex="^[0-9](\.[0-9]+)*$"
    [[ ${VERSION} =~ ${regex} ]] || ( "echo can't found version, abort." && return 1 )


    sed "s/    VERSION.*/    VERSION \${version}-${REVISION}/"         ${DIRECTORY}/id.cmake || return 2

    __git__byd__package__commit_and_push ${VERSION}-${REVISION} ${DIRECTORY}
}

git__flow__init()
{
    git checkout develop || return 1
    git checkout master  || return 2

    git flow init <<EOF
master
develop
feature/
bugfix/
release/g
hotfix/
support/

EOF
}



git__testab__get_version_from_branch()
{
    local branch_name=$(git rev-parse --abbrev-ref HEAD)
    if [[ ! $branch_name =~ (stable|testing)/[0-9]\+\.[0-9]\+\.[0-9]\+ ]]
    then
        echo "invalid branch name"
        return 1
    fi

    version=$(echo $branch_name | cut -d '/' -f2)

    echo $version
}

git__testab__make_release()
{
    VERSION=$(git__testab__get_version_from_branch)                 || return $?

    shocc__log_and_do "update 'testing/${VERSION}' branch" git__update_branch testing/${VERSION}  || return $?
    shocc__log_and_do "update 'stable/${VERSION}' branch" git__update_branch stable/${VERSION}  || return $?

    git checkout stable/${VERSION} || return $?
    shocc__log_and_do "merge testing/${VERSION} in stable/${VERSION}" git merge --no-ff testing/${VERSION} || return $?

    git push
}
