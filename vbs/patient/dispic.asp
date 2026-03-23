<%Option Explicit
Dim conn_max,rs
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set rs = conn_max.Execute("SELECT PicImage FROM Pictures WHERE PatientID = "&Request("ID")&" AND PicSeq = "&Request("PicSeq"))
If Not rs.EOF Then
  Response.ContentType = "image/jpeg"
  Response.BinaryWrite(rs("PicImage"))
End If
rs.Close
Set rs = Nothing
conn_max.Close
Set conn_max = Nothing
%>