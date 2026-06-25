#!/bin/bash

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'

HEADER_C=$YELLOW
FAIL_C=$RED
SUCCESS_C=$GREEN

NC='\033[0m'

INSTALL_SCRIPT_DIR=/opt/itcs/share/dist
INSTALL_SCRIPT_FILE=$INSTALL_SCRIPT_DIR/vipnetcsp_pkg_manager.sh
CURRENT_SCRIPT_DIR="$(cd "$(dirname ${BASH_SOURCE[0]})" && pwd)"
CURRENT_SCRIPT_PATH=$CURRENT_SCRIPT_DIR/vipnetcsp_pkg_manager.sh

BASE64_INFOTECS_PUB_KEY_ASTRA_GPG=
BASE64_INFOTECS_PUB_KEY_ASTRA_GPG+="mN4EWZL4XiMBAIAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAQxAAMHAP9fv/SYqpOM5zm4"
BASE64_INFOTECS_PUB_KEY_ASTRA_GPG+="4CL7r+9AVj9uajRy/CpRTAzp2uI7fgACAgD8COKooOZRR9S9YxYDDhbRnIXJfwqcomcSK5arvOp+"
BASE64_INFOTECS_PUB_KEY_ASTRA_GPG+="j8gAAQEBAIAAAAAAAAAAAAAAAAAAAAFQ/ooYkpdhVMWc/Bk6zPWzAP9tgGroAzRpY2QrdoSl8QIg"
BASE64_INFOTECS_PUB_KEY_ASTRA_GPG+="9H1mMzpru4Wy6Vc666wRqQD/YOKdUTfuMmt+mvtPdlkRz+kEavLPFnMKs5ro96b+xkwAAQG0idCc"
BASE64_INFOTECS_PUB_KEY_ASTRA_GPG+="0LXQtNCy0LXQtNC10LIg0JTQvNC40YLRgNC40Lkg0KHQtdGA0LPQtdC10LLQuNGHICjQntCQ0J4g"
BASE64_INFOTECS_PUB_KEY_ASTRA_GPG+="0JjQvdGE0L7RgtC10LrRgSkgKNCa0LvRjtGHINC00LvRjyDQv9C+0LTQv9C40YHQuCDQn9CeKSA8"
BASE64_INFOTECS_PUB_KEY_ASTRA_GPG+="bWVkdmVkZXZAaW5mb3RlY3MucnU+iHoEEyMMACIFAlmS+doCGwMGCwkIBwMCBhUIAgkKCwQWAgMB"
BASE64_INFOTECS_PUB_KEY_ASTRA_GPG+="Ah4BAheAAAoJEE1EaJUYQbjf2aYA/0uS6F8ljDKFLHgw5qHWqVXrHu3yCpVeSwMHIld8aHVcAP4z"
BASE64_INFOTECS_PUB_KEY_ASTRA_GPG+="wjRJg/PJIohqdc4kCOp6WKw1x4oP853SZtT7juxRqIheBBAjDAAGBQJZkv5CAAoJEJ7bQLMs8SO3"
BASE64_INFOTECS_PUB_KEY_ASTRA_GPG+="0jAA/23rpTD/Ik5vxsBDpJWgrpLDOfzbwRAr3ki6fM2H4WMNAP44FSs5bRbmzsMKummNSrKtqUR1"
BASE64_INFOTECS_PUB_KEY_ASTRA_GPG+="/aHB+pQkkJRqKSELNg=="

BASE64_INFOTECS_PUB_KEY_ELBRUS_GPG=
BASE64_INFOTECS_PUB_KEY_ELBRUS_GPG+="mN4EXCNiryMBAIAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAQxAAMHAP9fv/SYqpOM5zm4"
BASE64_INFOTECS_PUB_KEY_ELBRUS_GPG+="4CL7r+9AVj9uajRy/CpRTAzp2uI7fgACAgD8COKooOZRR9S9YxYDDhbRnIXJfwqcomcSK5arvOp+"
BASE64_INFOTECS_PUB_KEY_ELBRUS_GPG+="j8gAAQEBAIAAAAAAAAAAAAAAAAAAAAFQ/ooYkpdhVMWc/Bk6zPWzAP4h4UTTvCyBLF82+CZme2WQ"
BASE64_INFOTECS_PUB_KEY_ELBRUS_GPG+="szTNPAQGrd7drVzCoKL/6QD9HohKoWVLsNDdoDWPghnrUGNjhtDZjLRIpLJx/9X/OpIAAQG0MUlu"
BASE64_INFOTECS_PUB_KEY_ELBRUS_GPG+="Zm9UZUNTIChLZXkgZm9yIHNpZ25pbmcpIDxtZWR2ZWRldkBpbmZvdGVjcy5ydT6IkAQTIwwAOBYh"
BASE64_INFOTECS_PUB_KEY_ELBRUS_GPG+="BO1WBIaOkYco2UQxnPhJtlRQSSnSBQJcI2KvAhsDBQsJCAcCBhUICQoLAgQWAgMBAh4BAheAAAoJ"
BASE64_INFOTECS_PUB_KEY_ELBRUS_GPG+="EPhJtlRQSSnS59UA/1BGYDju5uyzeHN/rPo1VnVoqnMPdO7VtLXHnyMZW7uDAP9oB74EXvOIsJR7"
BASE64_INFOTECS_PUB_KEY_ELBRUS_GPG+="7q/lBJqIAlFnEMCYXBq081XDgXZ4wIh1BBAjDAAdFiEEoS17W6/OQNh/1B2vyC1J/DZ1tvoFAlwj"
BASE64_INFOTECS_PUB_KEY_ELBRUS_GPG+="Yq8ACgkQyC1J/DZ1tvogegD/SOpByhNQHIaEyTSs36ontLWrH83hE9H5wey/Iw9e3qgA/Rv4HYiQ"
BASE64_INFOTECS_PUB_KEY_ELBRUS_GPG+="vKFfMbrjhyVTwKnXUnS8ne8Ot0C8uiZYDWVP"


ITCS_PUB_KEY_HAS_BEEN_INSTALLED=

usage()
{
cat <<EOF
Installing for ViPNet CSP Linux.
Usage: $0 [Command] <Options>
Example: $0 install --dist ../public/LSB_x86/deb
Command:
     install                 - install packages
     uninstall               - uninstall all packages
Options:
     -p | --package <pkg>     deb or rpm
     --platform <platform>    i686 or x86_64 or e2k
     --profile <profile>      product's installation profile (all, vipnet_csp, vipnet_csp_gui) [all]
     --dist <path>            Path to folder with packages
     --do-not-redirect        Do not redirect to installed script to remove packages
     -h | --help              Show this help
EOF
}

check_success()
{
     if [ $? -ne 0 ]; then
          echo -ne "$FAIL_C"
          echo "FAILED"
          echo -ne "$NC"
          safe_exit 1
     else
          echo -ne "$SUCCESS_C"
          echo "SUCCESSED"
          echo -ne "$NC"
     fi
}

check_fail()
{
     if [ $? -ne 0 ]; then
          echo -ne "$FAIL_C"
          echo "FAILED"
          echo -ne "$NC"
          safe_exit 1
     fi
}

IS_SOFTTOKEN_INSTALLED=

check_softtoken_installation()
{
     local PACKAGE_TYPE="$1"
     local PACKAGE_NAME="itcs-softtoken"

     case "$PACKAGE_TYPE" in
          "deb" )
          dpkg -l $PACKAGE_NAME > /dev/null 2>&1
          if [[ $? -eq 0 ]]; then
               IS_SOFTTOKEN_INSTALLED="yes"
          else
               IS_SOFTTOKEN_INSTALLED="no"
          fi
          ;;

          "rpm" )
          rpm -q $PACKAGE_NAME > /dev/null 2>&1
          if [[ $? -eq 0 ]]; then
               IS_SOFTTOKEN_INSTALLED="yes"
          else
               IS_SOFTTOKEN_INSTALLED="no"
          fi
          ;;

          * )
          echo -ne "$FAIL_C"
          echo -"Fail to check $PACKAGE_NAME package installation - wrong package type \"$PACKAGE_TYPE\""
          echo -ne "$NC"
          safe_exit 1
          ;;
     esac
}

IS_UPRNG_INSTALLED=

check_uprng_installation()
{
     local PACKAGE_TYPE="$1"
     local PACKAGE_NAME="itcs-uprng"

     case "$PACKAGE_TYPE" in
          "deb" )
          dpkg -l $PACKAGE_NAME > /dev/null 2>&1
          if [[ $? -eq 0 ]]; then
               IS_UPRNG_INSTALLED="yes"
          else
               IS_UPRNG_INSTALLED="no"
          fi
          ;;

          "rpm" )
          rpm -q $PACKAGE_NAME > /dev/null 2>&1
          if [[ $? -eq 0 ]]; then
               IS_UPRNG_INSTALLED="yes"
          else
               IS_UPRNG_INSTALLED="no"
          fi
          ;;

          * )
          echo -ne "$FAIL_C"
          echo -"Fail to check $PACKAGE_NAME package installation - wrong package type \"$PACKAGE_TYPE\""
          echo -ne "$NC"
          safe_exit 1
          ;;
     esac
}

uninstall_script()
{
    if [[ -f $INSTALL_SCRIPT_FILE ]]; then
        sudo rm $INSTALL_SCRIPT_FILE
        if [ $? -ne 0 ]; then
            echo -ne "$FAIL_C"
            echo "Removing $INSTALL_SCRIPT_FILE - FAIL"
            echo -ne "$NC"
            safe_exit 1;
        else
            echo -ne "$SUCCESS_C"
            echo "Removing $INSTALL_SCRIPT_FILE - SUCCESS"
            echo -ne "$NC"
        fi        
    fi
    if [[ -d $INSTALL_SCRIPT_DIR ]]; then    
        sudo rmdir -p $INSTALL_SCRIPT_DIR --ignore-fail-on-non-empty
    fi
}

install_script()
{
    uninstall_script

    if [[ ! -f $INSTALL_SCRIPT_FILE ]]; then
        if [[ ! -d $INSTALL_SCRIPT_DIR ]]; then
            sudo mkdir -p $INSTALL_SCRIPT_DIR
            if [ $? -ne 0 ]; then
                echo -ne "$FAIL_C"
                echo "Making dir $INSTALL_SCRIPT_DIR - FAIL"
                echo -ne "$NC"
                safe_exit 1;
            else
                echo -ne "$SUCCESS_C"
                echo "Making dir $INSTALL_SCRIPT_DIR - SUCCESS"
                echo -ne "$NC"
            fi
        fi        
        sudo cp $CURRENT_SCRIPT_PATH $INSTALL_SCRIPT_FILE        
    fi
    if [ $? -ne 0 ]; then
        echo -ne "$FAIL_C"
        echo "Copy $CURRENT_SCRIPT_PATH to $INSTALL_SCRIPT_FILE - FAIL"
        echo -ne "$NC"
        safe_exit 1;
    else
        echo -ne "$SUCCESS_C"
        echo "Copy $CURRENT_SCRIPT_PATH to $INSTALL_SCRIPT_FILE - SUCCESS"
        echo -ne "$NC"
    fi
}

install_pkg()
{
     local PACKAGE_NAME="$1"
     local PACKAGE_TYPE="$2"
     local PLATFORM="$3" 
     local DIST_PATH="$4" 
     local PKG_ARCH="$5"
     local VER_TEMPLATE="$6"
     local OPTIONAL="$7"
     local OUTPUT=

     if [ "$VER_TEMPLATE" == "" ] ; then
          VER_TEMPLATE="?.?.*.*"
     fi

     local PKG_FULL_CMD=

     case "$PACKAGE_TYPE" in
          "deb" )
          if [ "$PLATFORM" == "e2k" ] ; then
              ASTRA_PKG_TEMPLATE="$PACKAGE_NAME-astra_*""_$VER_TEMPLATE""_$PKG_ARCH.deb"
          else
              ASTRA_PKG_TEMPLATE="$PACKAGE_NAME-astra""_$VER_TEMPLATE""_$PKG_ARCH.deb"
          fi
          eval FIND_RES='$(find $DIST_PATH -maxdepth 1 -name "$ASTRA_PKG_TEMPLATE" -print -quit)'
          ASTRA_SUFFIX=
          if [ -f "$FIND_RES" ] ; then
              if [ "$PLATFORM" == "e2k" ] ; then
                   ASTRA_SUFFIX="-astra_*"
              else
                   ASTRA_SUFFIX="-astra"
              fi
          fi
          #PKG_FULL_CMD="$DIST_PATH/$PACKAGE_NAME""_$VER_TEMPLATE-1_$PKG_ARCH.deb"
          PKG_FULL_CMD="$DIST_PATH/$PACKAGE_NAME""$ASTRA_SUFFIX""_$VER_TEMPLATE""_$PKG_ARCH.deb"
          OUTPUT=$( (sudo dpkg -i $PKG_FULL_CMD) 2>&1)
          ;;

          "rpm" )
          PKG_FULL_CMD="$DIST_PATH/$PACKAGE_NAME""-$VER_TEMPLATE-1.$PKG_ARCH.rpm"
          OUTPUT=$( (sudo rpm -ivh --replacepkgs $PKG_FULL_CMD) 2>&1)
          ;;

          * )
          echo -ne "$FAIL_C"
          echo "Installing $PACKAGE_NAME - wrong package type \"$PACKAGE_TYPE\""
          echo -ne "$NC"
          safe_exit 1;
          ;;
     esac

     if [ $? -ne 0 ]; then
          if [ "$OPTIONAL" == "yes" ] ; then
		      echo -ne "$HEADER_C"
		      echo "Installing $PACKAGE_NAME ($PKG_FULL_CMD) - SKIPPED"
		      echo -ne "$NC"
          else
              echo -ne "$FAIL_C"
              echo "Installing $PACKAGE_NAME ($PKG_FULL_CMD) - FAIL: "
              echo -ne "$NC"
              echo $OUTPUT
              safe_exit 1;
          fi
     else
          echo -ne "$SUCCESS_C"
          echo "Installing $PACKAGE_NAME ($PKG_FULL_CMD) - SUCCESS"
          echo -ne "$NC"
     fi
}

install_csp()
{
     local PACKAGE_TYPE="$1"
     local PLATFORM="$2" 
     local DIST_PATH="$3" 
     local PKG_ARCH="$4"
     local GUI=$5

     local PKG_ARCH_INDEPENDED="all"
     if [ "$PACKAGE_TYPE" == "rpm" ] ; then
          PKG_ARCH_INDEPENDED="noarch"
     fi


     echo -ne "$HEADER_C"
     echo "--------------------------------------------------------------------------------"
     echo "Installing ViPNet CSP"
     echo "--------------------------------------------------------------------------------"
     echo -ne "$NC"
     if [ "$PLATFORM" != "e2k" ] ; then
          install_pkg itcs-licensing         $PACKAGE_TYPE $PLATFORM $DIST_PATH $PKG_ARCH
     fi
     install_pkg itcs-known-path        $PACKAGE_TYPE $PLATFORM $DIST_PATH $PKG_ARCH 
     install_pkg itcs-entropy-gost      $PACKAGE_TYPE $PLATFORM $DIST_PATH $PKG_ARCH 
     install_pkg itcs-winapi            $PACKAGE_TYPE $PLATFORM $DIST_PATH $PKG_ARCH 
     install_pkg itcs-csp-gost          $PACKAGE_TYPE $PLATFORM $DIST_PATH $PKG_ARCH 
     install_pkg itcs-integrity-check   $PACKAGE_TYPE $PLATFORM $DIST_PATH $PKG_ARCH
     install_pkg itcs-wiper             $PACKAGE_TYPE $PLATFORM $DIST_PATH $PKG_ARCH
     #install_pkg itcs-csp-dev           $PACKAGE_TYPE $PLATFORM $DIST_PATH $PKG_ARCH_INDEPENDED
     install_pkg itcs-cryptofile        $PACKAGE_TYPE $PLATFORM $DIST_PATH $PKG_ARCH
     #install_pkg itcs-itpkcs11          $PACKAGE_TYPE $PLATFORM $DIST_PATH $PKG_ARCH

     if [ "$GUI" == "yes" ] ; then     
          install_pkg itcs-winapi-gui        $PACKAGE_TYPE $PLATFORM $DIST_PATH $PKG_ARCH 
          install_pkg itcs-entropy-gost-gui  $PACKAGE_TYPE $PLATFORM $DIST_PATH $PKG_ARCH 
          install_pkg itcs-csp-gost-gui      $PACKAGE_TYPE $PLATFORM $DIST_PATH $PKG_ARCH
     fi

     install_script

     echo
}

uninstall_pkg()
{
     local PACKAGE_NAME="$1"
     local PACKAGE_TYPE="$2"
     local OUTPUT=

     case "$PACKAGE_TYPE" in
          "deb" )
          dpkg -l $PACKAGE_NAME > /dev/null 2>&1
          if [[ $? -eq 0 ]]; then
               OUTPUT=$( (sudo dpkg -r $PACKAGE_NAME) 2>&1)
          else
               return
          fi
          ;;

          "rpm" )
          rpm -q $PACKAGE_NAME > /dev/null 2>&1
          if [[ $? -eq 0 ]]; then
               OUTPUT=$( (sudo rpm -e $PACKAGE_NAME) 2>&1)
          else
               return
          fi
          ;;

          * )
          echo -ne "$FAIL_C"
          echo -"Uninstalling $PACKAGE_NAME - wrong package type \"$PACKAGE_TYPE\""
          echo -ne "$NC"
          safe_exit 1
          ;;
     esac

     if [[ $? -ne 0 ]]; then
          echo -ne "$FAIL_C"
          echo "Uninstalling $PACKAGE_NAME - FAIL: "
          echo -ne "$NC"
          echo  "$OUTPUT" ;
     else
          echo -ne "$SUCCESS_C"
          echo "Uninstalling $PACKAGE_NAME - SUCCESS"
          echo -ne "$NC"
     fi
}

function confirm_action()
{
     local _QUESTION="${1}"
     while true; do
          read -p "${_QUESTION} [Y/n] " _CONFIRM
          case ${_CONFIRM} in
               [Yy]* ) break;;
            * ) echo "Abort."; exit ${SUCCESS};;
       esac
     done
}

uninstall_all()
{    
     local PACKAGE_TYPE="$1"
     local HEADER_STR="$2"
     local REMOVE_ALL_PKG="yes"

     if [ "$DO_NOT_REDIRECT" != "yes" ] ; then
         if [[ -f $INSTALL_SCRIPT_FILE ]]; then
            echo -ne "$SUCCESS_C" 
            echo ""       
            echo "[Run script $INSTALL_SCRIPT_FILE to remove packages --->"
            echo "" 
            echo -ne "$NC"
            ( cd $INSTALL_SCRIPT_DIR ; sudo bash $INSTALL_SCRIPT_FILE uninstall --do-not-redirect )
            if [ $? -ne 0 ]; then
                 echo -ne "$FAIL_C"
                 echo "" 
                 echo "<--- result of execution $INSTALL_SCRIPT_FILE - FAIL]"
                 echo ""
                 echo -ne "$NC"
                 safe_exit 1; 
            else
                echo -ne "$SUCCESS_C" 
                echo ""        
                echo "<--- result of execution $INSTALL_SCRIPT_FILE - SUCCESS]"
                echo "" 
                echo -ne "$NC"            
            fi
            return
         fi
     fi
     
     check_softtoken_installation $PACKAGE_TYPE
     check_uprng_installation $PACKAGE_TYPE

     if [ "$IS_SOFTTOKEN_INSTALLED" == "yes" ] ; then
        if [ "$IS_UPRNG_INSTALLED" == "yes" ] ; then
            REMOVE_ALL_PKG="no"
        else
             confirm_action "ViPNet SoftToken / ViPNet OSSL packages will be removed. Please note that distributive ViPNet CSP Linux 4.4 and higher does not contain these products. You will no longer be able to install them from the specified distributives. Do you want to continue?"
            REMOVE_ALL_PKG="yes"
        fi    
     fi

     if [[ ! -z $HEADER_STR ]]; then
          echo -ne "$HEADER_C"
          echo "--------------------------------------------------------------------------------"
          echo "$HEADER_STR"
          echo "--------------------------------------------------------------------------------"
          echo -ne "$NC"
     fi
     if [ "$REMOVE_ALL_PKG" == "yes" ] ; then 
          uninstall_pkg itcs-itpkcs11-switch-dbg                 $PACKAGE_TYPE
          uninstall_pkg itcs-itpkcs11-switch                     $PACKAGE_TYPE
          uninstall_pkg itcs-jacarta-gost-switch-dbg             $PACKAGE_TYPE
          uninstall_pkg itcs-jacarta-gost-switch                 $PACKAGE_TYPE
          uninstall_pkg itcs-jacarta-splitter-dbg                $PACKAGE_TYPE
          uninstall_pkg itcs-jacarta-splitter                    $PACKAGE_TYPE
          uninstall_pkg itcs-rutoken-ecp-switch-dbg              $PACKAGE_TYPE
          uninstall_pkg itcs-rutoken-ecp-switch                  $PACKAGE_TYPE
          uninstall_pkg itcs-rutoken-splitter-dbg                $PACKAGE_TYPE
          uninstall_pkg itcs-rutoken-splitter                    $PACKAGE_TYPE
          uninstall_pkg itcs-softtoken-ngost-rutoken-dbg         $PACKAGE_TYPE
          uninstall_pkg itcs-softtoken-ngost-rutoken             $PACKAGE_TYPE
          uninstall_pkg itcs-softtoken-test-ngost-storage-dbg    $PACKAGE_TYPE
          uninstall_pkg itcs-softtoken-test-ngost-storage        $PACKAGE_TYPE
     fi
     uninstall_pkg itcs-pkicmd-dbg                          $PACKAGE_TYPE
     uninstall_pkg itcs-pkicmd                              $PACKAGE_TYPE
     uninstall_pkg pkicmd-dbg                               $PACKAGE_TYPE
     uninstall_pkg pkicmd                                   $PACKAGE_TYPE
     uninstall_pkg pki-client-crypto-core-dbg               $PACKAGE_TYPE
     uninstall_pkg pki-client-crypto-core                   $PACKAGE_TYPE
     if [ "$REMOVE_ALL_PKG" == "yes" ] ; then
          uninstall_pkg itcs-xml-security-dev-samples            $PACKAGE_TYPE
          uninstall_pkg itcs-xml-security-tools-dbg	             $PACKAGE_TYPE
          uninstall_pkg itcs-xml-security-tools                  $PACKAGE_TYPE
          uninstall_pkg itcs-xml-security-dev                    $PACKAGE_TYPE
          uninstall_pkg itcs-xml-security-dbg                    $PACKAGE_TYPE
          uninstall_pkg itcs-xml-security                        $PACKAGE_TYPE
          uninstall_pkg itcs-xalan-dev                           $PACKAGE_TYPE
          uninstall_pkg itcs-xalan-dbg                           $PACKAGE_TYPE
          uninstall_pkg itcs-xalan                               $PACKAGE_TYPE
          uninstall_pkg itcs-xerces-dev	                         $PACKAGE_TYPE
          uninstall_pkg itcs-xerces-dbg                          $PACKAGE_TYPE
          uninstall_pkg itcs-xerces                              $PACKAGE_TYPE
          uninstall_pkg itcs-ossl-ex-dev                         $PACKAGE_TYPE
          uninstall_pkg itcs-ossl-ex-dbg                         $PACKAGE_TYPE
          uninstall_pkg itcs-ossl-ex                             $PACKAGE_TYPE
          uninstall_pkg itcs-p11engine-test                      $PACKAGE_TYPE
          uninstall_pkg itcs-ossl-dev                            $PACKAGE_TYPE
          uninstall_pkg itcs-p11engine-dev                       $PACKAGE_TYPE
          uninstall_pkg itcs-p11engine-dbg                       $PACKAGE_TYPE
          uninstall_pkg itcs-p11engine                           $PACKAGE_TYPE
          uninstall_pkg itcs-ossl-dbg                            $PACKAGE_TYPE
          uninstall_pkg itcs-ossl                                $PACKAGE_TYPE
          uninstall_pkg itcs-openssl-test                        $PACKAGE_TYPE
          uninstall_pkg itcs-openssl-dbg                         $PACKAGE_TYPE
          uninstall_pkg itcs-openssl                             $PACKAGE_TYPE
          uninstall_pkg itcs-softtoken-dev                       $PACKAGE_TYPE
          uninstall_pkg itcs-softtoken-test                      $PACKAGE_TYPE
          uninstall_pkg itcs-softtoken-dbg                       $PACKAGE_TYPE
          uninstall_pkg itcs-softtoken                           $PACKAGE_TYPE
     fi
     uninstall_pkg itcs-csp-gost-test                       $PACKAGE_TYPE
     if [ "$REMOVE_ALL_PKG" == "yes" ] ; then
          uninstall_pkg itcs-itpkcs11-dbg                        $PACKAGE_TYPE
          uninstall_pkg itcs-itpkcs11                            $PACKAGE_TYPE
     fi
     uninstall_pkg itcs-cryptofile-dbg                      $PACKAGE_TYPE
     uninstall_pkg itcs-cryptofile                          $PACKAGE_TYPE
     uninstall_pkg itcs-csp-devel                           $PACKAGE_TYPE
     uninstall_pkg itcs-csp-dev                             $PACKAGE_TYPE
     uninstall_pkg itcs-csp-gost-gui-dbg                    $PACKAGE_TYPE
     uninstall_pkg itcs-csp-gost-gui                        $PACKAGE_TYPE
     if [ "$REMOVE_ALL_PKG" == "yes" ] ; then 
          uninstall_pkg itcs-entropy-gost-gui-dbg                $PACKAGE_TYPE
          uninstall_pkg itcs-entropy-gost-gui                    $PACKAGE_TYPE
     fi
     uninstall_pkg itcs-winapi-gui-dbg                      $PACKAGE_TYPE
     uninstall_pkg itcs-winapi-gui                          $PACKAGE_TYPE
     uninstall_pkg itcs-csp-gost-dbg                        $PACKAGE_TYPE
     uninstall_pkg itcs-csp-gost                            $PACKAGE_TYPE
     if [ "$REMOVE_ALL_PKG" == "yes" ] ; then
          uninstall_pkg itcs-entropy-gost-dbg                    $PACKAGE_TYPE
          uninstall_pkg itcs-entropy-gost                        $PACKAGE_TYPE
          uninstall_pkg itcs-known-path-dev                      $PACKAGE_TYPE
          uninstall_pkg itcs-known-path-test                     $PACKAGE_TYPE
          uninstall_pkg itcs-known-path-dbg                      $PACKAGE_TYPE
          uninstall_pkg itcs-known-path                          $PACKAGE_TYPE
     fi
     uninstall_pkg itcs-winapi-dbg                          $PACKAGE_TYPE
     uninstall_pkg itcs-winapi                              $PACKAGE_TYPE
     uninstall_pkg itcs-wiper-dbg                           $PACKAGE_TYPE
     uninstall_pkg itcs-wiper                               $PACKAGE_TYPE
     if [ "$REMOVE_ALL_PKG" == "yes" ] ; then 
          uninstall_pkg itcs-integrity-check-dbg                 $PACKAGE_TYPE
          uninstall_pkg itcs-integrity-check                     $PACKAGE_TYPE     
          uninstall_pkg itcs-licensing-dbg                       $PACKAGE_TYPE
          uninstall_pkg itcs-licensing                           $PACKAGE_TYPE
     fi

     uninstall_script

     echo
}

check_license()
{
     echo -ne "$HEADER_C"
     echo "--------------------------------------------------------------------------------"
     echo "Check status for csp_linux license"
     echo "--------------------------------------------------------------------------------"
     echo -ne "$NC"
     echo "Licensing status:"
     /opt/itcs/bin/license status --product=csp_linux
     check_fail
     echo
     
     if [ "$1" != "do_not_check_resident" ] ; then     
          echo -ne "$HEADER_C"
          echo "--------------------------------------------------------------------------------"
          echo "Check status for csp_resident_linux license"
          echo "--------------------------------------------------------------------------------"
          echo -ne "$NC"
          echo "Licensing status:"
          /opt/itcs/bin/license status --product=csp_resident_linux
          check_fail
          echo
     fi
}

install_pub_key_only()
{
     local KEY_INST_DIR="$1"
	 local PLATFORM="$2"
	 
	 local BASE64_INFOTECS_PUB_KEY_GPG=$BASE64_INFOTECS_PUB_KEY_ASTRA_GPG
	 local INFOTECS_PUB_KEY_NAME=infotecs_pub_key.gpg
	 if [ $PLATFORM == 'e2k' ] ; then
	      BASE64_INFOTECS_PUB_KEY_GPG=$BASE64_INFOTECS_PUB_KEY_ELBRUS_GPG
	      INFOTECS_PUB_KEY_NAME=infotecs_pub_key_Elbrus.gpg
	 fi	 

     if [ ! -f ${KEY_INST_DIR}infotecs_pub_key.gpg ] ; then
          echo "infotecs_pub_key.gpg is not found in ${KEY_INST_DIR}"
          
          if [ ! -d ${KEY_INST_DIR} ] ; then 
               echo "Creating ${KEY_INST_DIR}"
               sudo mkdir -p ${KEY_INST_DIR}
               check_fail 
          fi

          local THIS_DIR="$(cd "$(dirname ${BASH_SOURCE[0]})" && pwd)"
          if [ -f $THIS_DIR/$INFOTECS_PUB_KEY_NAME ] ; then
               echo "Copy $THIS_DIR/$INFOTECS_PUB_KEY_NAME to ${KEY_INST_DIR}infotecs_pub_key.gpg"
               sudo cp $THIS_DIR/$INFOTECS_PUB_KEY_NAME ${KEY_INST_DIR}infotecs_pub_key.gpg
               check_fail
          else
               echo "Installing infotecs_pub_key.gpg to ${KEY_INST_DIR}"
               echo $BASE64_INFOTECS_PUB_KEY_GPG | base64 -d > /tmp/infotecs_pub_key.gpg
               check_fail
               sudo cp /tmp/infotecs_pub_key.gpg ${KEY_INST_DIR}
               check_fail
          fi

          if [ ! -f ${KEY_INST_DIR}infotecs_pub_key.gpg ] ; then
               echo "Fail to set infotecs_pub_key.gpg into ${KEY_INST_DIR}"
               safe_exit 1
          fi
          
            ITCS_PUB_KEY_HAS_BEEN_INSTALLED="yes"
     fi
}

install_pub_key_if_need()
{
     echo -ne "$HEADER_C"
     echo "--------------------------------------------------------------------------------"
     echo "Checking the closed environment mode"
     echo "--------------------------------------------------------------------------------"
     echo -ne "$NC"

	 local PLATFORM="$1"
	 
     local DIST_CODENAME=$(lsb_release -cs)
     local DIST_RELEASE=$(lsb_release -rs)
	 local DIST_DESC=$(lsb_release -ds)

     local ASTRA_LEGACY_KEY_INST=
	 local ASTRA_ACTUAL_KEY_INST=
	 
     if [ "$DIST_CODENAME" = "smolensk" ] ; then
          if [ "$DIST_RELEASE" = "1.6" ] ; then
		       ASTRA_LEGACY_KEY_INST="yes"
          elif [ "$DIST_RELEASE" = "1.5" ] ; then
		       ASTRA_ACTUAL_KEY_INST="yes"
		  fi
	 elif [ "$DIST_CODENAME" = "leningrad" ] ; then
	      if [ "$DIST_RELEASE" = "8.1" ] ; then
		       ASTRA_ACTUAL_KEY_INST="yes"
		  fi
	 elif [ "$DIST_CODENAME" = "1.7_x86-64" ] ; then
	      if [ "$DIST_RELEASE" = "1.7_x86-64" ] ; then
		       ASTRA_LEGACY_KEY_INST="yes"
		  fi
     fi
	 
	 echo $DIST_DESC
	 
     if [ "$ASTRA_LEGACY_KEY_INST" = "yes" ] ; then
		  
          local ELF_MODE=$(sudo cat /sys/digsig/elf_mode)
          echo "ELF_MODE=$ELF_MODE"
          if [ "$ELF_MODE" = "1" ] ; then
               echo "Closed environment mode enabled"

               echo "Checking that the 'astra-digsig-oldkeys' package is installed"
               dpkg -l astra-digsig-oldkeys > /dev/null 2>&1
               if [[ $? -ne 0 ]]; then
                    echo "Please install the 'astra-digsig-oldkeys' package from the OS distribution and run the installer again"
                    safe_exit 1
               fi

               install_pub_key_only /etc/digsig/keys/legacy/keys/ $PLATFORM

               if [ "$ITCS_PUB_KEY_HAS_BEEN_INSTALLED" = "yes" ] ; then
                    echo "Update closed environment policy"
                    sudo update-initramfs -u -k all
                    check_fail
                    echo "infotecs_pub_key.gpg has been successfully installed. Reboot operating system and run the installation again"
                    safe_exit 0
               fi
          else
               echo "Closed environment mode is not detected"
               install_pub_key_only /etc/digsig/keys/legacy/keys/ $PLATFORM

               dpkg -l astra-digsig-oldkeys > /dev/null 2>&1
               if [[ $? -ne 0 ]]; then
                    echo "Please note if you want to use ViPNet CSP Linux in a closed environment mode you will need to install 'astra-digsig-oldkeys' package from the OS distribution"
               fi
          fi
			   
     elif [ "$ASTRA_ACTUAL_KEY_INST" = "yes" ] ; then
	 
	      local IS_CLOSED_ENV=0
	      if [ $PLATFORM == 'e2k' ] ; then
               IS_CLOSED_ENV=$(sudo cat /sys/digsig/elf_mode)
               echo "ELF_MODE=$IS_CLOSED_ENV"
		  else
               IS_CLOSED_ENV=$(sudo cat /sys/digsig/enforce)
               echo "ENFORCE=$IS_CLOSED_ENV"		  
		  fi
		  
          if [ "$IS_CLOSED_ENV" = "1" ] ; then
               echo "Closed environment mode enabled"

               install_pub_key_only /etc/digsig/keys/ $PLATFORM

               if [ "$ITCS_PUB_KEY_HAS_BEEN_INSTALLED" = "yes" ] ; then
                    echo "Update closed environment policy"
                    sudo update-initramfs -u -k all
                    check_fail
                    echo "infotecs_pub_key.gpg has been successfully installed. Reboot operating system and run the installation again"
                    safe_exit 0
               fi
          else
               echo "Closed environment mode is not detected"
               install_pub_key_only /etc/digsig/keys/ $PLATFORM
          fi

     else
          echo "Closed environment mode is not supported on this distribution"
     fi

}

safe_exit()
{
     printf "\e[?2004l" # bracketed paste mode off

     exit $1
}

PARAMS=`getopt -o hp: --long help,do-not-redirect,package:,platform:,profile:,dist: -n "$0" -- "$@"`

eval set -- "$PARAMS"

PACKAGE_TYPE=
PLATFORM=
PROFILE=all
DIST_PATH=
DO_NOT_REDIRECT=

HEADER_STR_UNINSTALL="Uninstalling the software..."
HEADER_STR_UNINSTALL_BEFORE_INSTALL="Searching for previous version..."

while true; do
     case "$1" in
          -h | --help ) usage; safe_exit 0 ;;
          -p | --package ) PACKAGE_TYPE="$2"; shift 2 ;;
          --platform ) PLATFORM="$2"; shift 2 ;;
          --profile ) PROFILE="$2"; shift 2 ;;
          --dist ) DIST_PATH="$2"; shift 2 ;;
          --do-not-redirect ) DO_NOT_REDIRECT="yes"; shift ;;
          -- ) shift; break ;;
          * ) break ;;
     esac
done

COMMAND=$1

if [ -z "$COMMAND" ] ; then usage ; safe_exit 0 ; fi


if [ -z "$PLATFORM" ] 
then
     MACHINE_TYPE=`uname -m`
     if [ $MACHINE_TYPE == 'x86_64' ]
     then
          PLATFORM=x86_64
     elif [ $MACHINE_TYPE == 'e2k' ]
     then
         PLATFORM=e2k
     else
         PLATFORM=i686
     fi
fi

if [ -z "$PACKAGE_TYPE" ] 
then
     if which dpkg > /dev/null 2> /dev/null; then
          PACKAGE_TYPE=deb
     elif which rpm > /dev/null 2> /dev/null; then
          PACKAGE_TYPE=rpm
     else
          echo -e "$RED"
          echo "Package type of this machine not found"
          echo -e "$NC"
          safe_exit 1
     fi
fi

case "$PACKAGE_TYPE" in
     "deb" )
     case "$PLATFORM" in
          "i686" )
          PKG_ARCH=i386
          ;;
          "x86_64" )
          PKG_ARCH=amd64
          ;;
          "e2k" )
          PKG_ARCH=e2k-8c
          ;;
          * )
          ;;
     esac
     ;;

     "rpm" )
     case "$PLATFORM" in
          "i686" )
          PKG_ARCH=i386
          ;;
          "x86_64" )
          PKG_ARCH=x86_64
          ;;
          * )
          ;;
     esac
     ;;

     * )
     ;;
esac

if [ -z "$PACKAGE_TYPE" ] ; then echo "Wrong package type" ; safe_exit 1 ; fi
if [ -z "$PLATFORM" ] ; then echo "Wrong platform" ; safe_exit 1 ; fi
if [[ "$PROFILE" != "all" && \
     "$PROFILE" != "vipnet_csp" && \
     "$PROFILE" != "vipnet_csp_gui" ]]; then
     echo -e "$RED"
     echo "Wrong product's profile $PROFILE"
     echo -e "$NC"
     usage
     safe_exit 1
fi

# To avoid recursion 
if [ "$CURRENT_SCRIPT_PATH" == "$INSTALL_SCRIPT_FILE" ] ; then
    DO_NOT_REDIRECT="yes"
fi

case "$COMMAND" in
     "install" )
          if [ ! -d "$DIST_PATH" ] ; then echo "Wrong packages path $DIST_PATH" ; safe_exit 1 ; fi
          if [ -z "$PKG_ARCH" ] ; then echo "Wrong package architecture" ; safe_exit 1 ; fi

          install_pub_key_if_need $PLATFORM

          case "$PROFILE" in
               "all" ) 
                    uninstall_all       $PACKAGE_TYPE "$HEADER_STR_UNINSTALL_BEFORE_INSTALL"
                    install_csp         $PACKAGE_TYPE $PLATFORM $DIST_PATH $PKG_ARCH "yes"
                    if [ "$PLATFORM" != "e2k" ] ; then
                         check_license
                    fi
                    ;;
               "vipnet_csp" )
                    uninstall_all       $PACKAGE_TYPE "$HEADER_STR_UNINSTALL_BEFORE_INSTALL"
                    install_csp         $PACKAGE_TYPE $PLATFORM $DIST_PATH $PKG_ARCH "no"
                    if [ "$PLATFORM" != "e2k" ] ; then
                         check_license
                    fi
                    ;;
               "vipnet_csp_gui" )
                    uninstall_all       $PACKAGE_TYPE "$HEADER_STR_UNINSTALL_BEFORE_INSTALL"
                    install_csp         $PACKAGE_TYPE $PLATFORM $DIST_PATH $PKG_ARCH "yes"
                    if [ "$PLATFORM" != "e2k" ] ; then
                         check_license
                    fi
                    ;;
               * )
                    echo -e "$RED"
                    echo "Wrong product's profile $PROFILE"
                    echo -e "$NC"
                    usage
                    safe_exit 1
                    ;;
          esac          
          ;;

     "uninstall" )
          case "$PROFILE" in
               "all" ) 
                    uninstall_all       $PACKAGE_TYPE "$HEADER_STR_UNINSTALL"
                    ;;
               "vipnet_csp" | "vipnet_csp_gui" )
                    echo -e "$RED"
                    echo "Product's profile $PROFILE is not supported for uninstall command, you can only completely remove the product"
                    echo -e "$NC"
                    usage
                    safe_exit 1
                    ;;
               * )
                    echo -e "$RED"
                    echo "Wrong product's profile $PROFILE"
                    echo -e "$NC"
                    usage
                    safe_exit 1
                    ;;
          esac
          ;;

     * )
          echo -e "$RED"
          echo "Wrong command $COMMAND"
          echo -e "$NC"
          usage
          safe_exit 1
          ;;
esac

echo "--------------------------------------------------------------------------------"
echo "Done"

safe_exit 0
