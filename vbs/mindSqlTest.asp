<%Option Explicit
Dim conn_max,exec,mindTable,maxsvr,rs
Set conn_max = Server.CreateObject("ADODB.Connection")
conn_max.Open Session("conn_max")
If Mid(Request.ServerVariables("SERVER_NAME"),1,3) = "dev" Then
  maxsvr = "its-sql-dev2"
Else
  maxsvr = "its-sql-sprod3"
End If
Set exec = Server.CreateObject("max.maxCom")
mindTable = exec.mindSql("mindu","ivt-mind-sql1",maxsvr,Session("user_id"),_
"SELECT * FROM patient WHERE lower(pat_lname) = 'monroe' AND left(pat_no,1) = 'U'")
If InStr(mindTable,"Error") > 0 Then
  Response.Write mindTable
  Response.End
End If
Set rs = conn_max.exec("SELECT * FROM " & mindTable & " ORDER BY pat_lname,pat_fname,pat_mname")
Do Until rs.EOF
  Response.Write rs("pat_lname") & ", " & rs("pat_fname") & " " & rs("pat_mname") & " (" & trim(rs("pat_no")) & ")<br>"
  rs.MoveNext
Loop
rs.Close
conn_max.Close%>