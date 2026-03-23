				<%Option Explicit

				Dim dbConn

				Set dbConn = Server.CreateObject("ADODB.connection")
				dbConn.open Session("conn_max")

				dbConn.Execute ("DELETE FROM OtherContacts WHERE ContactID = " & Request("ContactID"))

			   Response.Redirect("otherContacts.asp?ID=" & Request("ID"))

			'Close and dereference database objects
				dbConn.Close
				Set dbConn = Nothing
			%>