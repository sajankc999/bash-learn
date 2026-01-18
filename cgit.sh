
CURRENT_DIR=$PWD
echo $CURRENT_DIR
HOME_DIR=$HOME


COMMAND=$1
ARGS=$2
IDK=$3


# echo "$1,$2,$3"
# exit 0
#create a folder 

mkdir -p CGIT

add_file(){
    local file_name=$ARGS
    TARGET_DIRECTORY="${CURRENT_DIR}/new_folder"
    echo "COPYING FILE: $file_name"

    #check if the file exists.
    if [ -f "$file_name" ]; then
        cp $file_name $TARGET_DIRECTORY
    else
        echo "File $file does not exist."
        exit 1
    fi
}

if [[ "$COMMAND" == "add" && "$ARGS" != "." ]] ; then
    add_file
    echo "successfully copied the file"
fi

add_all_files(){
    
}