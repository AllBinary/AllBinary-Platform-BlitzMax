' Generated Code Do Not Modify
' package org.allbinary.globals
' juses StringMaker AbPathData CommonStrings

Type PATH_GLOBALS Extends JObject
    Field DATA_PATH:String
    Field INIT_PATH:String
    Field VIEWS_PATH:String
    Field LOG_PATH:String
    Field BACKUP_PATH:String
    

    Method jinit_PATH_GLOBALS:PATH_GLOBALS()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local abPathData_l:AbPathData = AbPathData_S.getInstance()
        stringBuffer.append("data")
        stringBuffer.append(abPathData_l.SEPARATOR)
        Self.DATA_PATH = stringBuffer.toString()
        stringBuffer.delete_(0, stringBuffer.length())
        stringBuffer.append(Self.DATA_PATH)
        stringBuffer.append(CommonStrings_S.getInstance().INIT)
        stringBuffer.append(abPathData_l.SEPARATOR)
        Self.INIT_PATH = stringBuffer.toString()
        stringBuffer.delete_(0, stringBuffer.length())
        stringBuffer.append(Self.DATA_PATH)
        stringBuffer.append("log")
        stringBuffer.append(abPathData_l.SEPARATOR)
        Self.LOG_PATH = stringBuffer.toString()
        stringBuffer.delete_(0, stringBuffer.length())
        stringBuffer.append(Self.DATA_PATH)
        stringBuffer.append("backup")
        stringBuffer.append(abPathData_l.SEPARATOR)
        Self.BACKUP_PATH = stringBuffer.toString()
        stringBuffer.delete_(0, stringBuffer.length())
        stringBuffer.append(Self.INIT_PATH)
        stringBuffer.append("views")
        stringBuffer.append(abPathData_l.SEPARATOR)
        Self.VIEWS_PATH = stringBuffer.toString()
        Return Self
    End Method
End Type

Type PATH_GLOBALS_S
    Global jinst:PATH_GLOBALS_S
    Field instance:PATH_GLOBALS

    Function jc:PATH_GLOBALS_S()
        If jinst = Null Then
            jinst = New PATH_GLOBALS_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New PATH_GLOBALS.jinit_PATH_GLOBALS()
    End Method
    

    Function getInstance:PATH_GLOBALS()
        Return PATH_GLOBALS_S.jc().instance
    End Function
End Type

