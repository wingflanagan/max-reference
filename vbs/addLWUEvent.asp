				<%Option Explicit

				Dim dbConn, strSQL

				Set dbConn = Server.CreateObject("ADODB.connection")
				dbConn.open Session("conn_max")

				strSQL = "AddLWUEvent '" & Request("nMonth") & "/" & Request("nDay")&" "&Request("nTime")
   				strSQL = strSQL & "/" & Request("nYear") & "', '"
  				strSQL = strSQL & Replace(Request("Event"), "'", "''") & "'"

   				dbConn.Execute (strSQL)

			   Response.Redirect("LWUEvents.asp?nMonth=" & Request("nMonth") & "&nYear=" & Request("nYear"))


			'Close and dereference database objects
				dbConn.Close
				Set dbConn = Nothing
			%>

