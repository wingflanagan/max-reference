<%
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
conn_max.Execute("UPDATE max_adm.LungWaitListComment SET Comment = '" & Replace(Replace(Request("txtComment"),"'","''"),CHR(34),"&quot;") & "'")
conn_max.Close
Set conn_max = Nothing
Response.Redirect Session("max2Url")&"rpt/lungWaitList.aspx?status="&Request("txtStatus")&"&sort="&Request("txtSort")
%>