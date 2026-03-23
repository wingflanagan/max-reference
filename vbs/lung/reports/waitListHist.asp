<%Option Explicit
Dim conn_max,rs
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set rs = conn_max.Execute("SELECT List FROM LungWaitListHist WHERE ListDate = '" & Request("listDate") & "'")
If Not rs.EOF Then Response.Write rs("List")
rs.Close
Set rs = Nothing
conn_max.Close
Set conn_max = Nothing
%>