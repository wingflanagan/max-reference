				<%Option Explicit

				Dim dbConn

				Set dbConn = Server.CreateObject("ADODB.connection")
				dbConn.open Session("conn_max")

				dbConn.Execute ("DeleteLWUEvent " & Request("idSchedule") )

			   Response.Redirect("LWUEvents.asp?nMonth=" & Request("nMonth") & "&nYear=" & Request("nYear"))


			'Close and dereference database objects
				dbConn.Close
				Set dbConn = Nothing
			%>

