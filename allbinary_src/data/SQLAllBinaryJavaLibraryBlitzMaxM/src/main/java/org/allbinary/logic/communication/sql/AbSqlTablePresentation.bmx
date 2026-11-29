' Generated Code Do Not Modify
' package org.allbinary.logic.communication.sql
' juses AbSqlBasic DbConnectionInfo

Type AbSqlTablePresentation Extends AbSqlBasic
    

    Method jinit_AbSqlTablePresentation:AbSqlTablePresentation(databaseConnectionInfoInterface:DbConnectionInfo)
        Self.jinit_AbSqlBasic(databaseConnectionInfoInterface)
        Return Self
    End Method
End Type

Type AbSqlTablePresentation_S
    Global jinst:AbSqlTablePresentation_S

    Function jc:AbSqlTablePresentation_S()
        If jinst = Null Then
            jinst = New AbSqlTablePresentation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

