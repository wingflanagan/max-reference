<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">

<SCRIPT LANGUAGE="JavaScript">
function emptyvalidation(entered, alertbox)
				{
		// Emptyfield Validation by Henrik Petersen / NetKontoret
		// Explained at www.echoecho.com/jsforms.htm
		// Please do not remove this line and the two lines above.
		with (entered)
		{
		if (value==null || value=="")
		{if (alertbox!="") {alert(alertbox);} return false;}
		else {return true;}
		}
		} 
		
		function formvalidation(thisform)
		{
		with (thisform)
		{
		if (emptyvalidation(txtSpecimenNumber,"The Specimen number is empty")==false) {txtSpecimenNumber.focus(); return false;};
		if (emptyvalidation(txtCollectDate,"The Collect Date is empty")==false) {txtCollectDate.focus(); return false;};
		}
		} 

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

<!-- Original:  Nannette Thacker -->
<!-- http://www.shiningstar.net -->
<!-- Begin
function checkNumeric(objName,minval, maxval,comma,period,hyphen)
{
	var numberfield = objName;
	if (chkNumeric(objName,minval,maxval,comma,period,hyphen) == false)
	{
		numberfield.select();
		numberfield.focus();
		return false;
	}
	else
	{
		return true;
	}
}

function chkNumeric(objName,minval,maxval,comma,period,hyphen)
{
// only allow 0-9 be entered, plus any values passed
// (can be in any order, and don't have to be comma, period, or hyphen)
// if all numbers allow commas, periods, hyphens or whatever,
// just hard code it here and take out the passed parameters
var checkOK = "0123456789" + comma + period + hyphen;
var checkStr = objName;
var allValid = true;
var decPoints = 0;
var allNum = "";

for (i = 0;  i < checkStr.value.length;  i++)
{
ch = checkStr.value.charAt(i);
for (j = 0;  j < checkOK.length;  j++)
if (ch == checkOK.charAt(j))
break;
if (j == checkOK.length)
{
allValid = false;
break;
}
if (ch != ",")
allNum += ch;
}
if (!allValid)
{	
alertsay = "Please enter only these values \""
alertsay = alertsay + checkOK + "\" in the \"" + checkStr.name + "\" field."
alert(alertsay);
return (false);
}

// set the minimum and maximum
var chkVal = allNum;
var prsVal = parseInt(allNum);
if (chkVal != "" && !(prsVal >= minval && prsVal <= maxval))
{
alertsay = "Please enter a value greater than or "
alertsay = alertsay + "equal to \"" + minval + "\" and less than or "
alertsay = alertsay + "equal to \"" + maxval + "\" in the \"" + checkStr.name + "\" field."
alert(alertsay);
return (false);
}
}
//  End -->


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
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim strSQL3
					Dim strSQL4
					Dim strSQL5
					Dim objCmd5
					Dim objParm
					Dim objParm1
					Dim oRS1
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
					

					
					
					%>	
			<tr>
				
				
				<td valign="top" width="597">
			<%
				'Verify user access rights	
					Dim NIDARS
					Dim NIDAAccess
					Set NIDARS=Server.CreateObject("ADODB.recordset")
					Set NIDARS = oConn.Execute("SELECT * FROM ResearchAccess WHERE UserLogin = '" &Session("user_id")& "'")	
					
					If NIDARS.EOF then
					NIDAAccess=False
					Else
					NIDAAccess= NIDARS("NIDAAnonymAccess")	
					End IF

					NIDARS.Close
					Set NIDARS=Nothing	


		If NIDAAccess then

			
' *******************************************************************************************************
' * Step1: See specimen and details for authorized user
' *******************************************************************************************************

				If Request.Form("Action") = "Update" Then

					

					'Set required variables
					adCmdText = 1

					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					If Len(Request.Form("txtRequestedNumber"))>0 then
					objRS1.Open "Select * from NIDA Where SpecimenNumber like '"&Request.Form("txtRequestedNumber")&"%' ", oConn,1,3
					else
					objRS1.Open "Select * from NIDA Where SpecimenID =" & Request.QueryString("specID")&" ", oConn,1,3
					End IF
					Do While not objRS1.EOF
				

						Set objRS3 = Server.CreateObject("ADODB.Recordset")
						objRS3.Open "Select * from NIDASent Where SpecimenID =" & objRS1("SpecimenID")&" ", oConn,1,3

							Do While not objRS3.EOF

							'Start building the SQL string to update insurance table
							strSQL = "UPDATE NIDASent SET "

							'Add the value to the SQL string
							strSQL = strSQL & " Storage = '"& Cstr(Request.Form("txtStorage"&objRS3("SpecimenSentID")))&"'"

							If Len(Request.Form("txtSentDate"&objRS3("SpecimenSentID")))=0 Then
							strSQL = strSQL & ", SentDate = Null"
							Else
							strSQL = strSQL & ", SentDate = '"& Cstr(Request.Form("txtSentDate"&objRS3("SpecimenSentID")))&"'"
							End If

							strSQL = strSQL & ", RoomNumber = '"& Cstr(Request.Form("txtRoomNumber"&objRS3("SpecimenSentID")))&"'"
							strSQL = strSQL & ", SentTo = '"& Cstr(Request.Form("txtSentTo"&objRS3("SpecimenSentID")))&"'"
							strSQL = strSQL & ", SentToWhom = '"& Cstr(Request.Form("txtSentToWhom"&objRS3("SpecimenSentID")))&"'"
							strSQL = strSQL & ", ShelfNumber = '"& Cstr(Request.Form("txtShelfNumber"&objRS3("SpecimenSentID")))&"'"
							strSQL = strSQL & ", TrayNumber = '"& Cstr(Request.Form("txtTrayNumber"&objRS3("SpecimenSentID")))&"'"
							strSQL = strSQL & ", BoxNumber = '"& Cstr(Request.Form("txtBoxNumber"&objRS3("SpecimenSentID")))&"'"
							strSQL = strSQL & ", SpaceNumber = '"& Cstr(Request.Form("txtSpaceNumber"&objRS3("SpecimenSentID")))&"'"
							

							'Set the Where clause
							strSQL = strSQL & " Where (SpecimenSentID =" & objRS3("SpecimenSentID")&") "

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
							objRS3.MoveNext
							Loop

						objRS3.Close
						Set objRS3 = Nothing

						If Len(Request.Form("txtNewStorage"&objRS1("SpecimenID")))>0 Then
						

						adCmdText = 1
						
						'Start building the SQL string
						strInsert = "Insert into NIDASent (SpecimenID"
						strValues = "Values (" &CStr(ObjRS1("SpecimenID")) & " "

						strInsert = strInsert & ", Storage"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewStorage"&objRS1("SpecimenID")))&"' "

						strInsert = strInsert & ", RoomNumber"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewRoomNumber"&objRS1("SpecimenID")))&"' "

						If Len(Request.Form("txtNewSentDate"&objRS1("SpecimenID")))>0 Then
						strInsert = strInsert & ", SentDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewSentDate"&objRS1("SpecimenID")))&"' "
						End If
						
						strInsert = strInsert & ", SentTo"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewSentTo"&objRS1("SpecimenID")))&"' "

						strInsert = strInsert & ", SentToWhom"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewSentToWhom"&objRS1("SpecimenID")))&"' "

						strInsert = strInsert & ", ShelfNumber"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewShelfNumber"&objRS1("SpecimenID")))&"' "

						strInsert = strInsert & ", TrayNumber"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewTrayNumber"&objRS1("SpecimenID")))&"' "

						strInsert = strInsert & ", BoxNumber"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewBoxNumber"&objRS1("SpecimenID")))&"' "

						strInsert = strInsert & ", SpaceNumber"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewSpaceNumber"&objRS1("SpecimenID")))&"' "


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
					objRS1.MoveNext
					Loop

					objRS1.Close
					Set objRS1 = Nothing


	End If
					
					If  Len(Request.Form("txtRequestedNumber"))>0 Then
					strSQL4 = "Select * from NIDA Where SpecimenNumber Like '"&Request.Form("txtRequestedNumber")&"%' order by SpecimenNumber desc"
					Else
					strSQL4 = "Select * from NIDA Where SpecimenID =" & Request.QueryString("specID") &" "
					End IF
					Set objRS4 = Server.CreateObject("ADODB.Recordset")
					objRS4.Open strSQL4, Oconn, 1, 3
				
					If objRS4.EOF then%>
					
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
					<tr>
						<td><font color="#191995" size=3><b>Liver Tissue Repository (NIDA)</b></font></td>
					</tr>
					</table>
	
					<h2><Font color="red"> No Specimen Found</font></h2>

					<%Else%>

					
					
					<form action="NIDASpecimen.asp?specID=<%=objRS4("SpecimenID")%>" method=post name=frmDisplay>
						<input type="hidden" name="Action" value="Update">	
						<input type="hidden" name="txtRequestedNumber" value="<%=Request.Form("txtRequestedNumber")%>">

					<font face="Arial Black">Specimen collected</font>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
							<tr><td bgcolor="#dbdbdb" width="25%" align="center">Specimen # <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="18%" align="center">Type</td>
								<td bgcolor="#dbdbdb" width="15%"  align="center">Date collected</td>
								<td bgcolor="#dbdbdb" width="30%" align="center">Reason of Specimen</td>
								<td width="15%"></td>
								<td width="35%"></td>
							</tr>
					<%Do While not objRS4.EOF
						strSQL = "Select Question2 from ResearchConsent Where ConsentID =" & objRS4("ConsentID") &" "
						Set objRS = Server.CreateObject("ADODB.Recordset")
						objRS.Open strSQL, Oconn, 1, 3
					%>		
							<tr>
								<td align="center"><%=objRS4("SpecimenNumber")%>&nbsp;</td>
								<td align="center"><%=objRS4("SpecimenType")%>&nbsp;</td>
								<td align="center"><%=objRS4("CollectDate")%>&nbsp;</td>
								<td align="center"><%=objRS4("ReasonSpecimen")%>&nbsp;</td>
								<td></td>
								<td></td>
							</tr>

							<%
							strSQL3 = "Select * from NIDASent Where SpecimenID =" & objRS4("SpecimenID") &" order by SentDate Desc"
							Set objRS3 = Server.CreateObject("ADODB.Recordset")
							objRS3.Open strSQL3, Oconn, 1, 3%>
							<tr><td align="center"></td>
								<td bgcolor="#dbdbdb"  align="center">Stored in<font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" colspan="2" align="center">Location</td>
								<td bgcolor="#dbdbdb"  align="center">Date Sent</td>
								<td bgcolor="#dbdbdb" align="center">Sent To</td>
								
							</tr>
							<tr><td></td>
								<td><select name="txtNewStorage<%=objRS4("SpecimenID")%>">
											<Option>
											<Option>FF
											<Option>OCT
											<Option>RL
											<Option>Frozen
										</Select></td>
								<td colspan="2">Room<select name="txtNewRoomNumber<%=objRS4("SpecimenID")%>" >
											<Option>
											<Option>BB402
											<Option>RR101
									</Select>Shelf<input type=text name="txtNewShelfNumber<%=objRS4("SpecimenID")%>" maxlength=4 size=1>
									Tray<input type=text name="txtNewTrayNumber<%=objRS4("SpecimenID")%>" maxlength=4 size=1>Box<input type=text name="txtNewBoxNumber<%=objRS4("SpecimenID")%>" maxlength=4 size=1>Space<input type=text name="txtNewSpaceNumber<%=objRS4("SpecimenID")%>" maxlength=4 size=1></td>
							<%If objRS("Question2")=0 then%>	
							<td colspan="2">UNABLE TO SEND TISSUE</td>
							<%Else%>
								<td align="center"><input type=text name="txtNewSentDate<%=objRS4("SpecimenID")%>" onBlur="validate_date(this,'Sent Date')" maxlength=10 size=10 ></td>
								<td><select name="txtNewSentTo<%=objRS4("SpecimenID")%>" >
											<Option>
											<Option>Brentnall
											<Option>NIDA
											<Option>Thummel
											<Option>Other
										</Select><input type=text name="txtNewSentToWhom<%=objRS4("SpecimenID")%>" maxlength=50 size=20 ></td>
							<%End If%>
							</tr>


							<%Do While not objRS3.EOF%>
							<tr><td></td>
								<td><select name="txtStorage<%=objRS3("SpecimenSentID")%>">
											<Option <% If objRS3("Storage")="" Then Response.Write "Selected"%>>
											<Option <% If objRS3("Storage")="FF" Then Response.Write "Selected"%>>FF
											<Option <% If objRS3("Storage")="OCT" Then Response.Write "Selected"%>>OCT
											<Option <% If objRS3("Storage")="RL" Then Response.Write "Selected"%>>RL
											<Option <% If objRS3("Storage")="Frozen" Then Response.Write "Selected"%>>Frozen
											</Select></td>
								<td colspan="2" >Room<select name="txtRoomNumber<%=objRS3("SpecimenSentID")%>" >
											<Option <% If objRS3("RoomNumber")="" Then Response.Write "Selected"%>>
											<Option <% If objRS3("RoomNumber")="BB402" Then Response.Write "Selected"%>>BB402
											<Option <% If objRS3("RoomNumber")="RR101" Then Response.Write "Selected"%>>RR101
											</Select> Shelf<input type=text name="txtShelfNumber<%=objRS3("SpecimenSentID")%>" maxlength=4 size=1 value="<%=objRS3("ShelfNumber")%>">
									Tray<input type=text name="txtTrayNumber<%=objRS3("SpecimenSentID")%>" maxlength=4 size=1 value="<%=objRS3("TrayNumber")%>">Box<input type=text name="txtBoxNumber<%=objRS3("SpecimenSentID")%>" maxlength=4 size=1 value="<%=objRS3("BoxNumber")%>">Space<input type=text name="txtSpaceNumber<%=objRS3("SpecimenSentID")%>" maxlength=4 size=1 value="<%=objRS3("SpaceNumber")%>"></td>
								<%If objRS("Question2")=0 then%>	
								<td colspan="2">UNABLE TO SEND TISSUE</td>
								<%Else%>
								<td align="center"><input type=text name="txtSentDate<%=objRS3("SpecimenSentID")%>"  onBlur="validate_date(this,'Sent Date')" maxlength=10 size=10 value="<%=objRS3("SentDate")%>" ></td>
								<td  ><select name="txtSentTo<%=objRS3("SpecimenSentID")%>" >
											<Option <% If objRS3("SentTo")="" Then Response.Write "Selected"%>>
											<Option <% If objRS3("SentTo")="Brentnall" Then Response.Write "Selected"%>>Brentnall
											<Option <% If objRS3("SentTo")="NIDA" Then Response.Write "Selected"%>>NIDA
											<Option <% If objRS3("SentTo")="Thummel" Then Response.Write "Selected"%>>Thummel
											<Option <% If objRS3("SentTo")="Other" Then Response.Write "Selected"%>>Other
											</Select><input type=text name="txtSentToWhom<%=objRS3("SpecimenSentID")%>" maxlength=50 size=20 value="<%=objRS3("SentToWhom")%>"></td>
								<%End If%>
							</tr>


							<%objRS3.MoveNext
							Loop

							objRS3.Close
							Set objRS3 = Nothing
							objRS.Close
							Set objRS = Nothing
							objRS4.MoveNext
							Loop%>
						</table>
						

					<hr>
				<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
							</form></td>
							
						</tr>
					</table>
					
				<%End If
						objRS4.Close
						Set objRS4 = Nothing
						
						
Else

' *******************************************************************************************************
' * Step2: Display the  message for unauthorized users 
' *******************************************************************************************************
					%>

					<Font color="red">You don't have IRB approval for the Tissue Repository for the Study of Liver Disease project. 
					<br>Contact the project director for authorization.</font>

			<%End IF%>


	<%	oConn.Close
		Set oConn = Nothing%>	
					</p>
					
					</td>
			</tr>
		</table>
	</body>

</html>


