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
			
				<%'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					

				

				If Request.Form("Action") = "Update" Then

					

					'Set required variables
					adCmdText = 1

					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					
					objRS1.Open "Select * from VesselStorage Where UNOSID ='" & Request.QueryString("ID")&"' and UsedByTxID is Null and DiscardDate is Null", oConn,1,3
					
					Do While not objRS1.EOF
				
						'Start building the SQL string to update insurance table
						strSQL = "UPDATE VesselStorage SET "

						'Add the value to the SQL string
						'strSQL = strSQL & " UNOSID = '"& Cstr(Request.QueryString("ID"))&"'"

						If Len(Request.Form("txtDiscardDate"&objRS1("VesselID")))=0 Then
							strSQL = strSQL & " DiscardDate = Null"
						Else
							strSQL = strSQL & " DiscardDate = '"& Cstr(Request.Form("txtDiscardDate"&objRS1("VesselID")))&"'"
						End If

						strSQL = strSQL & ", Location = '"& Cstr(Request.Form("txtLocation"&objRS1("VesselID")))&"'"
						

						'Set the Where clause
						strSQL = strSQL & " Where (VesselID =" & objRS1("VesselID")&") "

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

						'Set objRS3 = Server.CreateObject("ADODB.Recordset")
						'objRS3.Open "Select * from VesselMonitoring Where VesselID =" & objRS1("VesselID")&" ", oConn,1,3

							'Do While not objRS3.EOF

							'Start building the SQL string to update insurance table
							'strSQL = "UPDATE VesselMonitoring SET "

							'Add the value to the SQL string
							
							'If Len(Request.Form("txtMonitorDate"&objRS3("MonitorID")))=0 Then
							'strSQL = strSQL & " MonitorDate = Null"
							'Else
							'strSQL = strSQL & " MonitorDate = '"& Cstr(Request.Form("txtMonitorDate"&objRS3("MonitorID")))&"'"
							'End If

							'strSQL = strSQL & ", FrigTemp = '"& Cstr(Request.Form("txtFrigTemp"&objRS3("MonitorID")))&"'"
							'strSQL = strSQL & ", MonitorBy = '"& Cstr(Request.Form("txtMonitorBy"&objRS3("MonitorID")))&"'"
							

							'Set the Where clause
							'strSQL = strSQL & " Where (MonitorID =" & objRS3("MonitorID")&") "

							'Create the command object
							'Set objCmd3 = Server.CreateObject("ADODB.Command")

							'Set the command object properties
							'Set objCmd3.ActiveConnection = oConn
							'objCmd3.CommandText = strSQL
							'objCmd3.CommandType = adCmdText

							'Execute the command
							'objCmd3.Execute

							'Close and dereference database objects
							'Set objCmd3 = Nothing
							'objRS3.MoveNext
							'Loop

						'objRS3.Close
						'Set objRS3 = Nothing

						If Len(Request.Form("txtNewMonitorDate"&objRS1("VesselID")))>0 and Len(Request.Form("txtNewFrigTemp"&objRS1("VesselID")))>0 Then
						

						adCmdText = 1
						
						'Start building the SQL string
						strInsert = "Insert into VesselMonitoring (VesselID"
						strValues = "Values (" &CStr(ObjRS1("VesselID")) & " "

						
						If Len(Request.Form("txtNewMonitorDate"&objRS1("VesselID")))>0 Then
						strInsert = strInsert & ", MonitorDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewMonitorDate"&objRS1("VesselID")))&"' "
						End If
						
						strInsert = strInsert & ", FrigTemp"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewFrigTemp"&objRS1("VesselID")))&"' "
						
						strInsert = strInsert & ", MonitorBy"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewMonitorBy"&objRS1("VesselID")))&"' "
						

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
					
				
					strSQL4 = "Select * from VesselStorage Where UNOSID ='" & Request.QueryString("ID") &"' order by Label asc"
				
					Set objRS4 = Server.CreateObject("ADODB.Recordset")
					objRS4.Open strSQL4, Oconn, 1, 3
				
					%>

					<form action="vesselInfo.asp?ID=<%=objRS4("UNOSID")%>" method=post name=frmDisplay>
						<input type="hidden" name="Action" value="Update">	
					
					
	
					<font face="Arial Black">Donor Vessel Information</font>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
							<tr><td bgcolor="#dbdbdb" width="20%" align="center">UNOSID #</td>
								<td bgcolor="#dbdbdb" width="20%" align="center">Label #</td>
								<td bgcolor="#dbdbdb" width="30%" align="center">Type</td>
								<td bgcolor="#dbdbdb" width="15%"  align="center">Date stored</td>
								<td bgcolor="#dbdbdb" width="30%" align="center" >How stored</td>
								<td bgcolor="#dbdbdb" width="10%" align="center">Length</td>
								<td bgcolor="#dbdbdb" width="20%" align="center">Location</td>
								<td bgcolor="#dbdbdb" width="15%" align="center">Discard Date</td>
								<td bgcolor="#dbdbdb" width="15%" align="center">Target to Discard</td>
							</tr>
					<%Do While not objRS4.EOF%>	
							<tr>
								<td align="center"><%=objRS4("UNOSID")%>&nbsp;</td>
								<td align="center"><%=objRS4("Label")%>&nbsp;</td>
								<td align="center"><%=objRS4("Vessel")&" "&objRS4("OtherVessel")%>&nbsp;</td>
								<td align="center"><%=objRS4("StorageDate")%>&nbsp;</td>
								<td align="center"><%=objRS4("PreservationFluid")%>&nbsp;</td>
								<td align="center"><%=objRS4("Length")%> cm</td>
								<td align="center"><input type=text name="txtLocation<%=objRS4("VesselID")%>" maxlength=50 size=20 value="<%=objRS4("Location")%>">
								<td align="center"><input type=text name="txtDiscardDate<%=objRS4("VesselID")%>" size=10 onBlur="validate_date(this,'Discard Date')"  value="<%=objRS4("DiscardDate")%>"></td>
								<td align="center"><font color="red"><%=objRS4("StorageDate")+14%></font></td>
							</tr>

							<%
							strSQL3 = "Select * from VesselMonitoring Where VesselID =" & objRS4("VesselID") &" order by MonitorDate Desc"
							Set objRS3 = Server.CreateObject("ADODB.Recordset")
							objRS3.Open strSQL3, Oconn, 1, 3%>
							<tr>    <td align="center"></td>
								<td bgcolor="#dbdbdb"  align="center">Date checked<font color="Red">*</font></td>
								<td bgcolor="#dbdbdb"  align="center">Refrigerator Temperature<font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" colspan="2" align="center">Checked by</td>
								<td align="center"></td>
								<td></td>
								<td></td>				
							</tr>
							<tr><td></td>
								<td align="center"><input type=text name="txtNewMonitorDate<%=objRS4("VesselID")%>" size=10 onBlur="validate_date(this,'Date checked')" ></td>
								<td align="center"><input type=text name="txtNewFrigTemp<%=objRS4("VesselID")%>" maxlength=8 size=3>degrees</td>
								<td align="center" colspan="2"><%If FullAccess then response.write UserRS("UserName")%><input type="hidden" name="txtNewMonitorBy<%=objRS4("VesselID")%>" value="<%=UserRS("UserName")%>" ></td>
								<td></td>
								<td></td>
								<td></td>	
							</tr>


							<%Do While not objRS3.EOF%>
							<tr><td></td>
								<td align="center" ><%=objRS3("MonitorDate")%></td>
								<td align="center"><%=objRS3("FrigTemp")%> degrees</td>
								<td align="center" colspan="2"><%=objRS3("MonitorBy")%></td>
								<td></td>
								<td></td>
								<td></td>	
							</tr>


							<%objRS3.MoveNext
							Loop

							objRS3.Close
							Set objRS3 = Nothing
							objRS4.MoveNext
							Loop%>
						</table>
						

					
				<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%end If%>
							</form></td>

							
						</tr>
					</table>
					
				<%
						objRS4.Close
						Set objRS4 = Nothing
						
						
		UserRS.Close
		Set UserRS=Nothing

		oConn.Close
		Set oConn = Nothing%>	
					</p>
					<p><font class="update" size="2">For UNOS Policies 5.7 Vessel Recovery, Storage, and Transplant see UWMC
			Liver Transplant Guideline XI. J) UNOS Vessel Storage Policy at 
			<a target=UNOSpolicy href="https://depts.washington.edu/surgdiv/transplantation/liver/11-donor.html">https://depts.washington.edu/surgdiv/transplantation/liver/11-donor.html</a>.</font>


					</td>
			</tr>
		</table>
	</body>

</html>


