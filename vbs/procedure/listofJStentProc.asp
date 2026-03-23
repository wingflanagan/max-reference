<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	
	<SCRIPT LANGUAGE="JavaScript">
// The following functions were written by Tom Wittbrodt
// Copyright (c) 1998, 1999 Tom Wittbrodt
// License is granted if and only if this entire
// copyright notice is included.
function validate_date(date_field, desc) {
        if (!date_field.value)
                return true;
        var in_date = stripCharString(date_field.value," ");
        in_date = in_date.toUpperCase();
        var date_is_bad = 0;
        if (!allowInString(in_date,"/0123456789T+-"))
                date_is_bad = 1; // invalid characters in date
        if (!date_is_bad) {
                var has_rdi = 0;
                if (in_date.indexOf("T") >= 0){
                        has_rdi = 1;
                }
                if (!date_is_bad && has_rdi && (in_date.indexOf("T") != 0)) {
                        date_is_bad = 2; // relative date index character is not in first position
                }
                if (!date_is_bad && has_rdi && (in_date.length == 1)) {
                        var d = new Date();
						var return_month = parseInt(d.getMonth() + 1).toString();
						return_month = (return_month.length==1 ? "0" : "") + return_month;
						var return_date =  parseInt(d.getDate()).toString();
						return_date = (return_date.length==1 ? "0" : "") + return_date;
				        in_date = return_month + "/" + return_date + "/" + get_full_year(d);
                        has_rdi = 0; // date doesn't have rdi char anymore (will also cause failure of add'l rdi checks, which is a good thing)
                }
                if (!date_is_bad && has_rdi && (in_date.length > 1) && !(in_date.charAt(1) == "+" || in_date.charAt(1) == "-")) {
                        date_is_bad = 3; // length of rdi string is greater than 1 but second char is not "+" or "-"
                }
                if (!date_is_bad && has_rdi && isNaN(parseInt(in_date.substring(2,in_date.length),10))) {
                        date_is_bad = 4; // rdi value is not a number
                }
                if (!date_is_bad && has_rdi && (parseInt(in_date.substring(2,in_date.length),10) < 0)) {
                        date_is_bad = 5; // rdi value is not a positive integer
                }
                if (!date_is_bad && has_rdi) {
                        var d = new Date();
                        ms = d.getTime();
                        offset = parseInt(in_date.substring(2,in_date.length),10);
                        if(in_date.charAt(1) == "+") {
                                ms += (86400000 * offset);
                        } else {
                                ms -= (86400000 * offset);
                        }
                        d.setTime(ms);
						var return_month = parseInt(d.getMonth() + 1).toString();
						return_month = (return_month.length==1 ? "0" : "") + return_month;
						var return_date =  parseInt(d.getDate()).toString();
						return_date = (return_date.length==1 ? "0" : "") + return_date;
				        in_date = return_month + "/" + return_date + "/" + get_full_year(d);
                        has_rdi = 0;
                }
        }
        if (!date_is_bad) {
                var date_pieces = new Array();
                date_pieces = in_date.split("/");
                if (date_pieces.length == 2) {
                        var d = new Date();
                        in_date = in_date + "/" + get_full_year(d);
                        date_pieces = in_date.split("/");
                }
                if (date_pieces.length != 3 || parseInt(date_pieces[0],10) < 1 || parseInt(date_pieces[0],10) > 12
                                || parseInt(date_pieces[1],10) < 1 || parseInt(date_pieces[1],10) > 31
                                || (date_pieces[2].length != 2 && date_pieces[2].length != 4)) {
                        date_is_bad = 6;  // date is not in format of m[m]/d[d]/yy[yy]
                }
        }
        if (date_is_bad) {
                alert(desc + " must be in the format of mm/dd/yy, mm/dd/yyyy, t, t+n or t-n.");
                date_field.focus();
                return (false);
        }

        var ms = Date.parse(in_date);
        var d = new Date();
        d.setTime(ms);
		var return_date = d.toLocaleString();
		var return_month = parseInt(d.getMonth() + 1).toString();
		return_month = (return_month.length==1 ? "0" : "") + return_month;
		var return_date =  parseInt(d.getDate()).toString();
		return_date = (return_date.length==1 ? "0" : "") + return_date;
        return_date = return_month + "/" + return_date + "/" + get_full_year(d);
        date_field.value = return_date;
        return true;
}       // normalize the year to yyyy
function get_full_year(d) {
		var y = ""
		if (d.getFullYear() != null)
		{
			y = d.getFullYear();
			if (y < 1970) y+= 100;
		} else
		{
	        y = d.getYear();
	        if (y > 69  && y < 100) y += 1900;
	        if (y < 1000) y += 2000;
		}
        return y;
}
// The following functions were written by Gordon McComb
// More information can be found here: http://www.javaworld.com/javaworld/jw-02-1997/jw-02-javascript.html
function stripCharString (InString, CharString)  {
        var OutString="";
   for (var Count=0; Count < InString.length; Count++)  {
        var TempChar=InString.substring (Count, Count+1);
      var Strip = false;
      for (var Countx = 0; Countx < CharString.length; Countx++) {
        var StripThis = CharString.substring(Countx, Countx+1)
         if (TempChar == StripThis) {
                Strip = true;
            break;
         }
      }
      if (!Strip)
        OutString=OutString+TempChar;
   }
        return (OutString);
}
function allowInString (InString, RefString)  {
        if(InString.length==0) return (false);
        for (var Count=0; Count < InString.length; Count++)  {
        var TempChar= InString.substring (Count, Count+1);
      if (RefString.indexOf (TempChar, 0)==-1)
        return (false);
   }
   return (true);
}


</SCRIPT>


	
	
	</head>

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">
			

					<%
					Dim oConn
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim adCmdText
					Dim objCmd2
					Dim objCmd
					Dim objParm2
					Dim ObjRS2
					Dim objRS1
					Dim strInsert
					Dim objRS3
					Dim objParm
					Dim objRS
					DIm objCmd3
					Dim strSQL
					Dim Counter
					Dim strValues
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


' *******************************************************************************************************
' * Step2: Display the procedure list of a selected patient from scrollbar
' *******************************************************************************************************
					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qpagePatientInfo"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "ID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("ID")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute
					
					'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					UserRS.Close
					Set UserRS=Nothing
					%>

			<tr>
				
				<td valign="top" width="597">
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("LastName")%>, <%=objRS2("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS2("HospitalNum")%>  DOB: <%=objRS2("DOB")%></b></Font></td>
							</tr>
					</table>
					<hr>
<%
        If Request.Form("Action") = "Update" Then

				'Set required variables
				adCmdText = 1

				Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select* from JStentProc where (PatientID =" & Request.QueryString("ID")&")", oConn, 1, 3

				Do While not objRS1.EOF
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE JStentProc SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"

					If Len(Request.Form("txtPlacementDate"&objRS1("ProcID")))=0 Then
						strSQL = strSQL & ", PlacementDate = Null"
					Else
						strSQL = strSQL & ", PlacementDate = '"& Cstr(Request.Form("txtPlacementDate"&objRS1("ProcID")))&"'"
					End If
					If Len(Request.Form("txtRemovalDate"&objRS1("ProcID")))=0 Then
						strSQL = strSQL & ", RemovalDate = Null"
					Else
						strSQL = strSQL & ", RemovalDate = '"& Cstr(Request.Form("txtRemovalDate"&objRS1("ProcID")))&"'"
					End If
					strSQL = strSQL & ", NumStent = '"& Cstr(Request.Form("txtNumStent"&objRS1("ProcID")))&"'"
                    strSQL = strSQL & ", StentToFoley = '"& Cstr(Request.Form("txtStentToFoley"&objRS1("ProcID")))&"'"
                    strSQL = strSQL & ", CoumadinYN = '"& Cstr(Request.Form("txtCoumadinYN"&objRS1("ProcID")))&"'"
                    strSQL = strSQL & ", PlavixYN = '"& Cstr(Request.Form("txtPlavixYN"&objRS1("ProcID")))&"'"
                    strSQL = strSQL & ", CardiacYN = '"& Cstr(Request.Form("txtCardiacYN"&objRS1("ProcID")))&"'"
                    strSQL = strSQL & ", UTIYN = '"& Cstr(Request.Form("txtUTIYN"&objRS1("ProcID")))&"'"
                    strSQL = strSQL & ", Coumadin = '"& Cstr(newstr(Request.Form("txtCoumadin"&objRS1("ProcID"))))&"'"
                    strSQL = strSQL & ", Plavix = '"& Cstr(newstr(Request.Form("txtPlavix"&objRS1("ProcID"))))&"'"
                    strSQL = strSQL & ", Cardiac = '"& Cstr(newstr(Request.Form("txtCardiac"&objRS1("ProcID"))))&"'"
                    strSQL = strSQL & ", Antibiotic = '"& Cstr(newstr(Request.Form("txtAntibiotic"&objRS1("ProcID"))))&"'"
                    strSQL = strSQL & ", UTI = '"& Cstr(newstr(Request.Form("txtUTI"&objRS1("ProcID"))))&"'"
                    strSQL = strSQL & ", Comments = '"& Cstr(newstr(Request.Form("txtComments"&objRS1("ProcID"))))&"'"
                    
					'Set the Where clause
					strSQL = strSQL & " Where (ProcID =" & objRS1("ProcID")&") "

					'Create the command object
					Set objCmd3 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = strSQL
					objCmd3.CommandType = adCmdText

					'Execute the command
					objCmd3.Execute

					'Close and dereference database objects
					Set objCmd3 = Nothing
					objRS1.MoveNext
					Loop

				objRS1.Close
				Set objRS1 = Nothing

				If Len(Request.Form("txtNewPlacementDate"))>0 Then

					'Start building the SQL string
					strInsert = "Insert into JStentProc (PatientID"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & " "

					strInsert = strInsert & ", PlacementDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewPlacementDate"))&"' "
					
					strInsert = strInsert & ", LastChange"
					strValues = strValues &", '"& Cstr(Date) & "'"

					
					If Len(Request.Form("txtNewRemovalDate"))>0 Then
					strInsert = strInsert & ", RemovalDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewRemovalDate"))&"' "
					End If

					If Len(Request.Form("txtNewNumStent"))>0 Then
						strInsert = strInsert & ", NumStent"
						strValues = strValues &", '"&Cstr(Request.Form("txtNewNumStent"))&"' "
					End If
					strInsert = strInsert & ", StentToFoley"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewStentToFoley"))&"' "
					
					strInsert = strInsert & ", Coumadin"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewCoumadin")))&"' "
                    
					strInsert = strInsert & ", CoumadinYN"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewCoumadinYN"))&"' "
                    
                    strInsert = strInsert & ", PlavixYN"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewPlavixYN"))&"' "
                    
                    strInsert = strInsert & ", CardiacYN"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewCardiacYN"))&"' "
                    
                    strInsert = strInsert & ", UTIYN"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewUTIYN"))&"' "
                    
					strInsert = strInsert & ", Plavix"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewPlavix")))&"' "
                    
                    strInsert = strInsert & ", Cardiac"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewCardiac")))&"' "
                    
                    strInsert = strInsert & ", Antibiotic"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewAntibiotic")))&"' "
                    
                    strInsert = strInsert & ", UTI"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewUTI")))&"' "
                    
                    strInsert = strInsert & ", Comments"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "
                    

					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = strInsert &") "& strValues &")"
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute

					
					'Close and dereference database objects
					Set objCmd = Nothing
					
				End If
				
			ENd IF		
			
			
		if Len(Request.QueryString("DeleteID"))>0 then
			
				Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select * from JStentProc where (ProcID = " & Request.QueryString("DeleteID")&") " , Oconn, 1, 3

				objRS1.Delete

				'Close and dereference database objects
				objRS1.Close
				Set objRS1 = Nothing
						
			end If

					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = "qListJStentProc"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "ID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("ID")
					objCmd.Parameters.Append objParm

					Set objRS = objCmd.Execute%>

					<p>List of J-Stent Procedures</p>
					<form action="listofJStentProc.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<input type="hidden" name="Action" value="Update">
					<Table border=1 >

							<th  bgcolor="#dbdbdb" align="center">Stent In Date <font color="Red">*</font></th>
							<th bgcolor="#dbdbdb" align="center">#Stent</th>
							<th bgcolor="#dbdbdb" align="center">---ToFoley---</th>
							<th bgcolor="#dbdbdb" align="center">Removal Date <font color="Red">*</font></th>
							<th bgcolor="#dbdbdb" align="center">Coumadin </th>
							<th bgcolor="#dbdbdb" align="center">Plavix </th>
							<th bgcolor="#dbdbdb" align="center">Cardiac Hx</th>
							<th bgcolor="#dbdbdb" align="center">Antibiotic for Procedure</th>
							<th bgcolor="#dbdbdb" align="center">UTI</th>
							<th bgcolor="#dbdbdb" align="center">Comments</th>
							<%If FullAccess then%>
							<th></th>
							<%end if %>
						<%If FullAccess then%>
							<TR>
							<TD align="center"><input type=text name=txtNewPlacementDate size=8 onBlur="validate_date(this,'In Date')" maxlength=10></TD>
							<td><input type=text name=txtNewNumStent size=3 maxlength=10 ></td>
							<td align="center"><input type=checkbox name="txtNewStentToFoley" value="Yes" >Yes
							                    <input type=checkbox name="txtNewStentToFoley" value="No" >No</td>
							<TD align="center"><input type=text name=txtNewRemovalDate size=8 onBlur="validate_date(this,'Removal Date')" maxlength=10></TD>
							
							<td align="center"><input type=checkbox name="txtNewCoumadinYN" value="Yes" >Yes
							                    <input type=checkbox name="txtNewCoumadinYN" value="No" >No
							                    <br /><textarea rows=2 cols=20 name=txtNewCoumadin></textarea></td>	
							<td align="center"><input type=checkbox name="txtNewPlavixYN" value="Yes" >Yes
							                    <input type=checkbox name="txtNewPlavixYN" value="No" >No
							                   <br /><textarea rows=2 cols=15 name=txtNewPlavix></textarea></td>	
							<td align="center"><input type=checkbox name="txtNewCardiacYN" value="Yes" >Yes
							                    <input type=checkbox name="txtNewCardiacYN" value="No" >No
							                   <br /> <textarea rows=2 cols=20 name=txtNewCardiac></textarea></td>	                                        
							<td><textarea rows=3 cols=15 name=txtNewAntibiotic></textarea></td>
							<td align="center"><input type=checkbox name="txtNewUTIYN" value="Yes" >Yes
							                    <input type=checkbox name="txtNewUTIYN" value="No" >No
							                   <br /> <textarea rows=2 cols=20 name=txtNewUTI></textarea></td>
							<td><textarea rows=3 cols=40 name=txtNewComments></textarea></td>
							<%If FullAccess then%>
							<td></td>
							<%end if %>
							</TR>
						<%End If%>
							<%Do While not objRS.EOF%>
							<%if  objRS("StentToFoley")="Yes" Then%>
							<tr>    <TD align="center"><input type=text name=txtPlacementDate<%=objRS("ProcID")%> size=8 onBlur="validate_date(this,'In Date')" maxlength=10 value=<%=objRS("PlacementDate")%>></TD>
							        <td><input type=text name=txtNumStent<%=objRS("ProcID")%> size=3 maxlength=10 value=<%=objRS("NumStent") %>></td>
							        <td align="center"><input type=checkbox name="txtStentToFoley<%=objRS("ProcID")%>" value="Yes" <% If objRS("StentToFoley")="Yes" Then Response.Write "CHECKED"%>>Yes
							                    <input type=checkbox name="txtStentToFoley<%=objRS("ProcID")%>" value="No" <% If objRS("StentToFoley")="No" Then Response.Write "CHECKED"%> >No</td>
							        <TD align="center"><input type=text name=txtRemovalDate<%=objRS("ProcID")%> size=8 onBlur="validate_date(this,'Removal Date')" maxlength=10 value=<%=objRS("RemovalDate")%>></TD>
							    <td bgcolor="#dbdbdb" ></td>
							    <td bgcolor="#dbdbdb" ></td>
							    <td bgcolor="#dbdbdb"></td>
							    <td bgcolor="#dbdbdb" ></td>
							    <td bgcolor="#dbdbdb" ></td>
							    <td bgcolor="#dbdbdb" ></td>
							   <%If FullAccess then%>
							   <td><a href="listofJStentProc.asp?ID=<%=Request.QueryString("ID")%>&DeleteID=<%=objRS("ProcID")%>" >Delete</a></td>
							   <%End if %>
							</tr>
							<%Else %>
							<TR>
							<TD align="center"><input type=text name=txtPlacementDate<%=objRS("ProcID")%> size=8 onBlur="validate_date(this,'In Date')" maxlength=10 value=<%=objRS("PlacementDate")%>></TD>
							<td><input type=text name=txtNumStent<%=objRS("ProcID")%> size=3 maxlength=10 value=<%=objRS("NumStent") %>></td>
							<td align="center"><input type=checkbox name="txtStentToFoley<%=objRS("ProcID")%>" value="Yes" <% If objRS("StentToFoley")="Yes" Then Response.Write "CHECKED"%>>Yes
							                    <input type=checkbox name="txtStentToFoley<%=objRS("ProcID")%>" value="No" <% If objRS("StentToFoley")="No" Then Response.Write "CHECKED"%> >No</td>
							<TD align="center"><input type=text name=txtRemovalDate<%=objRS("ProcID")%> size=8 onBlur="validate_date(this,'Removal Date')" maxlength=10 value=<%=objRS("RemovalDate")%>></TD>
							
							<td align="center"><input type=checkbox name="txtCoumadinYN<%=objRS("ProcID")%>" value="Yes" <% If objRS("CoumadinYN")="Yes" Then Response.Write "CHECKED"%>>Yes
							                    <input type=checkbox name="txtCoumadinYN<%=objRS("ProcID")%>" value="No" <% If objRS("CoumadinYN")="No" Then Response.Write "CHECKED"%>>No
							                    <br /><textarea rows=2 cols=20 name=txtCoumadin<%=objRS("ProcID")%> ><%=objRS("Coumadin") %></textarea></td>	
							<td align="center"><input type=checkbox name="txtPlavixYN<%=objRS("ProcID")%>" value="Yes" <% If objRS("PlavixYN")="Yes" Then Response.Write "CHECKED"%> >Yes
							                    <input type=checkbox name="txtPlavixYN<%=objRS("ProcID")%>" value="No" <% If objRS("PlavixYN")="No" Then Response.Write "CHECKED"%> >No
							                   <br /><textarea rows=2 cols=15 name=txtPlavix<%=objRS("ProcID")%>><%=objRS("Plavix") %></textarea></td>	
							<td align="center"><input type=checkbox name="txtCardiacYN<%=objRS("ProcID")%>" value="Yes" <% If objRS("CardiacYN")="Yes" Then Response.Write "CHECKED"%>>Yes
							                    <input type=checkbox name="txtCardiacYN<%=objRS("ProcID")%>" value="No" <% If objRS("CardiacYN")="No" Then Response.Write "CHECKED"%>>No
							                   <br /> <textarea rows=2 cols=20 name=txtCardiac<%=objRS("ProcID")%>><%=objRS("Cardiac") %></textarea></td>	                                        
							<td><textarea rows=3 cols=15 name="txtAntibiotic<%=objRS("ProcID")%>" ><%=objRS("Antibiotic") %></textarea></td>
							<td align="center"><input type=checkbox name="txtUTIYN<%=objRS("ProcID")%>" value="Yes" <% If objRS("UTIYN")="Yes" Then Response.Write "CHECKED"%>>Yes
							                    <input type=checkbox name="txtUTIYN<%=objRS("ProcID")%>" value="No" <% If objRS("UTIYN")="No" Then Response.Write "CHECKED"%> >No
							                   <br /> <textarea rows=2 cols=20 name=txtUTI<%=objRS("ProcID")%>><%=objRS("UTI") %></textarea></td>
							<td><textarea rows=3 cols=40 name="txtComments<%=objRS("ProcID")%>"><%=objRS("Comments")%></textarea></td>
							 <%If FullAccess then%>
							 <td><a href="listofJStentProc.asp?ID=<%=Request.QueryString("ID")%>&DeleteID=<%=objRS("ProcID")%>" >Delete</a></td>
							 <%end if %>
							</TR>
							<%end if %>
							<%objRS.MoveNext
							Loop%>
					</table>
					<br>
					<%If FullAccess then%>
					<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
					<%End If%>
						</form>

				<%

					
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd = Nothing

					objRS2.Close
					Set objRS2 = Nothing
					Set objParm2 = Nothing
					Set objCmd2 = Nothing

					oConn.Close
					Set oConn = Nothing%>
					</td>
			</tr>
		</table>
	</body>

</html>

