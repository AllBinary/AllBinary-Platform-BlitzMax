' Generated Code Do Not Modify
' package org.allbinary.business.installer
' juses StringMaker

Type InitializerData Extends JObject
    Field DBUSER:String
    Field DBPASSWORD:String
    Field ADMINJDBCDRIVER:String
    Field ADMINSCHEMA:String
    Field ADMINSERVER:String
    Field ADMINPORT:String
    Field CUSTOMERJDBCDRIVER:String
    Field CUSTOMERNAME:String
    Field CUSTOMERUSERNAME:String
    Field CUSTOMERPASSWORD:String
    Field CUSTOMERSCHEMA:String
    Field CUSTOMERSERVER:String
    Field CUSTOMERPORT:String
    Field HISTORYJDBCDRIVER:String
    Field HISTORYNAME:String
    Field HISTORYUSERNAME:String
    Field HISTORYPASSWORD:String
    Field HISTORYSCHEMA:String
    Field HISTORYSERVER:String
    Field HISTORYPORT:String
    Field LOGJDBCDRIVER:String
    Field LOGNAME:String
    Field LOGUSERNAME:String
    Field LOGPASSWORD:String
    Field LOGSCHEMA:String
    Field LOGSERVER:String
    Field LOGPORT:String
    Field INVENTORYJDBCDRIVER:String
    Field INVENTORYNAME:String
    Field INVENTORYUSERNAME:String
    Field INVENTORYPASSWORD:String
    Field INVENTORYSCHEMA:String
    Field INVENTORYSERVER:String
    Field INVENTORYPORT:String
    Field STATICPAGESJDBCDRIVER:String
    Field STATICPAGESNAME:String
    Field STATICPAGESUSERNAME:String
    Field STATICPAGESPASSWORD:String
    Field STATICPAGESSCHEMA:String
    Field STATICPAGESSERVER:String
    Field STATICPAGESPORT:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InitializerData()
        Self.DBUSER = "DBUSER"
        Self.DBPASSWORD = "DBPASSWORD"
        Self.ADMINJDBCDRIVER = "ADMIN_JDBCDRIVER"
        Self.ADMINSCHEMA = "ADMINSCHEMA"
        Self.ADMINSERVER = "ADMINSERVER"
        Self.ADMINPORT = "ADMINPORT"
        Self.CUSTOMERJDBCDRIVER = "CUSTOMER_JDBCDRIVER"
        Self.CUSTOMERNAME = "CUSTOMERNAME"
        Self.CUSTOMERUSERNAME = "CUSTOMERUSERNAME"
        Self.CUSTOMERPASSWORD = "CUSTOMERPASSWORD"
        Self.CUSTOMERSCHEMA = "CUSTOMERSCHEMA"
        Self.CUSTOMERSERVER = "CUSTOMERSERVER"
        Self.CUSTOMERPORT = "CUSTOMERPORT"
        Self.HISTORYJDBCDRIVER = "HISTORY_JDBCDRIVER"
        Self.HISTORYNAME = "HISTORYNAME"
        Self.HISTORYUSERNAME = "HISTORYUSERNAME"
        Self.HISTORYPASSWORD = "HISTORYPASSWORD"
        Self.HISTORYSCHEMA = "HISTORYSCHEMA"
        Self.HISTORYSERVER = "HISTORYSERVER"
        Self.HISTORYPORT = "HISTORYPORT"
        Self.LOGJDBCDRIVER = "LOG_JDBCDRIVER"
        Self.LOGNAME = "LOGNAME"
        Self.LOGUSERNAME = "LOGUSERNAME"
        Self.LOGPASSWORD = "LOGPASSWORD"
        Self.LOGSCHEMA = "LOGSCHEMA"
        Self.LOGSERVER = "LOGSERVER"
        Self.LOGPORT = "LOGPORT"
        Self.INVENTORYJDBCDRIVER = "INVENTORY_JDBCDRIVER"
        Self.INVENTORYNAME = "INVENTORYNAME"
        Self.INVENTORYUSERNAME = "INVENTORYUSERNAME"
        Self.INVENTORYPASSWORD = "INVENTORYPASSWORD"
        Self.INVENTORYSCHEMA = "INVENTORYSCHEMA"
        Self.INVENTORYSERVER = "INVENTORYSERVER"
        Self.INVENTORYPORT = "INVENTORYPORT"
        Self.STATICPAGESJDBCDRIVER = "STATICPAGES_JDBCDRIVER"
        Self.STATICPAGESNAME = "STATICPAGESNAME"
        Self.STATICPAGESUSERNAME = "STATICPAGESUSERNAME"
        Self.STATICPAGESPASSWORD = "STATICPAGESPASSWORD"
        Self.STATICPAGESSCHEMA = "STATICPAGESSCHEMA"
        Self.STATICPAGESSERVER = "STATICPAGESSERVER"
        Self.STATICPAGESPORT = "STATICPAGESPORT"
    End Method

    Method jinit_InitializerData:InitializerData()
        Self.jfields_InitializerData()
        Return Self
    End Method
    

    Method getJdbcDriverSolutionInfo:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("The following describes the possible problems and solutions regarding the Jdbc Driver error(s):<p/>")
        stringBuffer.append("1. A JDBC driver you specified is not in your classpath.<br/>")
        stringBuffer.append("Solution 1: Move the JDBC driver into any directory specified in the existing classpath. <br/>")
        stringBuffer.append("Solution 2: Add the directory that contains the JDBC driver to the classpath.<br/>")
        stringBuffer.append("Solution 3: Add the JDBC driver to the WEB-INF/lib directory where you installed this webapp.<br/>")
        stringBuffer.append("2. The JDBC driver you specified does not exit.<br/>")
        stringBuffer.append("Solution: Get a JDBC driver. <br/>")
        stringBuffer.append("3. The JDBC driver you specified is not valid.<br/>")
        stringBuffer.append("Solution: Use a valid JDBC driver.<p/>")
        Return stringBuffer.toString()
    End Method
End Type

Type InitializerData_S
    Global jinst:InitializerData_S
    Field instance:InitializerData

    Function jc:InitializerData_S()
        If jinst = Null Then
            jinst = New InitializerData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New InitializerData.jinit_InitializerData()
    End Method
    

    Function getInstance:InitializerData()
        Return InitializerData_S.jc().instance
    End Function
End Type

