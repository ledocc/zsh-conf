

export CHARLES_ROOT=${HOME}/mbin/charles
export PATH=${CHARLES_ROOT}/bin:${PATH}

CHARLES_CERT_FILENAME=charles-proxy-ssl-proxying-certificate

charles__enable_certificats()
{
    sudo cp ${HOME}/.charles/ca/${CHARLES_CERT_FILENAME}.crt /usr/local/share/ca-certificates
    sudo update-ca-certificates
}

charles__disable_certificats()
{
    sudo rm -f /usr/local/share/ca-certificates/${CHARLES_CERT_FILENAME}.crt /etc/ssl/certs/${CHARLES_CERT_FILENAME}.pem
    sudo update-ca-certificates
}


alias charles__enable_proxy="export http_proxy=http://127.0.0.1:8888"
alias charles__disable_proxy="unset http_proxy"
