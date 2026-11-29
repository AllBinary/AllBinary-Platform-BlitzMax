' Generated Code Do Not Modify
' package org.allbinary.business.installer
' juses LogUtil StringMaker StdUtil HashMap Set Map InitializerData Exception LogConfigTypes LogConfigTypeFactory CommonStrings StringValidationUtil UserDbInitInfo HistoryDbInitInfo LogDbInitInfo StaticPagesDbInitInfo InventoryDbInitInfo

Type Initializer Extends JObject
    Field logUtil_t:LogUtil
    Field userJdbcDriver_Initializer:String
    Field userName_Initializer:String
    Field userUserName_Initializer:String
    Field userPassword_Initializer:String
    Field userSchema_Initializer:String
    Field userServer_Initializer:String
    Field userPort_Initializer:String
    Field historyJdbcDriver_Initializer:String
    Field historyName_Initializer:String
    Field historyUserName_Initializer:String
    Field historyPassword_Initializer:String
    Field historySchema_Initializer:String
    Field historyServer_Initializer:String
    Field historyPort_Initializer:String
    Field logJdbcDriver_Initializer:String
    Field logName_Initializer:String
    Field logUserName_Initializer:String
    Field logPassword_Initializer:String
    Field logSchema_Initializer:String
    Field logServer_Initializer:String
    Field logPort_Initializer:String
    Field inventoryJdbcDriver_Initializer:String
    Field inventoryName_Initializer:String
    Field inventoryUserName_Initializer:String
    Field inventoryPassword_Initializer:String
    Field inventorySchema_Initializer:String
    Field inventoryServer_Initializer:String
    Field inventoryPort_Initializer:String
    Field staticPagesJdbcDriver_Initializer:String
    Field staticPagesName_Initializer:String
    Field staticPagesUserName_Initializer:String
    Field staticPagesPassword_Initializer:String
    Field staticPagesSchema_Initializer:String
    Field staticPagesServer_Initializer:String
    Field staticPagesPort_Initializer:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_Initializer()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_Initializer:Initializer(map_l:Map)
        Self.jfields_Initializer()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        Local keys:Set = map_l.keySet()
        Local keyArray:Object[] = keys.toArray()
        Local size:Int = keyArray.Length
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local key:String = String(keyArray[index])
            Local values:String[] = String[](map_l.get(key))
            hashMap_l.put(JR.newString(key), JR.newString(values[0]))
            stringBuffer.delete_(0, stringBuffer.length())
            stringBuffer.append("key: ")
            stringBuffer.append(key)
            stringBuffer.append(" Value: ")
            stringBuffer.append(values[0])
            Self.logUtil_t.putF(stringBuffer.toString(), Self, "getFormData()")
                index :+ 1
            Wend
        End If
        Self.getFormData(hashMap_l)
        Return Self
    End Method
    

    Method jinit_Initializer:Initializer(initHashMap:HashMap)
        Self.jfields_Initializer()
        Self.getFormData(initHashMap)
        Return Self
    End Method
    

    Method getFormData(hashMap_l:HashMap)
        Try
            Local initializerData_l:InitializerData = InitializerData_S.getInstance()
            Self.userJdbcDriver_Initializer = String(hashMap_l.get(initializerData_l.CUSTOMERJDBCDRIVER))
            Self.userName_Initializer = String(hashMap_l.get(initializerData_l.CUSTOMERNAME))
            Self.userUserName_Initializer = String(hashMap_l.get(initializerData_l.CUSTOMERUSERNAME))
            Self.userPassword_Initializer = String(hashMap_l.get(initializerData_l.CUSTOMERPASSWORD))
            Self.userSchema_Initializer = String(hashMap_l.get(initializerData_l.CUSTOMERSCHEMA))
            Self.userServer_Initializer = String(hashMap_l.get(initializerData_l.CUSTOMERSERVER))
            Self.userPort_Initializer = String(hashMap_l.get(initializerData_l.CUSTOMERPORT))
            Self.historyJdbcDriver_Initializer = String(hashMap_l.get(initializerData_l.HISTORYJDBCDRIVER))
            Self.historyName_Initializer = String(hashMap_l.get(initializerData_l.HISTORYNAME))
            Self.historyUserName_Initializer = String(hashMap_l.get(initializerData_l.HISTORYUSERNAME))
            Self.historyPassword_Initializer = String(hashMap_l.get(initializerData_l.HISTORYPASSWORD))
            Self.historySchema_Initializer = String(hashMap_l.get(initializerData_l.HISTORYSCHEMA))
            Self.historyServer_Initializer = String(hashMap_l.get(initializerData_l.HISTORYSERVER))
            Self.historyPort_Initializer = String(hashMap_l.get(initializerData_l.HISTORYPORT))
            Self.logJdbcDriver_Initializer = String(hashMap_l.get(initializerData_l.LOGJDBCDRIVER))
            Self.logName_Initializer = String(hashMap_l.get(initializerData_l.LOGNAME))
            Self.logUserName_Initializer = String(hashMap_l.get(initializerData_l.LOGUSERNAME))
            Self.logPassword_Initializer = String(hashMap_l.get(initializerData_l.LOGPASSWORD))
            Self.logSchema_Initializer = String(hashMap_l.get(initializerData_l.LOGSCHEMA))
            Self.logServer_Initializer = String(hashMap_l.get(initializerData_l.LOGSERVER))
            Self.logPort_Initializer = String(hashMap_l.get(initializerData_l.LOGPORT))
            Self.inventoryJdbcDriver_Initializer = String(hashMap_l.get(initializerData_l.INVENTORYJDBCDRIVER))
            Self.inventoryName_Initializer = String(hashMap_l.get(initializerData_l.INVENTORYNAME))
            Self.inventoryUserName_Initializer = String(hashMap_l.get(initializerData_l.INVENTORYUSERNAME))
            Self.inventoryPassword_Initializer = String(hashMap_l.get(initializerData_l.INVENTORYPASSWORD))
            Self.inventorySchema_Initializer = String(hashMap_l.get(initializerData_l.INVENTORYSCHEMA))
            Self.inventoryServer_Initializer = String(hashMap_l.get(initializerData_l.INVENTORYSERVER))
            Self.inventoryPort_Initializer = String(hashMap_l.get(initializerData_l.INVENTORYPORT))
            Self.staticPagesJdbcDriver_Initializer = String(hashMap_l.get(initializerData_l.STATICPAGESJDBCDRIVER))
            Self.staticPagesName_Initializer = String(hashMap_l.get(initializerData_l.STATICPAGESNAME))
            Self.staticPagesUserName_Initializer = String(hashMap_l.get(initializerData_l.STATICPAGESUSERNAME))
            Self.staticPagesPassword_Initializer = String(hashMap_l.get(initializerData_l.STATICPAGESPASSWORD))
            Self.staticPagesSchema_Initializer = String(hashMap_l.get(initializerData_l.STATICPAGESSCHEMA))
            Self.staticPagesServer_Initializer = String(hashMap_l.get(initializerData_l.STATICPAGESSERVER))
            Self.staticPagesPort_Initializer = String(hashMap_l.get(initializerData_l.STATICPAGESPORT))
        Catch e:Exception
            Self.logUtil_t.put("Unable to get form data", Self, "getFormData()", e)
        End Try
    End Method
    

    Method isJdbcDriverValid:Int(jdbcDriverClassPathString:String)
        Try
            String_S.forName(jdbcDriverClassPathString).newInstance()
            Return True
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PRELOADERERROR) Then
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, commonStrings_l.IS_VALID, e)
            End If
            Return False
        End Try
        Return False
    End Method
    

    Method isValid:Int()
        Local isValid:Int = True
        If (Not Self.isJdbcDriverValid(Self.userJdbcDriver_Initializer)) Then
            isValid = False
        End If
        Local stringValidationUtil_l:StringValidationUtil = StringValidationUtil_S.getInstance()
        If (Not stringValidationUtil_l.isValidRequired(Self.userName_Initializer, Initializer_S.jc().MIN, Initializer_S.jc().MAXDB)) Then
            isValid = False
        End If
        If (Not stringValidationUtil_l.isValidRequired(Self.userUserName_Initializer, Initializer_S.jc().MIN, Initializer_S.jc().MAX)) Then
            isValid = False
        End If
        If (Not stringValidationUtil_l.isValidNotRequired(Self.userPassword_Initializer, Initializer_S.jc().MINPASSWORD, Initializer_S.jc().MAX)) Then
            isValid = False
        End If
        If (Not Self.isJdbcDriverValid(Self.historyJdbcDriver_Initializer)) Then
            isValid = False
        End If
        If (Not stringValidationUtil_l.isValidRequired(Self.historyName_Initializer, Initializer_S.jc().MIN, Initializer_S.jc().MAXDB)) Then
            isValid = False
        End If
        If (Not stringValidationUtil_l.isValidRequired(Self.historyUserName_Initializer, Initializer_S.jc().MIN, Initializer_S.jc().MAX)) Then
            isValid = False
        End If
        If (Not stringValidationUtil_l.isValidNotRequired(Self.historyPassword_Initializer, Initializer_S.jc().MINPASSWORD, Initializer_S.jc().MAX)) Then
            isValid = False
        End If
        If (Not Self.isJdbcDriverValid(Self.logJdbcDriver_Initializer)) Then
            isValid = False
        End If
        If (Not stringValidationUtil_l.isValidRequired(Self.logName_Initializer, Initializer_S.jc().MIN, Initializer_S.jc().MAXDB)) Then
            isValid = False
        End If
        If (Not stringValidationUtil_l.isValidRequired(Self.logUserName_Initializer, Initializer_S.jc().MIN, Initializer_S.jc().MAX)) Then
            isValid = False
        End If
        If (Not stringValidationUtil_l.isValidNotRequired(Self.logPassword_Initializer, Initializer_S.jc().MINPASSWORD, Initializer_S.jc().MAX)) Then
            isValid = False
        End If
        If (Not Self.isJdbcDriverValid(Self.inventoryJdbcDriver_Initializer)) Then
            isValid = False
        End If
        If (Not stringValidationUtil_l.isValidRequired(Self.inventoryName_Initializer, Initializer_S.jc().MIN, Initializer_S.jc().MAXDB)) Then
            isValid = False
        End If
        If (Not stringValidationUtil_l.isValidRequired(Self.inventoryUserName_Initializer, Initializer_S.jc().MIN, Initializer_S.jc().MAX)) Then
            isValid = False
        End If
        If (Not stringValidationUtil_l.isValidNotRequired(Self.inventoryPassword_Initializer, Initializer_S.jc().MINPASSWORD, Initializer_S.jc().MAX)) Then
            isValid = False
        End If
        If (Not Self.isJdbcDriverValid(Self.staticPagesJdbcDriver_Initializer)) Then
            isValid = False
        End If
        If (Not stringValidationUtil_l.isValidRequired(Self.staticPagesName_Initializer, Initializer_S.jc().MIN, Initializer_S.jc().MAXDB)) Then
            isValid = False
        End If
        If (Not stringValidationUtil_l.isValidRequired(Self.staticPagesUserName_Initializer, Initializer_S.jc().MIN, Initializer_S.jc().MAX)) Then
            isValid = False
        End If
        If (Not stringValidationUtil_l.isValidNotRequired(Self.staticPagesPassword_Initializer, Initializer_S.jc().MINPASSWORD, Initializer_S.jc().MAX)) Then
            isValid = False
        End If
        Return isValid
    End Method
    

    Method getJdbcDriverValidationInfo:String(jdbcDriver:String)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("The JDBC driver (")
        stringBuffer.append(jdbcDriver)
        stringBuffer.append(") you have provided is not valid.<br/>")
        Return stringBuffer.toString()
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
    

    Method getInvalidInfo:String()
        Local isJdbcDriversValid:Int = True
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        If (Not Self.isJdbcDriverValid(Self.userJdbcDriver_Initializer)) Then
            isJdbcDriversValid = False
            stringBuffer.append(Self.getJdbcDriverValidationInfo(Self.userJdbcDriver_Initializer))
        End If
        Local stringValidationUtil_l:StringValidationUtil = StringValidationUtil_S.getInstance()
        If (Not stringValidationUtil_l.isValidRequired(Self.userName_Initializer, Initializer_S.jc().MIN, Initializer_S.jc().MAXDB)) Then
            stringBuffer.append(((("User db name should be < " + String(Initializer_S.jc().MAXDB)) + " and > ") + String(Initializer_S.jc().MIN)) + " characters in length.<br />")
        End If
        If (Not stringValidationUtil_l.isValidRequired(Self.userUserName_Initializer, Initializer_S.jc().MIN, Initializer_S.jc().MAX)) Then
            stringBuffer.append(((("User db username should be < " + String(Initializer_S.jc().MAX)) + " and > ") + String(Initializer_S.jc().MIN)) + " characters in length.<br />")
        End If
        If (Not stringValidationUtil_l.isValidNotRequired(Self.userPassword_Initializer, Initializer_S.jc().MINPASSWORD, Initializer_S.jc().MAX)) Then
            stringBuffer.append(((("User DB password should be < " + String(Initializer_S.jc().MAX)) + " and > ") + String(Initializer_S.jc().MINPASSWORD)) + " characters in length.<br />")
        End If
        If (Not Self.isJdbcDriverValid(Self.historyJdbcDriver_Initializer)) Then
            isJdbcDriversValid = False
            stringBuffer.append(Self.getJdbcDriverValidationInfo(Self.historyJdbcDriver_Initializer))
        End If
        If (Not stringValidationUtil_l.isValidRequired(Self.historyName_Initializer, Initializer_S.jc().MIN, Initializer_S.jc().MAXDB)) Then
            stringBuffer.append(((("History db should be < " + String(Initializer_S.jc().MAXDB)) + " and > ") + String(Initializer_S.jc().MIN)) + " characters in length.<br />")
        End If
        If (Not stringValidationUtil_l.isValidRequired(Self.historyUserName_Initializer, Initializer_S.jc().MIN, Initializer_S.jc().MAX)) Then
            stringBuffer.append(((("History db username should be < " + String(Initializer_S.jc().MAX)) + " and > ") + String(Initializer_S.jc().MIN)) + " characters in length.<br />")
        End If
        If (Not stringValidationUtil_l.isValidNotRequired(Self.historyPassword_Initializer, Initializer_S.jc().MINPASSWORD, Initializer_S.jc().MAX)) Then
            stringBuffer.append(((("History db password should be < " + String(Initializer_S.jc().MAX)) + " and > ") + String(Initializer_S.jc().MINPASSWORD)) + " characters in length.<br />")
        End If
        If (Not Self.isJdbcDriverValid(Self.logJdbcDriver_Initializer)) Then
            isJdbcDriversValid = False
            stringBuffer.append(Self.getJdbcDriverValidationInfo(Self.logJdbcDriver_Initializer))
        End If
        If (Not stringValidationUtil_l.isValidRequired(Self.logName_Initializer, Initializer_S.jc().MIN, Initializer_S.jc().MAXDB)) Then
            stringBuffer.append(((("Log db should be < " + String(Initializer_S.jc().MAXDB)) + " and > ") + String(Initializer_S.jc().MIN)) + " characters in length.<br />")
        End If
        If (Not stringValidationUtil_l.isValidRequired(Self.logUserName_Initializer, Initializer_S.jc().MIN, Initializer_S.jc().MAX)) Then
            stringBuffer.append(((("Log db username should be < " + String(Initializer_S.jc().MAX)) + " and > ") + String(Initializer_S.jc().MIN)) + " characters in length.<br />")
        End If
        If (Not stringValidationUtil_l.isValidNotRequired(Self.logPassword_Initializer, Initializer_S.jc().MINPASSWORD, Initializer_S.jc().MAX)) Then
            stringBuffer.append(((("Log db password should be < " + String(Initializer_S.jc().MAX)) + " and > ") + String(Initializer_S.jc().MINPASSWORD)) + " characters in length.<br />")
        End If
        If (Not Self.isJdbcDriverValid(Self.inventoryJdbcDriver_Initializer)) Then
            isJdbcDriversValid = False
            stringBuffer.append(Self.getJdbcDriverValidationInfo(Self.inventoryJdbcDriver_Initializer))
        End If
        If (Not stringValidationUtil_l.isValidRequired(Self.inventoryName_Initializer, Initializer_S.jc().MIN, Initializer_S.jc().MAXDB)) Then
            stringBuffer.append(((("Inventory db should be < " + String(Initializer_S.jc().MAXDB)) + " and > ") + String(Initializer_S.jc().MIN)) + " characters in length.<br />")
        End If
        If (Not stringValidationUtil_l.isValidRequired(Self.inventoryUserName_Initializer, Initializer_S.jc().MIN, Initializer_S.jc().MAX)) Then
            stringBuffer.append(((("Inventory db username should be < " + String(Initializer_S.jc().MAX)) + " and > ") + String(Initializer_S.jc().MIN)) + " characters in length.<br />")
        End If
        If (Not stringValidationUtil_l.isValidNotRequired(Self.inventoryPassword_Initializer, Initializer_S.jc().MINPASSWORD, Initializer_S.jc().MAX)) Then
            stringBuffer.append(((("Inventory DB password should be < " + String(Initializer_S.jc().MAX)) + " and > ") + String(Initializer_S.jc().MINPASSWORD)) + " characters in length.<br />")
        End If
        If (Not Self.isJdbcDriverValid(Self.staticPagesJdbcDriver_Initializer)) Then
            isJdbcDriversValid = False
            stringBuffer.append(Self.getJdbcDriverValidationInfo(Self.staticPagesJdbcDriver_Initializer))
        End If
        If (Not stringValidationUtil_l.isValidRequired(Self.staticPagesName_Initializer, Initializer_S.jc().MIN, Initializer_S.jc().MAXDB)) Then
            stringBuffer.append(((("Static Pages db should be < " + String(Initializer_S.jc().MAXDB)) + " and > ") + String(Initializer_S.jc().MIN)) + " characters in length.<br />")
        End If
        If (Not stringValidationUtil_l.isValidRequired(Self.staticPagesUserName_Initializer, Initializer_S.jc().MIN, Initializer_S.jc().MAX)) Then
            stringBuffer.append(((("Static Pages db username should be < " + String(Initializer_S.jc().MAX)) + " and > ") + String(Initializer_S.jc().MIN)) + " characters in length.<br />")
        End If
        If (Not stringValidationUtil_l.isValidNotRequired(Self.staticPagesPassword_Initializer, Initializer_S.jc().MINPASSWORD, Initializer_S.jc().MAX)) Then
            stringBuffer.append(((("Static Pages DB password should be < " + String(Initializer_S.jc().MAX)) + " and > ") + String(Initializer_S.jc().MINPASSWORD)) + " characters in length.<br />")
        End If
        If (Not isJdbcDriversValid) Then
            stringBuffer.append(Self.getJdbcDriverSolutionInfo())
        End If
        Return stringBuffer.toString()
    End Method
    

    Method set()
        Self.logUtil_t.putF("Creating DB connection files", Self, "set()")
        Local userDbInitInfo_l:UserDbInitInfo = New UserDbInitInfo.jinit_UserDbInitInfo(False)
        userDbInitInfo_l.setJdbcDriver(Self.userJdbcDriver_Initializer)
        userDbInitInfo_l.setName(Self.userName_Initializer)
        userDbInitInfo_l.setUserName(Self.userUserName_Initializer)
        userDbInitInfo_l.setPassword(Self.userPassword_Initializer)
        userDbInitInfo_l.setSchema(Self.userSchema_Initializer)
        userDbInitInfo_l.setServer(Self.userServer_Initializer)
        userDbInitInfo_l.setPort(Self.userPort_Initializer)
        userDbInitInfo_l.setHasRead(True)
        userDbInitInfo_l.write()
        Local historyDbInitInfo_l:HistoryDbInitInfo = New HistoryDbInitInfo.jinit_HistoryDbInitInfo(False)
        historyDbInitInfo_l.setJdbcDriver(Self.historyJdbcDriver_Initializer)
        historyDbInitInfo_l.setName(Self.historyName_Initializer)
        historyDbInitInfo_l.setUserName(Self.historyUserName_Initializer)
        historyDbInitInfo_l.setPassword(Self.historyPassword_Initializer)
        historyDbInitInfo_l.setSchema(Self.historySchema_Initializer)
        historyDbInitInfo_l.setServer(Self.historyServer_Initializer)
        historyDbInitInfo_l.setPort(Self.historyPort_Initializer)
        historyDbInitInfo_l.setHasRead(True)
        historyDbInitInfo_l.write()
        Local logDbInitInfo_l:LogDbInitInfo = New LogDbInitInfo.jinit_LogDbInitInfo(False)
        logDbInitInfo_l.setJdbcDriver(Self.logJdbcDriver_Initializer)
        logDbInitInfo_l.setName(Self.logName_Initializer)
        logDbInitInfo_l.setUserName(Self.logUserName_Initializer)
        logDbInitInfo_l.setPassword(Self.logPassword_Initializer)
        logDbInitInfo_l.setSchema(Self.logSchema_Initializer)
        logDbInitInfo_l.setServer(Self.logServer_Initializer)
        logDbInitInfo_l.setPort(Self.logPort_Initializer)
        logDbInitInfo_l.setHasRead(True)
        logDbInitInfo_l.write()
        Local staticPagesDbInitInfo_l:StaticPagesDbInitInfo = New StaticPagesDbInitInfo.jinit_StaticPagesDbInitInfo(False)
        staticPagesDbInitInfo_l.setJdbcDriver(Self.staticPagesJdbcDriver_Initializer)
        staticPagesDbInitInfo_l.setName(Self.staticPagesName_Initializer)
        staticPagesDbInitInfo_l.setUserName(Self.staticPagesUserName_Initializer)
        staticPagesDbInitInfo_l.setPassword(Self.staticPagesPassword_Initializer)
        staticPagesDbInitInfo_l.setSchema(Self.staticPagesSchema_Initializer)
        staticPagesDbInitInfo_l.setServer(Self.staticPagesServer_Initializer)
        staticPagesDbInitInfo_l.setPort(Self.staticPagesPort_Initializer)
        staticPagesDbInitInfo_l.setHasRead(True)
        staticPagesDbInitInfo_l.write()
        Local inventoryDbInitInfo_l:InventoryDbInitInfo = New InventoryDbInitInfo.jinit_InventoryDbInitInfo(False)
        inventoryDbInitInfo_l.setJdbcDriver(Self.inventoryJdbcDriver_Initializer)
        inventoryDbInitInfo_l.setName(Self.inventoryName_Initializer)
        inventoryDbInitInfo_l.setUserName(Self.inventoryUserName_Initializer)
        inventoryDbInitInfo_l.setPassword(Self.inventoryPassword_Initializer)
        inventoryDbInitInfo_l.setSchema(Self.inventorySchema_Initializer)
        inventoryDbInitInfo_l.setServer(Self.inventoryServer_Initializer)
        inventoryDbInitInfo_l.setPort(Self.inventoryPort_Initializer)
        inventoryDbInitInfo_l.setHasRead(True)
        inventoryDbInitInfo_l.write()
        Self.logUtil_t.putF("Created DB connection files", Self, "set()")
    End Method
End Type

Type Initializer_S
    Global jinst:Initializer_S
    Field MAXDB:Int
    Field MAX:Int
    Field MIN:Int
    Field MINPASSWORD:Int

    Function jc:Initializer_S()
        If jinst = Null Then
            jinst = New Initializer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.MAXDB = 30
        Self.MAX = 16
        Self.MIN = 4
        Self.MINPASSWORD = 0
    End Method
End Type

