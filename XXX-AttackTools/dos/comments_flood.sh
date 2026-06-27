#!/bin/bash

URL="http://localhost:8000/articles/2/comments"
NUM_REQUESTS=20
CSRF_TOKEN="IjvfWoTGSng4cmjYquya5b9B8vsrkiO98CmF4Xz7"
SESSION_COOKIE="laravel_session=eyJpdiI6IkJzcVkycldOTk4yYUUxRmZIOGIvTGc9PSIsInZhbHVlIjoiTHFuK3Zqb01HZktmYWQ5d2dGY0llUWM3ZVM4dk16SlBFUFNCNFM3U3RGRHF1L0pkbzNocWI2ZER2ZTZnNllxY1dSYUsrenNVZ0hOZWFBamdiREpNNEVaMmphd2cwVSsxMTRaQlBVM1dPNFJYZTkyd2VBSDQ2NlJjZlg4ZEtuTlIiLCJtYWMiOiI3YzIyYWZkY2JhMTc1YmFmNDU2ZTU5NWYwMGQ4YjcyMGEwYTQxYjMwODc0YmQ1MGI3NDdkZDdlNWJiZjFhNmNmIiwidGFnIjoiIn0%3D"

send_comment(){
    local comment_number=$1
    curl -s -H "Cookie: $SESSION_COOKIE" -X POST -d "content= commento casuale $1&_token=$CSRF_TOKEN" "$URL"
}

for ((i=1; i<=NUM_REQUESTS; i++))
do
    send_comment $i
    if [$((i % 5))-eq 0]; then
        "sleep 60"
    fi
    echo "Comment $i sent"
done
