' Generated Code Do Not Modify
' package org.allbinary.data.tables.user
' juses AbSqlBean UserEntityInterface LogUtil CommonSeps UserDbInitInfo LogConfigTypes LogConfigTypeFactory Exception BasicArrayList UserRoleFactory StdUtil HashMap BasicArrayListD UserRoleData UserData User StoreFrontInterface UserRole StoreFrontData CreateUserFactory UserInterface EntryData GLOBALS2 SuperCrypt JInteger StringMaker

Type UserEntity Extends AbSqlBean Implements UserEntityInterface
    ' logUtil is the field of AbSqlBean
    Field tableName_UserEntity:String
    Field COMMAND_SUCCESS_FOR_USER_UserEntity:String
    Field PASSWORD_LABEL_UserEntity:String
    Field EQUALS_UserEntity:String
    Field COMMAND_SUCCESS_BUT_LOGIN_FAILED_UserEntity:String
    Field INVALID_PASSWORD_LABEL_UserEntity:String
    Field NOT_EQUAL_UserEntity:String
    Field END_QUOTES_UserEntity:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_UserEntity()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.tableName_UserEntity = "user"
        Self.COMMAND_SUCCESS_FOR_USER_UserEntity = "Command Success for user: "
        Self.PASSWORD_LABEL_UserEntity = " Password: "
        Self.EQUALS_UserEntity = "=="
        Self.COMMAND_SUCCESS_BUT_LOGIN_FAILED_UserEntity = "Command Success but login failed for user: "
        Self.INVALID_PASSWORD_LABEL_UserEntity = " Password: ~n~q"
        Self.NOT_EQUAL_UserEntity = "~q!=~q"
        Self.END_QUOTES_UserEntity = CommonSeps_S.getInstance().QUOTE
    End Method
    

    Method jinit_UserEntity:UserEntity()
        Self.jinit_AbSqlBean(New UserDbInitInfo.jinit_UserDbInitInfo())
        Self.jfields_UserEntity()
        Self.setTableName(Self.tableName_UserEntity)
        Return Self
    End Method
    

    Method insert(values:BasicArrayList)
        Try
            Super.insert(values)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.putF(Self.commonStrings_t.SUCCESS, Self, Self.INSERT)
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, Self.INSERT, e)
            End If
        End Try
    End Method
    

    Method getAdministrators:BasicArrayList()
        Return Self.getUsersWithRole(UserRoleFactory_S.getInstance().ADMINISTRATOR)
    End Method
    

    Method getStoreManagers:BasicArrayList(storeFrontInterface_l:StoreFrontInterface)
        Local keysAndValues:HashMap = StdUtil_S.getInstance().createHashMap()
        Local usersVector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        keysAndValues.put(UserRoleData_S.jc().NAME, UserRoleFactory_S.getInstance().STOREMANAGER.toString())
        keysAndValues.put(UserData_S.jc().PERMISSIONS, storeFrontInterface_l.getName())
        Local usersHashMapVector:BasicArrayList = Super.getRows(keysAndValues)
        Local size:Int = usersHashMapVector.size()
        If 1 Then
            Local i:Int = 0
            #jl1
            While i < size
            Local userHashMap:HashMap = HashMap(usersHashMapVector.get(i))
            If userHashMap <> Null Then
                usersVector.add(New User.jinit_User(userHashMap))
            End If
                i :+ 1
            Wend
        End If
        Return usersVector
    End Method
    

    Method getCustomers:BasicArrayList()
        Return Self.getUsersWithRole(UserRoleFactory_S.getInstance().CUSTOMER)
    End Method
    

    Method getUsersWithRole:BasicArrayList(userRole_l:UserRole)
        Local keysAndValues:HashMap = StdUtil_S.getInstance().createHashMap()
        Local usersVector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        keysAndValues.put(UserRoleData_S.jc().NAME, userRole_l.toString())
        Local usersHashMapVector:BasicArrayList = Super.getRows(keysAndValues)
        Local size:Int = usersHashMapVector.size()
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            Local userHashMap:HashMap = HashMap(usersHashMapVector.get(index))
            If userHashMap <> Null Then
                usersVector.add(New User.jinit_User(userHashMap))
            End If
                index :+ 1
            Wend
        End If
        Return usersVector
    End Method
    

    Method getUsers:BasicArrayList(storeFrontInterface_l:StoreFrontInterface)
        Local keysAndValues:HashMap = StdUtil_S.getInstance().createHashMap()
        Local usersVector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        keysAndValues.put(StoreFrontData_S.getInstance().NAME, storeFrontInterface_l.getName())
        Local usersHashMapVector:BasicArrayList = Super.getRows(keysAndValues)
        Local size:Int = usersHashMapVector.size()
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < size
            Local userHashMap:HashMap = HashMap(usersHashMapVector.get(index))
            If userHashMap <> Null Then
                usersVector.add(New User.jinit_User(userHashMap))
            End If
                index :+ 1
            Wend
        End If
        Return usersVector
    End Method
    

    Method getUser:UserInterface(userName:String)
        Local row:HashMap = StdUtil_S.getInstance().createHashMap()
        row.put(UserData_S.jc().USERNAME, userName)
        Local userHashMap:HashMap = Super.getRow(row)
        If userHashMap <> Null Then
            Return CreateUserFactory_S.getInstance(userHashMap)
        Else
            Return Null
        End If
        Return Null
    End Method
    

    Method deleteWhere(key:String, value:String)
        Try
            Super.deleteWhere(key, value)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.putF(Self.commonStrings_t.SUCCESS, Self, "deleteWhere")
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, "deleteWhere", e)
            End If
        End Try
    End Method
    

    Method login:String(userName:String, password:String)
        Try
            Local isUserNameAndPasswordCorrect:Int = 0
            Local result:String = Super.getField(UserData_S.jc().USERNAME, userName, UserData_S.jc().PASSWORD)
            Local encryption:String = Super.getField(UserData_S.jc().USERNAME, userName, EntryData_S.getInstance().ENCRYPTION)
            If (encryption <> Null) And ((encryption).Compare(Self.stringUtil_t.EMPTY_STRING) <> 0) Then
                isUserNameAndPasswordCorrect = (result).Compare(New SuperCrypt.jinit_SuperCrypt(New JInteger.jinit_JInteger(encryption).intValue()).encrypt(password))
            Else
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                    Self.logUtil_t.putF(("Command Success but login failed for user: " + userName) + " because user did not exist", Self, "login")
                End If
                Return GLOBALS2_S.jc().LOGINFAILED
            End If
            If isUserNameAndPasswordCorrect = 0 Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                    Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                    stringBuffer.append(Self.COMMAND_SUCCESS_FOR_USER_UserEntity)
                    stringBuffer.append(userName)
                    stringBuffer.append(Self.PASSWORD_LABEL_UserEntity)
                    stringBuffer.append(password)
                    stringBuffer.append(Self.EQUALS_UserEntity)
                    stringBuffer.append(result)
                    Self.logUtil_t.putF(stringBuffer.toString(), Self, "login")
                End If
                Return GLOBALS2_S.jc().LOGINSUCCESS
            Else
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                    Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                    stringBuffer.append(Self.COMMAND_SUCCESS_BUT_LOGIN_FAILED_UserEntity)
                    stringBuffer.append(userName)
                    stringBuffer.append(Self.INVALID_PASSWORD_LABEL_UserEntity)
                    stringBuffer.append(New SuperCrypt.jinit_SuperCrypt(New JInteger.jinit_JInteger(encryption).intValue()).encrypt(password))
                    stringBuffer.append(Self.NOT_EQUAL_UserEntity)
                    stringBuffer.append(result)
                    stringBuffer.append(Self.END_QUOTES_UserEntity)
                    Self.logUtil_t.putF(stringBuffer.toString(), Self, "login")
                End If
                Return GLOBALS2_S.jc().LOGINFAILED
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, "login", e)
            End If
            Return "Error"
        End Try
        Return ""
    End Method
    

    Method update(userName:String, updatedValues:HashMap)
        Super.updateWhere(UserData_S.jc().USERNAME, userName, updatedValues)
    End Method
    

    Method dropTables:String()
        Return Super.dropTable()
    End Method
    

    Method createTableStatement:String()
        Local entryData_l:EntryData = EntryData_S.getInstance()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.sqlStrings_t.CREATE_TABLE).append(Self.tableName_UserEntity).append(Self.sqlStrings_t.START).append(UserData_S.jc().USERNAME).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(UserData_S.jc().PREFIXNAME).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN).append(UserData_S.jc().FIRSTNAME).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN).append(UserData_S.jc().LASTNAME).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN).append(UserData_S.jc().MIDDLENAME).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN).append(UserData_S.jc().SUFFIXNAME).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN).append(UserData_S.jc().COMPANY).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN).append(UserData_S.jc().POSITIONATCOMPANY).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN).append(UserData_S.jc().MAINEMAIL).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(UserData_S.jc().SECONDARYEMAIL).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN).append(UserData_S.jc().HOMEPHONE).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN).append(UserData_S.jc().CELLPHONE).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN).append(UserData_S.jc().WORKPHONE).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN).append(UserData_S.jc().OTHERCONTACT).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN).append(UserData_S.jc().ELECTRONICDEVICE).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN).append(UserData_S.jc().FAX).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN).append(UserRoleData_S.jc().NAME).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(UserData_S.jc().CONFIGURATION).append(Self.sqlTypeStrings_t.BLOB_NOT_NULL).append(UserData_S.jc().PERMISSIONS).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN).append(entryData_l.ENCRYPTION).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(UserData_S.jc().SECRET).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN).append(UserData_S.jc().PASSWORD).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(entryData_l.ENABLE).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN).append(entryData_l.TIMECREATED).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(entryData_l.LASTMODIFIED).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(Self.sqlStrings_t.PRIMARY_KEY).append(UserData_S.jc().USERNAME).append(Self.sqlStrings_t.END_)
        Return stringBuffer.toString()
    End Method
    

    Method createTable:String()
        Return Super.createTable(Self.createTableStatement())
    End Method
    

    Method dropTable:String()
        Return Super.dropTable()
    End Method
End Type

Type UserEntity_S
    Global jinst:UserEntity_S

    Function jc:UserEntity_S()
        If jinst = Null Then
            jinst = New UserEntity_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

