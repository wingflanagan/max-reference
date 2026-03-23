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
					Dim objRS4
					Dim objCmd
					Dim objParm2
					Dim ObjRS2
					Dim objRSNurse
					Dim objParm
					Dim objParm1
					Dim ObjRS1
					Dim objCmd1
					Dim ObjRS
					Dim Counter

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					%>

				<tr>

				<td valign="top" width="750">
				 <table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
					<tr>
						<td align = "center"><font color="#191995" size=3><b>Kidney/Pancreas Program</b></font></td>
					</tr>
					</table>

		<table border=0 cellpadding="0" cellspacing="0" width="100%">

						<tr ><form target="report"  action="listKTx.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Kidney Transplant List</font></td>
							<td colspan="2" align="center">From year:<Select name=txtFromYear>
											<Option>2021
											<Option>2020
											<Option>2019
											<Option>2018
											<Option>2017
											<Option>2016
											<Option>2015
											<Option>2014
											<Option>2013
											<Option>2012
											<Option>2011
											<Option>2010
											<Option>2009
											<Option>2008
											<Option>2007
											<Option>2006
											<Option>2005
											<Option>2004
											<Option>2003
											<Option>2002
											<Option>2001
											<Option>2000
											<Option>1999
											<Option>1998
											<Option>1997
											<Option>1996
											<Option>1995
											<Option>1994
											<Option>1993
											<Option>1992
											<Option>1991
											<Option>1990
											<Option>1989
											<Option>1988
											<Option>1978
											<Option>1968
											</select></td>

							<td>

							<input type=submit name=btnSubmit value="View" ID="Submit9">

							</form></td>
						</tr>
						<tr bgcolor="#dbdbdb"><form target="report" action="listKPTx.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Pancreas Transplant and KP Tranplant List</font></td>
							<td colspan="2" align="center">From year:<Select name=txtFromYear>
											<Option>2021
											<Option>2020
											<Option>2019
											<Option>2018
											<Option>2017
											<Option>2016
											<Option>2015
											<Option>2014
											<Option>2013
											<Option>2012
											<Option>2011
											<Option>2010
											<Option>2009
											<Option>2008
											<Option>2007
											<Option>2006
											<Option>2005
											<Option>2004
											<Option>2003
											<Option>2002
											<Option>2001
											<Option>2000
											<Option>1999
											<Option>1998
											<Option>1997
											<Option>1996
											<Option>1995
											<Option>1994
											<Option>1993
											<Option>1992
											<Option>1991
											<Option>1990
											</select></td>

							<td>

							<input type=submit name=btnSubmit value="View" ID="Submit10">

							</form></td>
						</tr>

						<tr ><form target="report" action="listKProcurement.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form1">
							<td><font face="Arial Black">Kidney Living Donor/Recipient Overview</font></td>
							<td colspan="2" align="center">From year:<Select name=txtFromYear >
											<Option>2021
											<Option>2020
											<Option>2019
											<Option>2018
											<Option>2017
											<Option>2016
											<Option>2015
											<Option>2014
											<Option>2013
											<Option>2012
											<Option>2011
											<Option>2010
											<Option>2009
											<Option>2008
											<Option>2007
											<Option>2006
											<Option>2005
											<Option>2004
											<Option>2003
											<Option>2002
											<Option>2001
											<Option>2000
											<Option>1999
											<Option>1998
											<Option>1997
											<Option>1996
											<Option>1995
											<Option>1994
											<Option>1993
											<Option>1992
											<Option>1991
											<Option>1990
											<Option>1989
											<Option>1988
											<Option>1978
											<Option>1968
											</select></td>

							<td>
							<%If UserRS("DonorFullAccess") then%>
							<input type=submit name=btnSubmit value="View" ID="Submit1">
							<%end If%>
							</form></td>
						</tr>



                        <tr bgcolor="#dbdbdb"><form target="report"  action="listKTxFailed.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Kidney Failed Transplant List</font></td>
							<td colspan="2" align="center">From year:<Select name=txtFromYear>
											<Option>2021
											<Option>2020
											<Option>2019
											<Option>2018
											<Option>2017
											<Option>2016
											<Option>2015
											<Option>2014
											<Option>2013
											<Option>2012
											<Option>2011
											<Option>2010
											<Option>2009
											<Option>2008
											<Option>2007
											<Option>2006
											<Option>2005
											<Option>2004
											<Option>2003
											<Option>2002
											<Option>2001
											<Option>2000
											<Option>1999
											<Option>1998
											<Option>1997
											<Option>1996
											<Option>1995
											<Option>1994
											<Option>1993
											<Option>1992
											<Option>1991
											<Option>1990
											<Option>1989
											<Option>1988
											<Option>1978
											<Option>1968
											</select></td>

							<td>

							<input type=submit name=btnSubmit value="View" ID="Submit20">

							</form></td>
						</tr>
                        <tr><form target="report" action="listKPTxFailed.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Pancreas Failed Transplant List</font></td>
							<td colspan="2" align="center">From year:<Select name=txtFromYear>
											<Option>2021
											<Option>2020
											<Option>2019
											<Option>2018
											<Option>2017
											<Option>2016
											<Option>2015
											<Option>2014
											<Option>2013
											<Option>2012
											<Option>2011
											<Option>2010
											<Option>2009
											<Option>2008
											<Option>2007
											<Option>2006
											<Option>2005
											<Option>2004
											<Option>2003
											<Option>2002
											<Option>2001
											<Option>2000
											<Option>1999
											<Option>1998
											<Option>1997
											<Option>1996
											<Option>1995
											<Option>1994
											<Option>1993
											<Option>1992
											<Option>1991
											<Option>1990
											</select></td>

							<td>

							<input type=submit name=btnSubmit value="View" ID="Submit21">

							</form></td>
						</tr>

						<tr bgcolor="#dbdbdb"><form target="report" action="listMonth.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td ><font face="Arial Black">Monthly Anniversary List</font></td>
							<td colspan="2">
							Pgr:<select name=txtOrgan ID="Select1">
											<Option>
											<Option>Liver
											<Option>KP


							</select>
							<%Set objRSNurse =  Server.CreateObject("ADODB.Recordset")
							objRSNurse.Open "Select * from Employees Where Job='Nurse' Order by EmployFName, EmployLName", Oconn, 1, 3
								%>
							NC:<select name=txtNC>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSNurse.EOF%>
							<option ><%=Left(objRSNurse("EmployFName"),1)&""&objRSNurse("EmployMInitial")&""&Left(objRSNurse("EmployLName"),1)%></option>
							<%
							objRSNurse.MoveNext
							Loop

							'Close and dereference database objects
							objRSNurse.Close
							Set objRSNurse = Nothing

							%>
							</select>
							For month:<Select name=txtMonth>
											<Option>
											<Option >January
											<Option >February
											<Option >March
											<Option >April
											<Option >May
											<Option >June
											<Option >July
											<Option>August
											<Option>September
											<Option >October
											<Option >November
											<Option >December
											</select></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit13">
							<%end If%>
							</form></td>
						</tr>

						<tr><form target="report" action="letterKPMonthAnniv.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form9">
							<td ><font face="Arial Black">Monthly Anniversary KP Letters</font></td>
							<td  align="right" ></td>
							<td  align="center">For month:<Select name=txtMonth ID="Select5">
											<Option>
											<Option >January
											<Option >February
											<Option >March
											<Option >April
											<Option >May
											<Option >June
											<Option >July
											<Option>August
											<Option>September
											<Option >October
											<Option >November
											<Option >December
											</select></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit17">
							<%end If%>
							</form></td>
						</tr>
						<tr bgcolor="#dbdbdb"><form target="report" action="listLabels.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td ><font face="Arial Black">Monthly Anniversary Labels</font></td>
							<td  align="right" >

							Organ:<select name=txtOrgan>
											<Option>
											<Option>Liver
											<Option>Kidney
											<Option>Pancreas
											<Option value=Kidney&Pancreas>K&P
											<Option>Islet
											<Option>Kidney&Islet
							</select></td>
							<td  align="center">For month:<Select name=txtMonth>
											<Option>
											<Option >January
											<Option >February
											<Option >March
											<Option >April
											<Option >May
											<Option >June
											<Option >July
											<Option>August
											<Option>September
											<Option >October
											<Option >November
											<Option >December
											</select></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit14">
							<%end If%>
							</form></td>
						</tr>

						<tr ><form target="report" action="listKPOutsideTx.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form12">
							<td colspan="3"><font face="Arial Black">Kidney/Pancreas Outside Tx Patients List</font></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit18">
							<%end If%>
							</form></td>
						</tr>
						<tr bgcolor="#dbdbdb"><form target="report" action="listReminders.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Reminders List</font></td>
							<td colspan="2">
						<%Set objRSNurse =  Server.CreateObject("ADODB.Recordset")
							objRSNurse.Open "Select * from Employees where Inactive=0 Order by EmployFName, EmployLName", Oconn, 1, 3
								%>
							For:<select name=cboNurse>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSNurse.EOF%>
							<option><%=objRSNurse("EmployFName")&" "&objRSNurse("EmployLName")%></option>
							<%
							objRSNurse.MoveNext
							Loop

							'Close and dereference database objects
							objRSNurse.Close
							Set objRSNurse = Nothing

							%>
							</select>
							Sort by:<Select name=txtSort>
											<Option>
											<Option value="PatientName">Patient
											<Option value="ReminderDate">Date
											</Select></td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit15">
							<%end If%>
							</form></td>
						</tr>

						<tr ><form target="report" action="listNephPtNC.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Transplant Nephrology Patient List</font></td>
							<td colspan="2" align="center">
							<%Set objRSNurse =  Server.CreateObject("ADODB.Recordset")
							objRSNurse.Open "Select * from Employees Where Job='Nurse' Order by EmployFName, EmployLName", Oconn, 1, 3
								%>
							NC:<select name=txtNC>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSNurse.EOF%>
							<option ><%=Left(objRSNurse("EmployFName"),1)&""&objRSNurse("EmployMInitial")&""&Left(objRSNurse("EmployLName"),1)%></option>
							<%
							objRSNurse.MoveNext
							Loop

							'Close and dereference database objects
							objRSNurse.Close
							Set objRSNurse = Nothing

							%>
							</select>
							Sort by:<Select name=txtSort>
											<Option>
											<Option value="PatientName">Patient
											<Option value="PatientStatus">Status
											</Select></td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit16">
							<%end If%>
							</form></td>
						</tr>
						
						
						<tr bgcolor="#dbdbdb"><form target="report" action="listMismatchHepC.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form6">
							<td  colspan="3"><font face="Arial Black">Transplant Recipients with HepC Positive Donor</font></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit6">
							<%end If%>
							</form></td>
						</tr>
						<tr ><form target="report" action="listMismatchHepB.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form7">
							<td colspan="3"><font face="Arial Black">Transplant Recipients with HepBcAb Positive Donor</font></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit7">
							<%end If%>
							</form></td>
						</tr>
						<tr bgcolor="#dbdbdb"><form target="report" action="listMismatchHighRisk.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form8">
							<td  colspan="3"><font face="Arial Black">Transplant Recipients with High Risk Donor</font></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit8">
							<%end If%>
							</form></td>
						</tr>


						
						<tr bgcolor="#dbdbdb"><form target="report" action="listPostKPShortTerm.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form14">
							<td  colspan="3"><font face="Arial Black">Post KP Recipients Short Term and Last Labs </font>

							NC:<Select name="txtNC" >
							                <Option value="Colette">Colette
											<Option value="Huimin">Huimin
											<Option value="Lauren">Lauren


							</td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit19">
							<%end If%>
							</form></td>
						</tr>
						
						
						<tr >
							<td  colspan="3"><font face="Arial Black">Post KP Patients Between 3 months and 3 years Out with Cr>2</font></td>

							<td></td>
						</tr>
						<tr ><form target="report" action="listPost3mo1yrKPCRE.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form17">
							<td  colspan="3" align="right">Between 3 months and 1 year out </font></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit27">
							<%end If%>
							</form></td>
						</tr>
						<tr ><form target="report" action="listPost1-2yrsKPCRE.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form13">
							<td  colspan="3" align="right">Between 1 year and 2 years out </font></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit23">
							<%end If%>
							</form></td>
						</tr>
						<tr ><form target="report" action="listPost2-3yrsKPCRE.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form18">
							<td  colspan="3" align="right">Between 2 years and 3 years out </font></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit28">
							<%end If%>
							</form></td>
						</tr>
						<tr bgcolor="#dbdbdb"><form target="report" action="listPostKPLastLabs.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form10">
							<td  colspan="3"><font face="Arial Black">Post KP Recipients Less than 3 Years Out and Last Labs over 3 Months Ago</font>

							NC:<Select name="txtNC" >
							                <Option value="Chris">Chris
											<Option value="Colette">Colette
											<Option value="Huimin">Huimin
											<Option value="Janette">Janette
											<Option value="Jennifer">Jennifer
										    <Option value="Lauren">Lauren


							</td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit12">
							<%end If%>
							</form></td>
						</tr>
						<tr ><form target="report" action="listPostKPLastLabs3-5yr.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form19">
							<td  colspan="3"><font face="Arial Black">Post KP Recipients 3-5 Years Out and Last Labs over 3 Months Ago</font>

							NC:<Select name="txtNC" >
							                <Option value="Chris">Chris
											<Option value="Janette">Janette
											<Option value="Jennifer">Jennifer
										
											

							</td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit29">
							<%end If%>
							</form></td>
						</tr>
						<tr bgcolor="#dbdbdb"><form target="report" action="listPostKPLastLabs5-10yr.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form21">
							<td  colspan="3"><font face="Arial Black">Post KP Recipients 5-10 Years Out and Last Labs over 3 Months Ago</font>

							NC:<Select name="txtNC" >
							                 <Option value="Chris">Chris
											<Option value="Janette">Janette
											<Option value="Jennifer">Jennifer

							</td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit31">
							<%end If%>
							</form></td>
						</tr>
						<tr ><form target="report" action="listPostKPLastLabsOver10yr.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form20">
							<td  colspan="3"><font face="Arial Black">Post KP Recipients Over 10 Years Out and Last Labs over 3 Months Ago</font>

							NC:<Select name="txtNC" >
							                <Option value="Chris">Chris
											<Option value="Colette">Janette
											<Option value="Jennifer">Jennifer
									</td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit30">
							<%end If%>
							</form></td>
						</tr>
						<tr bgcolor="#dbdbdb"><form target="report" action="listPrimNephrologistAll.asp" method=post name=frmDisplay ID="Form16">
							<td colspan="3"><font face="Arial Black">Post KP Patients less 3 Years Out per NC:</font>

							<select name=txtNC >
							                <Option value="Chris">Chris
											<Option value="Colette">Colette
											<Option value="Huimin">Huimin
											<Option value="Janette">Janette
											<Option value="Jennifer">Jennifer
										    <Option value="Lauren">Lauren
							</select>
							Sort by:<Select name=txtSort ID="Select6">
							                <Option value="PatientName">Patient Name
											<Option value="PatientStatus">Patient Status

											</Select></td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit26">
							<%end If%>
							</form></td></tr>
						<tr ><form target="report" action="listPrimNephrologist.asp" method=post name=frmDisplay ID="Form2">
							<td colspan="3"><font face="Arial Black">UW Primary Nephrologist per MD:</font>

							<select name=cboName ID="Select2">
							<option>Blosser</option>
							<option>De Castro</option>
							<option>Leca</option>
							<option>Ng</option>
							
							</select>
							Sort by:<Select name=txtSort ID="Select8">
											<Option value="PatientName">Patient Name
											<Option value="PatientStatus">Patient Status
											</Select></td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit2">
							<%end If%>
							</form></td></tr>


						<tr bgcolor="#dbdbdb"><form target="report" action="listPrimNephrologistNC.asp" method=post name=frmDisplay ID="Form3">
							<td colspan="3"><font face="Arial Black">UW Primary Nephrologist per NC:</font>
						   <select name=txtNC >
							                <Option value="Chris">Chris
											<Option value="Colette">Colette
											<Option value="Huimin">Huimin
											<Option value="Janette">Janette
											<Option value="Jennifer">Jennifer
										    <Option value="Lauren">Lauren
							</select>
							Sort by:<Select name=txtSort ID="Select9">
											<Option value="PatientName">Patient Name
											<Option value="PatientStatus">Patient Status
											</Select></td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit3">
							<%end If%>
							</form></td></tr>

							<tr><td colspan="4"><hr></td></tr>

						</tr>

					</table>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" >
					<tr>
						<td align = "center"><font color="#191995" size=3><b>Liver Program</b></font></td>
					</tr>
					</table>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">



						<tr bgcolor="#dbdbdb"><form target="report" action="listLTx.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Liver Transplant List</font></td>
							<td colspan="2" align="center">From year:<Select name=txtFromYear>
											<Option>2021
											<Option>2020
											<Option>2019
											<Option>2018
											<Option>2017
											<Option>2016
											<Option>2015
											<Option>2014
											<Option>2013
											<Option>2012
											<Option>2011
											<Option>2010
											<Option>2009
											<Option>2008
											<Option>2007
											<Option>2006
											<Option>2005
											<Option>2004
											<Option>2003
											<Option>2002
											<Option>2001
											<Option>2000
											<Option>1999
											<Option>1998
											<Option>1997
											<Option>1996
											<Option>1995
											<Option>1994
											<Option>1993
											<Option>1992
											<Option>1991
											<Option>1990
											<Option>1989
											</select></td>

							<td>

							<input type=submit name=btnSubmit value="View" ID="Submit34">

							</form></td>
						</tr>
						<tr><form target="report" action="listLProcurement.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form23">
							<td><font face="Arial Black">Liver Living Donor/Recipient Overview</font></td>
							<td colspan="2" align="center"></td>

							<td>
							<%If UserRS("DonorFullAccess") then%>
							<input type=submit name=btnSubmit value="View" ID="Submit36">
							<%end If%>
							</form></td>
						</tr>
						<tr bgcolor="#dbdbdb"><form target="report" action="listLTxFailed.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Liver Failed Transplant List</font></td>
							<td colspan="2" align="center">From year:<Select name=txtFromYear>
											<Option>2021
											<Option>2020
											<Option>2019
											<Option>2018
											<Option>2017
											<Option>2016
											<Option>2015
											<Option>2014
											<Option>2013
											<Option>2012
											<Option>2011
											<Option>2010
											<Option>2009
											<Option>2008
											<Option>2007
											<Option>2006
											<Option>2005
											<Option>2004
											<Option>2003
											<Option>2002
											<Option>2001
											<Option>2000
											<Option>1999
											<Option>1998
											<Option>1997
											<Option>1996
											<Option>1995
											<Option>1994
											<Option>1993
											<Option>1992
											<Option>1991
											<Option>1990
											<Option>1989
											</select></td>

							<td>

							<input type=submit name=btnSubmit value="View" ID="Submit39">

							</form></td>
						</tr>
						<tr><form target="report" action="listMonth.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td ><font face="Arial Black">Monthly Anniversary List</font></td>
							<td colspan="2" align="right" >
							Pgr:<select name=txtOrgan ID="Select4">
											<Option>
											<Option>Liver
											<Option>KP


							</select>
							<%Set objRSNurse =  Server.CreateObject("ADODB.Recordset")
							objRSNurse.Open "Select * from Employees Where Job='Nurse' Order by EmployFName, EmployLName", Oconn, 1, 3
								%>
							NC:<select name=txtNC>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSNurse.EOF%>
							<option ><%=Left(objRSNurse("EmployFName"),1)&""&objRSNurse("EmployMInitial")&""&Left(objRSNurse("EmployLName"),1)%></option>
							<%
							objRSNurse.MoveNext
							Loop

							'Close and dereference database objects
							objRSNurse.Close
							Set objRSNurse = Nothing

							%>
							</select>
							For month:<Select name=txtMonth>
											<Option>
											<Option >January
											<Option >February
											<Option >March
											<Option >April
											<Option >May
											<Option >June
											<Option >July
											<Option>August
											<Option>September
											<Option >October
											<Option >November
											<Option >December
											</select></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit40">
							<%end If%>
							</form></td>
						</tr>
						<tr bgcolor="#dbdbdb"><form target="report" action="letterMonthAnniv.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form24">
							<td ><font face="Arial Black">Monthly Anniversary Liver Letters</font></td>
							<td  align="right" ></td>
							<td  align="center">For month:<Select name=txtMonth ID="Select7">
											<Option>
											<Option >January
											<Option >February
											<Option >March
											<Option >April
											<Option >May
											<Option >June
											<Option >July
											<Option>August
											<Option>September
											<Option >October
											<Option >November
											<Option >December
											</select></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit41">
							<%end If%>
							</form></td>
						</tr>

						<tr><form target="report" action="listLabels.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td ><font face="Arial Black">Monthly Anniversary Labels</font></td>
							<td  align="right" >

							Organ:<select name=txtOrgan>
											<Option>
											<Option>Liver
											<Option>Kidney
											<Option>Pancreas
											<Option value=Kidney&Pancreas>K&P
											<Option>Islet
											<Option>Kidney&Islet
							</select></td>
							<td  align="center">For month:<Select name=txtMonth>
											<Option>
											<Option >January
											<Option >February
											<Option >March
											<Option >April
											<Option >May
											<Option >June
											<Option >July
											<Option>August
											<Option>September
											<Option >October
											<Option >November
											<Option >December
											</select></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit43">
							<%end If%>
							</form></td>
						</tr>
                        <tr bgcolor="#dbdbdb"><form target="report" action="listLOutsideTx.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form26">
							<td colspan="3"><font face="Arial Black">Liver Outside Tx Patients List</font></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit44">
							<%end If%>
							</form></td>
						</tr>

						<tr><form target="report" action="listReminders.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Reminders List</font></td>
							<td colspan="2">
						<%Set objRSNurse =  Server.CreateObject("ADODB.Recordset")
							objRSNurse.Open "Select * from Employees where Inactive=0 Order by EmployFName, EmployLName", Oconn, 1, 3
								%>
							For:<select name=cboNurse>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSNurse.EOF%>
							<option><%=objRSNurse("EmployFName")&" "&objRSNurse("EmployLName")%></option>
							<%
							objRSNurse.MoveNext
							Loop

							'Close and dereference database objects
							objRSNurse.Close
							Set objRSNurse = Nothing

							%>
							</select>
							Sort by:<Select name=txtSort>
											<Option>
											<Option value="PatientName">Patient
											<Option value="ReminderDate">Date
											</Select></td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit46">
							<%end If%>
							</form></td>
						</tr>


						<tr bgcolor="#dbdbdb"><form target="report" action="listMismatchCMV.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form28">
							<td  colspan="3"><font face="Arial Black">Transplant Recipients CMV D+/R- (4 months back)</font></td>

							<td>
							<%If FullAccess or UserRS("IDFullAccess") then%>
							<input type=submit name=btnSubmit value="View" ID="Submit48">
							<%end If%>
							</form></td>
						</tr>
						<tr ><form target="report" action="listMismatchEBV.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form15">
							<td  colspan="3"><font face="Arial Black">Transplant Recipients EBV D+/R- </font></td>

							<td>
							<%If FullAccess or UserRS("IDFullAccess") then%>
							<input type=submit name=btnSubmit value="View" ID="Submit22">
							<%end If%>
							</form></td>
						</tr>
						<tr bgcolor="#dbdbdb"><form target="report" action="listMismatchHepC.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form29">
							<td  colspan="3"><font face="Arial Black">Transplant Recipients with HepC Positive Donor</font></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit49">
							<%end If%>
							</form></td>
						</tr>
						<tr ><form target="report" action="listMismatchHepB.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form30">
							<td colspan="3"><font face="Arial Black">Transplant Recipients with HepBcAb Positive Donor</font></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit50">
							<%end If%>
							</form></td>
						</tr>
						<tr bgcolor="#dbdbdb"><form target="report" action="listMismatchHighRisk.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form31">
							<td  colspan="3"><font face="Arial Black">Transplant Recipients with High Risk Donor</font></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit51">
							<%end If%>
							</form></td>
						</tr>
						<tr ><form target="report" action="list1-3yLiverTxandLabs.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form11">
							<td  colspan="3"><font face="Arial Black">Post Liver Recipients 1-3 Years Out and Last Labs over 3 Months</font></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit11">
							<%end If%>
							</form></td>
						</tr>
						<tr bgcolor="#dbdbdb"><form target="report" action="list1yLiverTxLastLabs.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form32">
							<td  colspan="3"><font face="Arial Black">Post Liver Recipients and last immuno labs - List </font></td>

							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit52">
							<%end If%>
							</form></td>
						</tr>
						<tr ><form target="report" action="letters1yLiverTxLastLabs.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form33">
							<td  colspan="3"><font face="Arial Black">Post Liver Recipients and last immuno labs - Letters </font>&nbsp;&nbsp;
							last immuno labs prior to: <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text1"></td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit53">
							<%end If%>
							</form></td>
						</tr>


							<tr><td colspan="4"><hr></td></tr>

						</tr>

					</table>
		<%
					UserRS.Close
					Set UserRS=Nothing
					oConn.Close
					Set oConn = Nothing%>
					</td>
			</tr>
		</table>
	</body>

</html>

