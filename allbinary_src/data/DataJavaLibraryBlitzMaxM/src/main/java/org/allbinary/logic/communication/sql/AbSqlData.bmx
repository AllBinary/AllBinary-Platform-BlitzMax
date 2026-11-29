' Generated Code Do Not Modify
' package org.allbinary.logic.communication.sql
' juses

Type AbSqlData Extends JObject
    

    Method jinit_AbSqlData:AbSqlData()
        Return Self
    End Method
End Type

Type AbSqlData_S
    Global jinst:AbSqlData_S
    Field ANYSINGLECHARACTERMATCH:String
    Field ANYMULTICHARACTERMATCH:String
    Field MAXNUM:Int
    Field MINSTRING:Int
    Field MAXSTRING:Int
    Field MAXBLOB:Int

    Function jc:AbSqlData_S()
        If jinst = Null Then
            jinst = New AbSqlData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.ANYSINGLECHARACTERMATCH = "_"
        Self.ANYMULTICHARACTERMATCH = "%"
        Self.MAXNUM = 19
        Self.MINSTRING = 1
        Self.MAXSTRING = 255
        Self.MAXBLOB = 32000
    End Method
End Type

