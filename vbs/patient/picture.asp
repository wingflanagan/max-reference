<%Option Explicit%>
<html>
	<head><title>MAX Pictures</title></head>
	<body bgcolor=white>
					<%
					Dim conn_max,rs,rs1,picUpload,fileSys,picPath,picFound,filePath

					Set conn_max = Server.CreateObject("ADODB.connection")
					conn_max.open Session("conn_max")

					Set rs = conn_max.Execute("SELECT PicUpload FROM " & Request("app") & "Employees WHERE EmployeeLogin = '" & Session("user_id") & "'")
					If Not rs.EOF Then picUpload = rs(0)
					rs.Close
					Set rs = Nothing
					Set rs = conn_max.Execute("SELECT * FROM PatientDemographic WHERE PatientID = " & Request("ID"))
					%>
					<table width=635 border=0 cellpadding=0 cellspacing=0 style='font:11pt Arial;color:purple'>
					<tr><td><b><%=rs("LastName")%>, <%=rs("FirstName")%>&nbsp;<%=rs("MiddleName")%>&nbsp;&nbsp;U<%=Replace(rs("HospitalNum"),"-","")%></td>
					<td><b><%=rs("PatientType")%></td>
					<td><b>DOB <%=rs("DOB")%></td>
					<td align=right>
					<%If picUpload Then%>
					  <input type=button value="Upload Picture" onclick="window.location.href='<%=Session("max2Url")%>picUpload.aspx?app=<%=Request("app")%>&ID=<%=Request("ID")%>'"></input>
					<%End If%>
					<input type=button value=Print onclick='window.print();'></input>
					</td></tr>
					<tr><td colspan=4><hr noshade size=1></td></tr></table>
					<%
            		Set rs1 = conn_max.Execute("SELECT PicSeq FROM Pictures WHERE PatientID = "&Request("ID")&" ORDER BY PicSeq desc")
                	Do While Not rs1.EOF
                      
                      Response.Write "<img src="&Session("max2Url")&"picDownload.aspx?ID="&Request("ID")&"&PicSeq="&rs1("PicSeq")&" border=0 width=600 height=400><br><br>"
					  picFound = "True"
					  rs1.MoveNext
					Loop
					rs1.Close
					Set rs1 = Nothing
					Set fileSys = CreateObject("Scripting.FileSystemObject")
					picPath = Request.ServerVariables("APPL_PHYSICAL_PATH") & "vbs\pictures\"
					filePath = fileSys.GetAbsolutePathName(picPath & rs("HospitalNum") & ".jpg")
					If fileSys.FileExists(filePath) Then
					  Response.Write "<img src=../pictures/" & rs("HospitalNum") & ".jpg border=0 width=800 height=600><p/>"
					Else
					  If Not picFound Then Response.Write "<b>No picture on file.</b><p/>"
					End If
					filePath = fileSys.GetAbsolutePathName(picPath & rs("HospitalNum") & "_2.jpg")
					If fileSys.FileExists(filePath) Then
					  Response.Write "<img src=../pictures/" & rs("HospitalNum") & "_2.jpg border=0 width=800 height=600>"
					End If
					Set fileSys = Nothing
					rs.Close
					Set rs = Nothing
					conn_max.Close
					Set conn_max = Nothing
					%>
	</body>
</html>