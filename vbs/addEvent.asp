				<%Option Explicit

				Dim dbConn, strSQL

				Set dbConn = Server.CreateObject("ADODB.connection")
				dbConn.open Session("conn_max")

				strSQL = "AddEvent '" & Request("nMonth") & "/" & Request("nDay")
   				strSQL = strSQL & "/" & Request("nYear") & "', '"
  				strSQL = strSQL & Replace(Request("Event"), "'", "''") & "'"

   				dbConn.Execute (strSQL)

			   Response.Redirect("Events.asp?nMonth=" & Request("nMonth") & "&nYear=" & Request("nYear"))


			'Close and dereference database objects
				dbConn.Close
				Set dbConn = Nothing
			%>

