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
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRSmax
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim objCmd4
					Dim objRSNurse
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim objParm2
					Dim objParm4
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function


					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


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
					%>
			<tr>
				
				<td valign="top" width="597">

					<p>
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
				<%'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					

' *******************************************************************************************************
' * Step1: Display the Test Scheduling data of a selected patient from scroll bar
' *******************************************************************************************************
			

			

				If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					
					If Len(Request.Form("txtNewRegulType"))>0 and (Len(Request.Form("txtNewDoneBy"))>0 or Len(Request.Form("txtNewRegulDate"))>0 ) Then

						'Start building the SQL string
						strInsert = "Insert into max_adm.Regulations (PatientID, RegulDate"
						strValues = "Values (" &CStr(Request.QueryString("ID")) & ", '" & Cstr(Request.Form("txtNewRegulDate"))&"' "

						strInsert = strInsert & ", RegulType"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewRegulType"))&"' "
					
					    strInsert = strInsert & ", Comment"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewComment"))&"' "
					
										
						strInsert = strInsert & ", DoneBy "
						strValues = strValues &", '" & Cstr(Request.Form("txtNewDoneBy"))&"' "

									
						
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

				
				End If
				
				
				If Request.Form("btnSubmit") = "Load" then
				
				
				response.write "loading"
				
				End If
					
					
			if  objRS2("PatientType")="Donor" then
			
			    	%>
					
					<font face="Arial Black">List of Regulatory Documentations for Kidney Living Donor</font>
					<right><input type="button" value="Print" onclick="window.print();"></input></right>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%" >
							<tr>  
							    <td bgcolor="#dbdbdb"  align="center">Type <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb"  align="center">Date Done <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" align="center">Done By <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" align="center">Upload Document</td>  
							</tr>
					<%If FullAccess then
					
					Set objRS =  Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.RegulationDonorItems  Order by OrderNum", Oconn, 1, 3 %>		
							<tr><form  onsubmit="return formvalidation(this)" action="regulation.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form3">
							<input type="hidden" name="Action" value="Update" >
							<td align="center"><Select name="txtNewRegulType" ID="Select2">
											<Option ></Option>
											<%'Loop through the recordset adding each items to the combo box
							                    Do While Not objRS.EOF%>
											<option value="<%=objRS("RegulItem")%>"><%=objRS("RegulDescription")%></option>
											<%objRS.MoveNext
							                    Loop

							                'Close and dereference database objects
							                objRS.Close
							                Set objRS = Nothing	%>
											</Select>
											<input type=text name="txtNewComment"  maxlength=50 size=40 ></td>
								    		
											
								<td align="center"><input type=text name="txtNewRegulDate" onBlur="validate_date(this,'Due Date')" maxlength=10 size=10 ></td>
								
								
								<TD align="center"><input type=text name="txtNewDoneBy"  maxlength=50 size=20 ></TD>
								<td></td>
							
							<td align="center"><input type=submit name=btnSubmit value="Save" ></td>
							
								</form>			
							</tr>
						<%End If
						Set objRS =  Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.RegulationDonorItems  Order by OrderNum", Oconn, 1, 3
					
					
						 Do While not objRS.EOF
						
						    Set objRS4 = Server.CreateObject("ADODB.recordset")
					        objRS4.Open "Select * From max_adm.Regulations Where PatientID="&Request.QueryString("ID")&" and RegulType='"&objRS("RegulItem")&"' order by RegulDate " , oConn, 1, 3
					        If objRS4.EOF then%>
					            <tr>
							    <%if inStr(objRS("RegulDescription"),"=")=0 then %>
							        <%if (objRS("RegulItem")="Pap Smear" or objRS("RegulItem")="Mammogram") and objRS2("Gender")="M" then%>
							        <td align="center"><%=objRS("RegulDescription")%></td>
							          <%else %>
							        <td align="center"><font color="red"><%=objRS("RegulDescription")%></font></td>
								    <%end if %>
								<% Else%>
							    <td align="center"><b><%=objRS("RegulDescription")%></b></td>
								<% End If%>
								<TD align="center">&nbsp;</TD>
								<TD align="center"><i> &nbsp;</i> </TD>
								<td>&nbsp;</td>
							</tr>
					        <%End If
					        Do While not objRS4.EOF %>
							<tr>
							    <td align="center"><%=objRS("RegulDescription")%><br /><%=objRS4("Comment")%></td>
								<TD align="center"><%if objRS4("RegulDate")="1/1/1900" then response.write "" else response.write objRS4("RegulDate")%>&nbsp;</TD>
								<TD align="center"><i><%=objRS4("DoneBy")%> &nbsp;</i> </TD>
								<%if  objRS("NeedsUpload") then%>
								        <%if len(objRS4("RegulDoc"))>0 then %>
								        <td><a href="<%=Session("max2Url")%>regulDownload.aspx?ID=<%=Request.QueryString("ID")%>&RegulId=<%=objRS4("RegulID")%> " target="doc">Preview uploaded document</a></td>
								        <%else %>
								        <td><input type=button value="Upload Document" onclick="window.location.href='<%=Session("max2Url")%>regulUpload.aspx?app=<%=Request("app")%>&ID=<%=Request.QueryString("ID")%>&RegulID=<%=objRS4("RegulID")%>'"></input></td>
								        <%end if %>
								<%else %>    
								<td>&nbsp;</td>
								<%end if %> 
							</tr>
							<%objRS4.MoveNext
							Loop
							objRS4.Close
			                Set objRS4 = Nothing
							
							objRS.MoveNext
							Loop
							
							objRS.Close
			                Set objRS = Nothing%>
						</table>
			<%
			
			Else
			
			        Set objRS1 = Server.CreateObject("ADODB.recordset")
				objRS1.Open "Select ReferralID From workup Where PatientID="&Request.QueryString("ID")&" and Organ <> 'Liver' and (NephrologyOnly = 0 or NephrologyOnly is NULL) " , oConn, 1, 3
				
				Set objRS3 = Server.CreateObject("ADODB.recordset")
				objRS3.Open "Select ReferralID From workup Where PatientID="&Request.QueryString("ID")&" and Organ = 'Liver' and (HepatologyOnly = 0 or HepatologyOnly is NULL) " , oConn, 1, 3
				
				%>
					<%If objRS1.EOF then	%>
					<font face="Arial Black">List of Regulatory Documentations for Liver Transplant Patient</font>
					<%elseif objRS3.EOF then %>
					<font face="Arial Black">List of Regulatory Documentations for KP Transplant Patient</font>
					<%else %>
					<font face="Arial Black">List of Regulatory Documentations for Liver and KP Transplant Patient</font>
					<%end If %>
					<right><input type="button" value="Print" onclick="window.print();"></input></right>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%" >
							<tr> 
							    <td bgcolor="#dbdbdb"  align="center">Type <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb"  align="center">Date Done <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" align="center">Done By <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" align="center">Upload Document</td>  
							</tr>	
					<%If FullAccess then%>		
							<tr><form  onsubmit="return formvalidation(this)" action="regulation.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form1">
							<input type="hidden" name="Action" value="Update" >
							   
								 <%
								 If objRS1.EOF then
								     Set objRS =  Server.CreateObject("ADODB.Recordset")
							         objRS.Open "Select * from max_adm.RegulationItems where LProgram=1 Order by OrderNum", Oconn, 1, 3 
							    elseif objRS3.EOF then 
							        Set objRS =  Server.CreateObject("ADODB.Recordset")
							         objRS.Open "Select * from max_adm.RegulationItems where KPProgram=1  Order by OrderNum", Oconn, 1, 3 
							    Else
							        Set objRS =  Server.CreateObject("ADODB.Recordset")
							         objRS.Open "Select * from max_adm.RegulationItems where (LProgram=1 or KPProgram=1) Order by OrderNum", Oconn, 1, 3 
							    End IF%>
								<td align="center"><Select name="txtNewRegulType" ID="Select1">
											<Option ></Option>
											<%'Loop through the recordset adding each items to the combo box
							                    Do While Not objRS.EOF%>
											<option value="<%=objRS("RegulItem")%>"><%=objRS("RegulDescription")%></option>
											<%objRS.MoveNext
							                    Loop

							                'Close and dereference database objects
							                objRS.Close
							                Set objRS = Nothing	%>
											</Select>
											<input type=text name="txtNewComment"  maxlength=50 size=40 ></td>
								    		
											
								<td align="center"><input type=text name="txtNewRegulDate" onBlur="validate_date(this,'Due Date')" maxlength=10 size=10 ></td>
								
								
								<TD align="center"><input type=text name="txtNewDoneBy"  maxlength=50 size=20 ></TD>
								<td></td>
							
							<td align="center"><input type=submit name=btnSubmit value="Save" ></td>
							
								</form>			
							</tr>
						<%End If%>		
						<%
						If objRS1.EOF then
						    Set objRS =  Server.CreateObject("ADODB.Recordset")
						    objRS.Open "Select * from max_adm.RegulationItems where LProgram=1 Order by OrderNum", Oconn, 1, 3 
						elseif objRS3.EOF then 
							        Set objRS =  Server.CreateObject("ADODB.Recordset")
							         objRS.Open "Select * from max_adm.RegulationItems where KPProgram=1  Order by OrderNum", Oconn, 1, 3 
							    Else
							        Set objRS =  Server.CreateObject("ADODB.Recordset")
							         objRS.Open "Select * from max_adm.RegulationItems  Order by OrderNum", Oconn, 1, 3 
						End If
						
						Do While not objRS.EOF
						
						    Set objRS4 = Server.CreateObject("ADODB.recordset")
					        objRS4.Open "Select * From max_adm.Regulations Where PatientID="&Request.QueryString("ID")&" and RegulType='"&objRS("RegulItem")&"' order by RegulDate " , oConn, 1, 3
					        If objRS4.EOF then%>
					            <tr>
							    <%if inStr(objRS("RegulDescription"),"=")=0 then %>
							    <td align="center"><font color="red"><%=objRS("RegulDescription")%></font></td>
								<% Else%>
							    <td align="center"><b><%=objRS("RegulDescription")%></b></td>
								<% End If%>
								<TD align="center">&nbsp;</TD>
								<TD align="center"><i> &nbsp;</i> </TD>
								<td>&nbsp;</td>
							</tr>
					        <%End If
					        Do While not objRS4.EOF %>
							<tr>
							    <td align="center"><%=objRS("RegulDescription")%><br /><%=objRS4("Comment")%></td>
								<TD align="center"><%if objRS4("RegulDate")="1/1/1900" then response.write "" else response.write objRS4("RegulDate")%>&nbsp;</TD>
								<TD align="center"><i><%=objRS4("DoneBy")%> &nbsp;</i> </TD>
								<%if  objRS("NeedsUpload") then%>
								        <%if len(objRS4("RegulDoc"))>0 then %>
								        <td><a href="<%=Session("max2Url")%>regulDownload.aspx?ID=<%=Request.QueryString("ID")%>&RegulId=<%=objRS4("RegulID")%> " target="doc">Preview uploaded document</a></td>
								        <%else %>
								        <td><input type=button value="Upload Document" onclick="window.location.href='<%=Session("max2Url")%>regulUpload.aspx?app=<%=Request("app")%>&ID=<%=Request.QueryString("ID")%>&RegulID=<%=objRS4("RegulID")%>'"></input></td>
								        <%end if %>
								<%else %>    
								<td>&nbsp;</td>
								<%end if %>    
							</tr>
							<%objRS4.MoveNext
							Loop
							objRS4.Close
			                Set objRS4 = Nothing
							
							objRS.MoveNext
							Loop
							
							objRS.Close
			                Set objRS = Nothing%>
						</table>
						
				<%	objRS1.Close
			        Set objRS1 = Nothing	
			        objRS3.Close
			        Set objRS3 = Nothing	
				End If		
						
						
						%>

				<%	

		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing
		UserRS.Close
		Set UserRS=Nothing
		oConn.Close
		Set oConn = Nothing
			%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

