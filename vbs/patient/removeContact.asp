				<%Option Explicit

				Dim dbConn

				Set dbConn = Server.CreateObject("ADODB.connection")
				dbConn.open Session("conn_max")

				dbConn.Execute ("DeleteContact " & Request("RecordID") )

			   Response.Redirect("emergency.asp?ID=" & Request("ID") )


			'Close and dereference database objects
				dbConn.Close
				Set dbConn = Nothing
			%>

