#!/bin/bash

# sed -i 's/<search regex>/<replacement>/g' <input file>
# -i tells the sed command to write the results to a file instead of standard output. (inplace)
# s indicates the substitute command.
# / is the most common delimiter character. The command also accepts other characters as delimiters, which is useful when the string contains forward slashes.
# <search regex> is the string or regular expression search parameter.
# <replacement> is the replacement text.
# g is the global replacement flag, which replaces all occurrences of a string instead of just the first.
# <input file> is the file where the search and replace happens.

# sed -i 's/PasswordAuthentication no/PasswordAuthentication yes/g' /etc/ssh/sshd_config
# rm /etc/ssh/sshd_config.d/*-cloudimg-settings.conf
# TODO handle multiple outputs from grep as well as errors such as "grep: /etc/ssh/sshd_config.d/*: No such file or directory"
fname=`grep -l -i "passwordauthentication no" /etc/ssh/sshd_config.d/*`
mv $fname $fname.disabled
systemctl restart ssh